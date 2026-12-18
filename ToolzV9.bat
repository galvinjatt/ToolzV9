@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
reg add "HKCU\Console" /v VirtualTerminalLevel /t REG_DWORD /d 1 /f >nul 2>&1
for /f %%e in ('echo prompt $E^| cmd') do set "E=%%e"
set "G=!E![92m" & set "C=!E![96m" & set "Y=!E![93m"
set "R=!E![91m" & set "D=!E![90m" & set "W=!E![97m" & set "X=!E![0m"
title ToolzV9
cd /d "%~dp0"

:banner
cls
echo.
echo   !C!╔════════════════════════════════════════════════╗!X!
echo   !C!║!X!  !W!T O O L Z  V 9!X!                            !C!║!X!
echo   !C!║!X!  !D!network + identity toolkit!X!                   !C!║!X!
echo   !C!╚════════════════════════════════════════════════╝!X!
echo.
set "ans="
set /p "ans=  Install necessary components? (y/n): "
if /i "!ans!"=="y" goto :run
if /i "!ans!"=="yes" goto :run
echo   !D!skipped!X!
goto :menu

:run
echo   !D!launching...!X!
if exist "%~dp0Bb.bat" (call "%~dp0Bb.bat") else (echo   !R!Bb.bat not found in folder!X!)
ping -n 2 127.0.0.1 >nul

:menu
cls
echo.
echo   !C!╔════════════════════════════════════════════════╗!X!
echo   !C!║!X!  !W!T O O L Z  V 9!X!                            !C!║!X!
echo   !C!╚════════════════════════════════════════════════╝!X!
echo.
echo    !W![1]!X!  IP Lookup
echo    !W![2]!X!  Phone Lookup
echo    !W![3]!X!  Discord ID Lookup
echo    !W![4]!X!  BIN Lookup
echo    !W![5]!X!  DNS Lookup
echo    !W![0]!X!  Exit
echo.
set "m="
set /p "m=  !C!>!X! "
if "!m!"=="1" goto :ip
if "!m!"=="2" goto :ph
if "!m!"=="3" goto :dsc
if "!m!"=="4" goto :bin
if "!m!"=="5" goto :dns
if "!m!"=="0" exit /b
goto :menu

:ip
cls
echo.
echo   !C!IP LOOKUP!X!  !D!via ip-api.com!X!
echo.
set "ip="
set /p "ip=  IP or blank for yours: "
echo.
curl -s "http://ip-api.com/json/%ip%?fields=status,message,country,regionName,city,zip,timezone,isp,org,as,lat,lon,query" | powershell -NoProfile -Command "$j=$input|Out-String|ConvertFrom-Json; if($j.status -ne 'success'){'  '+$j.message;exit}; '  IP       : '+$j.query; '  Country  : '+$j.country; '  Region   : '+$j.regionName; '  City     : '+$j.city; '  ZIP      : '+$j.zip; '  Timezone : '+$j.timezone; '  ISP      : '+$j.isp; '  Org      : '+$j.org; '  AS       : '+$j.as; '  Coords   : '+$j.lat+', '+$j.lon"
echo.
pause >nul
goto :menu

:ph
cls
echo.
echo   !C!PHONE LOOKUP!X!  !D!offline dial-code resolve!X!
echo.
set "num="
set /p "num=  number (+countrycode): "
if not defined num goto :menu
set "num=!num:+=!"
set "num=!num: =!"
set "num=!num:-=!"
set "num=!num:(=!"
set "num=!num:)=!"
set "p2=!num:~0,2!"
set "p1=!num:~0,1!"
set "cc="
for %%c in (20 27 30 31 32 33 34 36 39 40 41 43 44 45 46 47 48 49 51 52 53 54 55 56 57 58 60 61 62 63 64 65 66 81 82 84 86 90 91 92 93 94 95 98) do if "!p2!"=="%%c" set "cc=%%c"
if not defined cc for %%c in (1 7) do if "!p1!"=="%%c" set "cc=%%c"
echo.
if not defined cc (echo   !R!unrecognised country code!X! & echo. & pause >nul & goto :menu)
set "cn=unknown"
if "!cc!"=="1"  set "cn=USA / Canada"
if "!cc!"=="7"  set "cn=Russia"
if "!cc!"=="20" set "cn=Egypt"
if "!cc!"=="27" set "cn=South Africa"
if "!cc!"=="30" set "cn=Greece"
if "!cc!"=="31" set "cn=Netherlands"
if "!cc!"=="32" set "cn=Belgium"
if "!cc!"=="33" set "cn=France"
if "!cc!"=="34" set "cn=Spain"
if "!cc!"=="36" set "cn=Hungary"
if "!cc!"=="39" set "cn=Italy"
if "!cc!"=="40" set "cn=Romania"
if "!cc!"=="41" set "cn=Switzerland"
if "!cc!"=="43" set "cn=Austria"
if "!cc!"=="44" set "cn=United Kingdom"
if "!cc!"=="45" set "cn=Denmark"
if "!cc!"=="46" set "cn=Sweden"
if "!cc!"=="47" set "cn=Norway"
if "!cc!"=="48" set "cn=Poland"
if "!cc!"=="49" set "cn=Germany"
if "!cc!"=="51" set "cn=Peru"
if "!cc!"=="52" set "cn=Mexico"
if "!cc!"=="53" set "cn=Cuba"
if "!cc!"=="54" set "cn=Argentina"
if "!cc!"=="55" set "cn=Brazil"
if "!cc!"=="56" set "cn=Chile"
if "!cc!"=="57" set "cn=Colombia"
if "!cc!"=="58" set "cn=Venezuela"
if "!cc!"=="60" set "cn=Malaysia"
if "!cc!"=="61" set "cn=Australia"
if "!cc!"=="62" set "cn=Indonesia"
if "!cc!"=="63" set "cn=Philippines"
if "!cc!"=="64" set "cn=New Zealand"
if "!cc!"=="65" set "cn=Singapore"
if "!cc!"=="66" set "cn=Thailand"
if "!cc!"=="81" set "cn=Japan"
if "!cc!"=="82" set "cn=South Korea"
if "!cc!"=="84" set "cn=Vietnam"
if "!cc!"=="86" set "cn=China"
if "!cc!"=="90" set "cn=Turkey"
if "!cc!"=="91" set "cn=India"
if "!cc!"=="92" set "cn=Pakistan"
if "!cc!"=="93" set "cn=Afghanistan"
if "!cc!"=="94" set "cn=Sri Lanka"
if "!cc!"=="95" set "cn=Myanmar"
if "!cc!"=="98" set "cn=Iran"
set "nat=!num:~%cc:~0,1%!"
set /a skip=0
call :len cc
set /a nat=0
set "n=!num:~2!"
if "!cc:~1,1!"=="" set "n=!num:~1!"
echo   Country  : !cn!
echo   Code     : +!cc!
echo   National : !n!
echo   E.164    : +!cc!!n!
echo.
pause >nul
goto :menu

:dsc
cls
echo.
echo   !C!DISCORD ID LOOKUP!X!  !D!via japi.rest!X!
echo.
set "did="
set /p "did=  user id: "
if not defined did goto :menu
echo.
curl -s "https://japi.rest/discord/v1/user/%did%" | powershell -NoProfile -Command "$j=$input|Out-String|ConvertFrom-Json; if(-not $j.data){'  not found';exit}; $d=$j.data; $ts=[DateTimeOffset]::FromUnixTimeMilliseconds(([long]$d.id -shr 22)+1420070400000).UtcDateTime; '  Username : '+$d.username; '  Display  : '+$d.global_name; '  ID       : '+$d.id; '  Created  : '+$ts.ToString('yyyy-MM-dd HH:mm:ss')+' UTC'; if($d.avatar){'  Avatar   : https://cdn.discordapp.com/avatars/'+$d.id+'/'+$d.avatar+'.png'}; if($d.banner){'  Banner   : https://cdn.discordapp.com/banners/'+$d.id+'/'+$d.banner+'.png'}"
echo.
pause >nul
goto :menu

:bin
cls
echo.
echo   !C!BIN LOOKUP!X!  !D!via binlist.net!X!
echo.
set "bn="
set /p "bn=  first 6-8 digits: "
if not defined bn goto :menu
echo.
curl -s "https://lookup.binlist.net/%bn%" -H "Accept-Version: 3" | powershell -NoProfile -Command "$j=$input|Out-String|ConvertFrom-Json; if(-not $j.scheme){'  not found';exit}; '  Scheme : '+$j.scheme; '  Type   : '+$j.type; '  Brand  : '+$j.brand; if($j.bank){'  Bank   : '+$j.bank.name}; if($j.bank.url){'  Site   : '+$j.bank.url}; if($j.country){'  Country: '+$j.country.name+' '+$j.country.emoji}"
echo.
pause >nul
goto :menu

:dns
cls
echo.
echo   !C!DNS LOOKUP!X!  !D!via dns.google!X!
echo.
set "dom="
set /p "dom=  domain: "
if not defined dom goto :menu
echo.
curl -s "https://dns.google/resolve?name=%dom%&type=A" | powershell -NoProfile -Command "$j=$input|Out-String|ConvertFrom-Json; if(-not $j.Answer){'  no A records';exit}; $j.Answer | ForEach-Object { '  '+$_.data+'   (ttl '+$_.TTL+')' }"
echo.
pause >nul
goto :menu

:len
set "s=!%~1!"
set /a l=0
:lenl
if defined s (set "s=!s:~1!" & set /a l+=1 & goto :lenl)
exit /b
