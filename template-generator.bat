
@echo off
setlocal EnableExtensions

title Boilerplate Generator

if "%~1"=="" (
    echo Boilerplate Generator script v1.0.0
    echo Please add the -help argument for more commands!
    goto :eof
)

if /i "%~1"=="-help" (
    echo.
    echo Available arguments:
    echo   -help                    Lists available arguments
    echo   -version                 Displays the program version
    echo   html [filename]         Generates an HTML boilerplate
    echo.
    goto :eof
)

if /i "%~1"=="-version" (
    echo Currently running Boilerplate Generator v1.0.0!
    goto :eof
)

if /i "%~1"=="html" (
    if "%~2"=="" (
        echo Error: Please provide a filename.
        echo Usage: boilerplate.bat html [filename]
        goto :eof
    )

    set "filename=%~2"

    set /p "pagetitle=Enter your HTML page title: "

    (
        echo ^<!DOCTYPE html^>
        echo ^<html lang="en"^>
        echo ^<head^>
        echo   ^<meta charset="UTF-8"^>
        echo   ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
        echo   ^<title^>%pagetitle%^</title^>
        echo   ^<link rel="stylesheet" href="style.css"^>
        echo ^</head^>
        echo ^<body^>
        echo.
        echo   ^<h1^>%pagetitle%^</h1^>
        echo.
        echo   ^<script src="script.js"^>^</script^>
        echo ^</body^>
        echo ^</html^>
    ) > "%filename%.html"

    echo.
    echo Successfully generated %filename%.html!
    goto :eof
)

