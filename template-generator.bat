@echo off
setlocal EnableExtensions
setlocal enabledelayedexpansion

title Boilerplate Generator v1.1.0

if "%~1"=="" (
    echo Boilerplate Generator script v1.1.0
    echo Please add the -help argument for more commands!
    goto :eof
)

if /i "%~1"=="-help" (
    echo.
    echo Boilerplate Generator v1.1.0 Available arguments:
    echo   -help                                    Lists available arguments
    echo   -version                                 Displays the program version
    echo   html [filename] [title]                  Generates an HTML boilerplate with provided title and filename
    echo   java [filename] [packagename]            Generates an empty java class
    echo   express [filename] [port]                Generates a minimal express boilerplate
    echo.
    goto :eof
)

if /i "%~1"=="-version" (
    echo Currently running Boilerplate Generator v1.1.0!
    goto :eof
)

if /i "%~1"=="html" (
    set "filename=%~2"
    set "pagetitle=%~3"

    if "!filename!"=="" (
        set "filename=index"
    )
    if "!pagetitle!"=="" (
        set "pagetitle=Title"
    )

    (
        echo ^<!DOCTYPE html^>
        echo ^<html lang="en"^>
        echo ^<head^>
        echo   ^<meta charset="UTF-8"^>
        echo   ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
        echo   ^<title^>!pagetitle!^</title^>
        echo   ^<link rel="stylesheet" href="style.css"^>
        echo ^</head^>
        echo ^<body^>
        echo.
        echo   ^<h1^>!pagetitle!^</h1^>
        echo.
        echo   ^<script src="script.js"^>^</script^>
        echo ^</body^>
        echo ^</html^>
    ) > "!filename!.html"

    echo.
    echo Successfully generated !filename!.html!
    goto :eof
)
if /i "%~1"=="java" (
    set "filename=%~2"
    set "pkgname=%~3"
        if "!filename!"=="" (
        set "filename=Main"
    )
    if "!pkgname!"=="" (
        set "pkgname=com.example.pkg"
    )
    (
        echo package !pkgname!;
        echo public class Main^{
        echo    public static void main(String[] args^)^{
        echo        //TODO: put code here...
        echo    ^}
        echo ^}
    ) > "!filename!.java"

    echo.
    echo Successfully generated !filename!.java!
    goto :eof
)

if /i "%~1"=="express" (
    set "filename=%~2"
    set "port=%~3"
        if "!filename!"=="" (
        set "filename=index"
    )
    if "!port!"=="" (
        set "port=3000"
    )
(
    echo //Generated with ESModules syntax
    echo import express from 'express';
    echo const app = express^(^);
    echo const PORT = !port!;
    echo.
    echo app.use^(express.json^(^)^);
    echo.
    echo app.get^('/', ^(req, res^) =^> ^{
    echo     res.json^(^{ message: 'Running on port ' + PORT ^}^);
    echo ^}^);
    echo.
    echo app.listen^(PORT, ^(^) =^> ^{
    echo     console.log^(`Server listening on http://localhost:${PORT}`^);
    echo ^}^);
) > "!filename!.js"

    echo.
    echo Successfully generated !filename!.javascript!
    goto :eof
)
