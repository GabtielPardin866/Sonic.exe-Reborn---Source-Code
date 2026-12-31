@echo off
title Sonic.exe Reborn - Setup (Psych Engine 0.6.3)
color 0a

rem Vai para a pasta raiz do projeto (uma pasta acima de "setup")
cd /d "%~dp0.."

echo ============================================================
echo  Instalando as bibliotecas do Psych Engine 0.6.3
echo  Pasta do projeto: %CD%
echo ============================================================
echo.

where haxe >nul 2>nul
if errorlevel 1 (
    echo [ERRO] Haxe nao encontrado. Instale o Haxe 4.2.5 em https://haxe.org/download/
    pause
    exit /b 1
)

where git >nul 2>nul
if errorlevel 1 (
    echo [ERRO] Git nao encontrado. Instale o Git em https://git-scm.com/downloads
    pause
    exit /b 1
)

rem Cria o repositorio local .haxelib, se ainda nao existir
if not exist ".haxelib" haxelib newrepo

echo Instalando bibliotecas do haxelib...
haxelib install hxcpp 4.2.1 --always --quiet
haxelib install lime 7.9.0 --always --quiet
haxelib install openfl 9.1.0 --always --quiet
haxelib install flixel 4.11.0 --always --quiet
haxelib install flixel-addons 2.11.0 --always --quiet
haxelib install flixel-ui 2.4.0 --always --quiet
haxelib install flixel-tools 1.5.1 --always --quiet
haxelib install hscript 2.4.0 --always --quiet
haxelib install hxCodec 2.5.1 --always --quiet

echo.
echo Instalando bibliotecas do git...
haxelib git linc_luajit https://github.com/superpowers04/linc_luajit --always
haxelib git discord_rpc https://github.com/Aidan63/linc_discord-rpc --always

rem O discord_rpc instala outra versao do hxcpp; garante que a 4.2.1 fica ativa
haxelib set hxcpp 4.2.1 --always

echo.
echo ============================================================
echo  Bibliotecas instaladas:
echo ============================================================
haxelib list

echo.
echo Pronto! Para compilar, rode na pasta do projeto:
echo     haxelib run lime test windows
echo.
echo Lembre-se: e preciso ter o Visual Studio com "Desenvolvimento
echo para desktop com C++" (MSVC v142/v143 + Windows SDK) instalado.
echo.
pause
