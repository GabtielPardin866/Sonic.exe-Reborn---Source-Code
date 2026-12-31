package scripting;

#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
import haxe.macro.Type;

// Copies the values of an `enum abstract` into static vars of the class it builds,
// so scripts can use `FlxKey.SPACE`, `BlendMode.ADD`... (abstracts don't exist at runtime).
class AbstractMacro
{
	public static function copyValues(abstractPath:String):Array<Field>
	{
		var fields:Array<Field> = Context.getBuildFields();
		var pos:Position = Context.currentPos();
		var type:Type = Context.getType(abstractPath);

		switch (type)
		{
			case TAbstract(ref, _):
				var abs:AbstractType = ref.get();
				if (abs.impl == null) return fields;
				var underlying:ComplexType = Context.toComplexType(abs.type);
				for (f in abs.impl.get().statics.get())
				{
					// only enum values and inline constants: typing other statics here can run their own macros
					var isVar:Bool = switch (f.kind) {
						case FVar(AccInline, _): true;
						case FVar(_, _): f.meta.has(":enum");
						default: false;
					}
					if (!isVar) continue;
					var typed = f.expr();
					if (typed == null || !isConstant(typed)) continue;
					var value:Expr = Context.getTypedExpr(typed);
					var exists:Bool = false;
					for (own in fields) if (own.name == f.name) exists = true;
					if (exists) continue;
					fields.push({
						name: f.name,
						access: [APublic, AStatic],
						kind: FVar(underlying, macro cast $value),
						pos: pos
					});
				}
			default:
				Context.error('$abstractPath is not an abstract', pos);
		}
		return fields;
	}

	static function isConstant(e:TypedExpr):Bool
	{
		return switch (e.expr)
		{
			case TConst(_): true;
			case TCast(inner, _), TParenthesis(inner), TMeta(_, inner): isConstant(inner);
			case TUnop(_, _, inner): isConstant(inner);
			default: false;
		}
	}
}
#end
