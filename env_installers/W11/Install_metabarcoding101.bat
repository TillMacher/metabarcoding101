@echo off
setlocal EnableExtensions
title Install the metabarcoding101 environment

REM ==========================================================================
REM  Settings
REM ==========================================================================
set "ENV_NAME=metabarcoding101"
set "ENV_URL=https://raw.githubusercontent.com/TillMacher/metabarcoding101/main/environments/metabarcoding101_env.yml"
set "VSEARCH_URL=https://github.com/torognes/vsearch/releases/download/v2.30.0/vsearch-2.30.0-win-x86_64.zip"
set "SWARM_URL=https://github.com/torognes/swarm/releases/download/v3.1.5/swarm-3.1.5-win-x86_64.zip"
set "BLAST_URL=https://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/2.16.0/ncbi-blast-2.16.0+-x64-win64.tar.gz"
set "MODULES=apscale, apscale_gui, apscale_blast, apscale_nanopore, boldigger3, demultiplexer2, demultiplexer3, taxontabletools2"
set "DISK_SPACE=5 GB"

REM curl and tar are part of Windows 10 and 11
set "CURL=%SystemRoot%\System32\curl.exe"
set "TAR=%SystemRoot%\System32\tar.exe"

echo ============================================================
echo   Installing the %ENV_NAME% conda environment
echo ============================================================
echo.

REM ==========================================================================
REM  1. Find Miniforge (Miniconda / Anaconda also work)
REM ==========================================================================
set "ROOT="
for %%D in ("%USERPROFILE%\miniforge3" "%LOCALAPPDATA%\miniforge3" "%ProgramData%\miniforge3" "C:\miniforge3" "%USERPROFILE%\miniconda3" "%USERPROFILE%\anaconda3" "%LOCALAPPDATA%\miniconda3" "%LOCALAPPDATA%\anaconda3" "%ProgramData%\miniconda3" "%ProgramData%\anaconda3" "C:\miniconda3" "C:\anaconda3") do (
    if not defined ROOT if exist "%%~D\Scripts\activate.bat" set "ROOT=%%~D"
)
REM Installed in another folder: use the conda of this terminal
if not defined ROOT if defined CONDA_EXE if exist "%CONDA_EXE%" for %%I in ("%CONDA_EXE%\..\..") do set "ROOT=%%~fI"
if not defined ROOT (
    echo [x] Miniforge was not found.
    echo     Please install Miniforge first:
    echo     https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Windows-x86_64.exe
    goto :fail
)
echo [+] Found conda in: %ROOT%

REM ==========================================================================
REM  Disclaimer
REM ==========================================================================
echo.
echo ------------------------------------------------------------
echo   Before you continue
echo ------------------------------------------------------------
echo   This will install:
echo     - APSCALE, APSCALE-GUI, APSCALE-blast, APSCALE-Nanopore
echo     - BOLDigger3, Demultiplexer2, Demultiplexer3
echo     - TaxonTableTools2
echo     - vsearch, swarm, blast+
echo     - Chromium (browser for the database download)
echo.
echo   Disk space needed:  about %DISK_SPACE%
echo   Environment name:   %ENV_NAME%
echo   Internet:           required during the installation
echo   Duration:           about 5-15 minutes
echo.
echo   The software is provided "as is", without warranty of any kind.
echo ------------------------------------------------------------
echo.
choice /C YN /N /M "Do you want to continue? [y/n]: "
if errorlevel 2 (
    echo.
    echo Installation cancelled. Nothing was changed.
    echo.
    pause
    exit /b 0
)
echo.
call "%ROOT%\Scripts\activate.bat" "%ROOT%"

REM ==========================================================================
REM  2. Download the latest environment file
REM ==========================================================================
set "YML=%TEMP%\%ENV_NAME%_env.yml"
echo [+] Downloading the environment file...
"%CURL%" -fsSL "%ENV_URL%" -o "%YML%"
if errorlevel 1 (
    echo [x] Download failed. Please check your internet connection.
    goto :fail
)

REM ==========================================================================
REM  3. Create or update the environment
REM ==========================================================================
REM Use ready-made packages where possible (nothing has to be compiled)
set "PIP_PREFER_BINARY=1"

REM No "--prune" for updates: it would remove optional programs that were added later
call conda env list | findstr /B /C:"%ENV_NAME% " >nul
if errorlevel 1 (
    echo [+] Creating the environment. This can take 5-15 minutes...
    echo.
    call conda env create -n %ENV_NAME% -f "%YML%"
) else (
    echo [+] The environment already exists. Updating it. This can take a few minutes...
    echo.
    call conda env update -n %ENV_NAME% -f "%YML%"
)
if errorlevel 1 (
    echo [x] Installing the environment failed. See the messages above.
    echo     Tip: close this window and simply run the installer again.
    goto :fail
)
call conda activate %ENV_NAME%
if errorlevel 1 (
    echo [x] The environment could not be activated.
    goto :fail
)

REM ==========================================================================
REM  4. Install vsearch, swarm and blast+
REM     (not available through conda on Windows: download the official releases)
REM ==========================================================================
call :install_tool vsearch "%VSEARCH_URL%"
if errorlevel 1 goto :fail
call :install_tool swarm "%SWARM_URL%"
if errorlevel 1 goto :fail
call :install_tool blast "%BLAST_URL%"
if errorlevel 1 goto :fail

REM ==========================================================================
REM  5. Install the browser for the database download
REM ==========================================================================
echo.
echo [+] Installing Chromium...
python -m playwright install chromium
if errorlevel 1 echo [!] Chromium could not be installed. It is only needed to download all databases at once in the GUIs.

REM ==========================================================================
REM  6. Check the installation
REM ==========================================================================
echo.
echo [+] Checking the installation...
python -c "import %MODULES%"
if errorlevel 1 (
    echo [x] The environment was created, but a package could not be loaded, see above.
    goto :fail
)
for %%T in (vsearch swarm blastn cutadapt) do (
    where %%T >nul 2>&1
    if errorlevel 1 (
        echo [x] %%T was not found. Tip: simply run the installer again.
        goto :fail
    )
    echo     [ok] %%T
)

del "%YML%" >nul 2>&1
echo.
echo ============================================================
echo   Done! The %ENV_NAME% environment is ready.
echo.
echo   To start, open the "Miniforge Prompt" (Start menu) and type:
echo.
echo       conda activate %ENV_NAME%
echo.
echo   and then one of these commands:
echo.
echo       apscale_gui            (Illumina data)
echo       apscale_nanopore gui   (Nanopore data)
echo       taxontabletools2       (data analysis)
echo ============================================================
echo.
pause
exit /b 0

REM ==========================================================================
REM  Download a tool and copy its programs into the environment
REM  Usage: call :install_tool NAME URL
REM ==========================================================================
:install_tool
echo.
echo [+] Installing %~1...
set "WORK=%TEMP%\%ENV_NAME%_%~1"
if exist "%WORK%" rmdir /S /Q "%WORK%"
mkdir "%WORK%\unpacked"
if not exist "%CONDA_PREFIX%\bin" mkdir "%CONDA_PREFIX%\bin"

"%CURL%" -fL --progress-bar "%~2" -o "%WORK%\archive"
if errorlevel 1 (
    echo [x] %~1 could not be downloaded. Check your internet connection and run the installer again.
    exit /b 1
)
"%TAR%" -xf "%WORK%\archive" -C "%WORK%\unpacked"
if errorlevel 1 (
    echo [x] %~1 could not be unpacked. Run the installer again.
    exit /b 1
)
for /D %%F in ("%WORK%\unpacked\*") do copy /Y "%%F\bin\*" "%CONDA_PREFIX%\bin\" >nul
if errorlevel 1 (
    echo [x] %~1 could not be copied. Close all APSCALE and TTT windows and run the installer again.
    exit /b 1
)
rmdir /S /Q "%WORK%"
exit /b 0

:fail
echo.
echo Installation did not complete.
echo.
pause
exit /b 1
