@REM Modified by Denny Darmawan, 2026: updated dependency versions, download URLs, and conditional download handling.

@set CMAKE=cmake-3.31.12-windows-i386.zip
@set PCRE=pcre2-10.50.zip
@set ZLIB=zlib-1.4.tar.gz
@set LIBXML2=libxml2-v2.13.9.tar.gz
@set LUA=lua-5.4.9.tar.gz
@set CURL=curl-7.88.1.zip
@set APACHE_SRC=httpd-2.4.72.tar.gz
@set APACHE_BIN32=httpd-2.4.72-261209-win32-vs18.zip
@set APACHE_BIN64=httpd-2.4.72-261209-Win64-VS18.zip
@set YAJL=yajl-2.1.0.zip
@set SSDEEP=ssdeep-2.14.1.tar.gz
@set SSDEEP_BIN=ssdeep-2.14.1-win32-binary.zip

@set CMAKE_URL=https://cmake.org/files/v3.31/%CMAKE%  
@set PCRE_URL=https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.50/%PCRE% 
@set ZLIB_URL=https://zlib.net/%ZLIB%
@set LIBXML2_URL=https://gitlab.gnome.org/GNOME/libxml2/-/archive/v2.13.9/%LIBXML2% 
@set LUA_URL=https://www.lua.org/ftp/%LUA%
@set CURL_URL=https://curl.se/download/%CURL% 
@set APACHE_SRC_URL=https://dlcdn.apache.org/httpd/%APACHE_SRC%
@set APACHE_BIN_URL=https://www.apachelounge.com/download/VS18/binaries
@set YAJL_URL=https://github.com/lloyd/yajl/archive/refs/tags/2.1.0.zip
@set SSDEEP_URL=https://github.com/ssdeep-project/ssdeep/releases/download/release-2.14.1

@if not exist %SOURCE_DIR% mkdir %SOURCE_DIR%

@set "DEPENDENCIES="
@if not exist %SOURCE_DIR%\%CMAKE% set DEPENDENCIES=%DEPENDENCIES% %CMAKE_URL% %SOURCE_DIR%\%CMAKE%
@if not exist %SOURCE_DIR%\%PCRE% set DEPENDENCIES=%DEPENDENCIES% %PCRE_URL% %SOURCE_DIR%\%PCRE%
@if not exist %SOURCE_DIR%\%ZLIB% set DEPENDENCIES=%DEPENDENCIES% %ZLIB_URL% %SOURCE_DIR%\%ZLIB%
@if not exist %SOURCE_DIR%\%LIBXML2% set DEPENDENCIES=%DEPENDENCIES% %LIBXML2_URL% %SOURCE_DIR%\%LIBXML2%
@if not exist %SOURCE_DIR%\%LUA% set DEPENDENCIES=%DEPENDENCIES% %LUA_URL% %SOURCE_DIR%\%LUA%
@if not exist %SOURCE_DIR%\%CURL% set DEPENDENCIES=%DEPENDENCIES% %CURL_URL% %SOURCE_DIR%\%CURL%
@if not exist %SOURCE_DIR%\%APACHE_SRC% set DEPENDENCIES=%DEPENDENCIES% %APACHE_SRC_URL% %SOURCE_DIR%\%APACHE_SRC%
@if not exist %SOURCE_DIR%\%APACHE_BIN32% set DEPENDENCIES=%DEPENDENCIES% %APACHE_BIN_URL%/%APACHE_BIN32% %SOURCE_DIR%\%APACHE_BIN32%
@if not exist %SOURCE_DIR%\%APACHE_BIN64% set DEPENDENCIES=%DEPENDENCIES% %APACHE_BIN_URL%/%APACHE_BIN64% %SOURCE_DIR%\%APACHE_BIN64%
@if not exist %SOURCE_DIR%\%YAJL% set DEPENDENCIES=%DEPENDENCIES% %YAJL_URL% %SOURCE_DIR%\%YAJL%
@if not exist %SOURCE_DIR%\%SSDEEP% set DEPENDENCIES=%DEPENDENCIES% %SSDEEP_URL%/%SSDEEP% %SOURCE_DIR%\%SSDEEP%
@if not exist %SOURCE_DIR%\%SSDEEP_BIN% set DEPENDENCIES=%DEPENDENCIES% %SSDEEP_URL%/%SSDEEP_BIN% %SOURCE_DIR%\%SSDEEP_BIN%

@if not defined DEPENDENCIES goto :skip_download

bitsadmin.exe /transfer "Downloading dependencies..." /priority foreground /dynamic %DEPENDENCIES%
@if NOT (%ERRORLEVEL%) == (0) goto :failed_to_download
@exit /B 0

:failed_to_download
@echo. && echo Failed to download dependency files... Try again or manually download the files to %SOURCE_DIR% and comment "@call download_files.bat" from build_dependencies.bat
@goto failed

:failed
@exit /B 1

:skip_download
@exit /B 0
