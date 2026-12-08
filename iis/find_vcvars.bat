@REM Added by Denny Darmawan, 2026: locates Visual Studio C++ build tools and their vcvars scripts.

@echo off

@set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
@if not exist "%VSWHERE%" set "VSWHERE=%ProgramFiles%\Microsoft Visual Studio\Installer\vswhere.exe"
@if not exist "%VSWHERE%" (
    echo Visual Studio installer locator not found: vswhere.exe
    exit /B 1
)

@set "VSINSTALL="
@for /f "usebackq tokens=*" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do @set "VSINSTALL=%%i"
@if not defined VSINSTALL (
    echo No Visual Studio installation with the x86/x64 C++ tools was found.
    exit /B 1
)

@set "VCARGS32=%VSINSTALL%\VC\Auxiliary\Build\vcvars32.bat"
@set "VCARGS64=%VSINSTALL%\VC\Auxiliary\Build\vcvarsx86_amd64.bat"
@set "VSVERSION=unknown"
@for /f "usebackq tokens=*" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationVersion`) do @set "VSVERSION=%%i"
@set "VSPRODUCT="
@for /f "usebackq tokens=*" %%i in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property productId`) do @set "VSPRODUCT=%%i"
@set "VSINSTALLTYPE=unknown product (%VSPRODUCT%)"
@if /i "%VSPRODUCT%"=="Microsoft.VisualStudio.Product.BuildTools" set "VSINSTALLTYPE=standalone Build Tools"
@if /i "%VSPRODUCT%"=="Microsoft.VisualStudio.Product.Community" set "VSINSTALLTYPE=complete Visual Studio IDE"
@if /i "%VSPRODUCT%"=="Microsoft.VisualStudio.Product.Professional" set "VSINSTALLTYPE=complete Visual Studio IDE"
@if /i "%VSPRODUCT%"=="Microsoft.VisualStudio.Product.Enterprise" set "VSINSTALLTYPE=complete Visual Studio IDE"
@set "VCTOOLSVERSION=unknown"
@if exist "%VSINSTALL%\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt" set /p "VCTOOLSVERSION="<"%VSINSTALL%\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt"
@if not exist "%VCARGS32%" (
    echo Visual Studio x86 vcvars script not found: "%VCARGS32%"
    exit /B 1
)
@if not exist "%VCARGS64%" (
    echo Visual Studio x64 vcvars script not found: "%VCARGS64%"
    exit /B 1
)
@echo Using %VSINSTALLTYPE% version %VSVERSION% with VC tools %VCTOOLSVERSION% at "%VSINSTALL%"
@exit /B 0