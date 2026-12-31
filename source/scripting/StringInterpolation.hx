package scripting;

// Turns single quoted strings with `$name` / `${expr}` into concatenations before parsing,
// the same way Haxe does it:
//
// `'score: $score (${accuracy * 100}%)'` -> `('score: ' + score + ' (' + (accuracy * 100) + '%)')`
//
// Double quoted strings, comments and `$$` are left alone. Line breaks are kept so error lines still match.
class StringInterpolation
{
	public static function process(code:String):String
	{
		if (code == null || code.indexOf("'") == -1 || code.indexOf("$") == -1) return code;

		var out:StringBuf = new StringBuf();
		var i:Int = 0;
		var len:Int = code.length;
		while (i < len)
		{
			var c:String = code.charAt(i);
			var next:String = i + 1 < len ? code.charAt(i + 1) : '';

			if (c == '/' && next == '/') // line comment
			{
				var end:Int = code.indexOf('\n', i);
				if (end == -1) end = len;
				out.add(code.substring(i, end));
				i = end;
			}
			else if (c == '/' && next == '*') // block comment
			{
				var end:Int = code.indexOf('*/', i + 2);
				end = end == -1 ? len : end + 2;
				out.add(code.substring(i, end));
				i = end;
			}
			else if (c == '"') // double quotes never interpolate
			{
				var end:Int = skipString(code, i, '"');
				out.add(code.substring(i, end));
				i = end;
			}
			else if (c == "'")
			{
				var end:Int = skipString(code, i, "'");
				var body:String = code.substring(i + 1, end - 1);
				out.add(body.indexOf('$') == -1 ? code.substring(i, end) : interpolate(body));
				i = end;
			}
			else
			{
				out.add(c);
				i++;
			}
		}
		return out.toString();
	}

	// Index right after the closing quote. Handles escapes and `${...}` blocks with their own strings.
	static function skipString(code:String, start:Int, quote:String):Int
	{
		var i:Int = start + 1;
		var len:Int = code.length;
		while (i < len)
		{
			var c:String = code.charAt(i);
			if (c == '\\')
			{
				i += 2;
				continue;
			}
			if (quote == "'" && c == '$' && i + 1 < len && code.charAt(i + 1) == '{')
			{
				i = skipBraces(code, i + 1);
				continue;
			}
			if (c == quote) return i + 1;
			i++;
		}
		return len;
	}

	// `open` points at `{`; returns the index after the matching `}`.
	static function skipBraces(code:String, open:Int):Int
	{
		var depth:Int = 0;
		var i:Int = open;
		var len:Int = code.length;
		while (i < len)
		{
			var c:String = code.charAt(i);
			if (c == '"' || c == "'")
			{
				i = skipString(code, i, c);
				continue;
			}
			if (c == '{') depth++;
			else if (c == '}')
			{
				depth--;
				if (depth == 0) return i + 1;
			}
			i++;
		}
		return len;
	}

	static function isIdentStart(c:String):Bool
		return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_';

	static function isIdentChar(c:String):Bool
		return isIdentStart(c) || (c >= '0' && c <= '9');

	static function interpolate(body:String):String
	{
		var parts:Array<String> = [];
		var text:StringBuf = new StringBuf();
		var i:Int = 0;
		var len:Int = body.length;

		inline function flushText()
		{
			var t:String = text.toString();
			if (t.length > 0) parts.push("'" + t + "'");
			text = new StringBuf();
		}

		while (i < len)
		{
			var c:String = body.charAt(i);
			if (c == '\\' && i + 1 < len)
			{
				text.add(body.substr(i, 2));
				i += 2;
				continue;
			}
			if (c != '$' || i + 1 >= len)
			{
				text.add(c);
				i++;
				continue;
			}

			var n:String = body.charAt(i + 1);
			if (n == '$') // $$ = a literal $
			{
				text.add('$');
				i += 2;
			}
			else if (n == '{')
			{
				var end:Int = skipBraces(body, i + 1);
				flushText();
				parts.push('(' + process(body.substring(i + 2, end - 1)) + ')');
				i = end;
			}
			else if (isIdentStart(n))
			{
				var j:Int = i + 1;
				while (j < len && isIdentChar(body.charAt(j))) j++;
				flushText();
				parts.push(body.substring(i + 1, j));
				i = j;
			}
			else
			{
				text.add(c);
				i++;
			}
		}
		flushText();

		if (parts.length == 0) return "''";
		// starting with a string makes `+` always concatenate
		if (parts[0].charAt(0) != "'") parts.unshift("''");
		return '(' + parts.join(' + ') + ')';
	}
}
