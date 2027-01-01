set PLAT=x86
IF "%Platform%"=="x64" set PLAT=x64

cl.exe /c /GS- calc_popup.c /Focalc_popup.%PLAT%.o /I..\..
