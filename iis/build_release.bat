@REM Modified by Denny Darmawan, 2026: updated Visual Studio detection and release packaging for dependency variants.


echo "Building release..."

set RELEASE_DIR=release
set OUTPUT_DIR=%cd%\dependencies\release_files
set CURRENT_DIR=%cd%

set AMD64=%RELEASE_DIR%\amd64
set X86=%RELEASE_DIR%\x86

mkdir "%RELEASE_DIR%"

mkdir "%AMD64%"

mkdir "%X86%"

@call find_vcvars.bat
@if NOT (%ERRORLEVEL%) == (0) goto build_failed

set SSDEEP_ARCH="x64"
call build_dependencies.bat "%VCARGS64%"
@if NOT (%ERRORLEVEL%) == (0) goto build_failed
call build_modsecurity.bat "%VCARGS64%"
@if NOT (%ERRORLEVEL%) == (0) goto build_failed 

copy "%OUTPUT_DIR%\libapr-1.dll" "%AMD64%"
copy "%OUTPUT_DIR%\libapriconv-1.dll" "%AMD64%"
copy "%OUTPUT_DIR%\libaprutil-1.dll" "%AMD64%"
copy "%OUTPUT_DIR%\libexpat.dll" "%AMD64%"
copy "%OUTPUT_DIR%\libcurl.dll" "%AMD64%"
copy "%OUTPUT_DIR%\libxml2.dll" "%AMD64%"
copy "%OUTPUT_DIR%\lua%LUA_VERSION%.dll" "%AMD64%"
copy "%OUTPUT_DIR%\mlogc.exe" "%AMD64%"
copy "%OUTPUT_DIR%\ModSecurityIIS.dll" "%AMD64%"
copy "%OUTPUT_DIR%\zlib1.dll" "%AMD64%"
copy "%OUTPUT_DIR%\yajl.dll" "%AMD64%"
copy "%OUTPUT_DIR%\fuzzy.dll" "%AMD64%"
@if "%PCRE_VER%" == "pcre2" (
    copy "%OUTPUT_DIR%\pcre2-8.dll" "%AMD64%"
) else (
    copy "%OUTPUT_DIR%\pcre.dll" "%AMD64%"
)

set SSDEEP_ARCH="x86"
call build_dependencies.bat "%VCARGS32%"
@if NOT (%ERRORLEVEL%) == (0) goto build_failed
call build_modsecurity.bat "%VCARGS32%"
@if NOT (%ERRORLEVEL%) == (0) goto build_failed

copy "%OUTPUT_DIR%\libapr-1.dll" "%X86%"
copy "%OUTPUT_DIR%\libapriconv-1.dll" "%X86%"
copy "%OUTPUT_DIR%\libaprutil-1.dll" "%X86%"
copy "%OUTPUT_DIR%\libexpat.dll" "%X86%"
copy "%OUTPUT_DIR%\libcurl.dll" "%X86%"
copy "%OUTPUT_DIR%\libxml2.dll" "%X86%"
copy "%OUTPUT_DIR%\lua%LUA_VERSION%.dll" "%X86%"
copy "%OUTPUT_DIR%\mlogc.exe" "%X86%"
copy "%OUTPUT_DIR%\ModSecurityIIS.dll" "%X86%"
copy "%OUTPUT_DIR%\zlib1.dll" "%X86%"
copy "%OUTPUT_DIR%\yajl.dll" "%X86%"
copy "%OUTPUT_DIR%\fuzzy.dll" "%X86%"
@if "%PCRE_VER%" == "pcre2" (
    copy "%OUTPUT_DIR%\pcre2-8.dll" "%X86%"
) else (
    copy "%OUTPUT_DIR%\pcre.dll" "%X86%"
)

:: copy %OUTPUT_DIR%\Installer.exe %RELEASE_DIR%
:: copy %OUTPUT_DIR%\ModSecurity.xml %RELEASE_DIR%
:: copy %OUTPUT_DIR%\owasp_csr.zip %RELEASE_DIR%
:: copy %OUTPUT_DIR%\README.txt %RELEASE_DIR%


exit /B 0

:build_failed
@echo Problems during the building phase
@goto failed

:failed
@cd %CURRENT_DIR%
@exit /B 1

