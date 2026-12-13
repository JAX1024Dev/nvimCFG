@echo off
setlocal DisableDelayedExpansion
set "HIK_ROOT=%~dp0"
set "NVIM_APPNAME=nvim"
set "XDG_CONFIG_HOME=%HIK_ROOT%config"
set "XDG_DATA_HOME=%HIK_ROOT%var\data"
set "XDG_STATE_HOME=%HIK_ROOT%var\state"
set "XDG_CACHE_HOME=%HIK_ROOT%var\cache"
set "VIM="
set "VIMRUNTIME=%HIK_ROOT%nvim-win64\share\nvim\runtime"
set "VIMINIT="
set "EXINIT="
set "PATH=%HIK_ROOT%nvim-win64\bin;%HIK_ROOT%tools\fzf;%HIK_ROOT%tools\rg;%HIK_ROOT%tools\ctags;%HIK_ROOT%tools\cscope;%HIK_ROOT%tools\svn\bin;%PATH%"
"%HIK_ROOT%nvim-win64\bin\nvim.exe" %*
exit /b %ERRORLEVEL%
