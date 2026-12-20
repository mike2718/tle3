@echo off
cd /d "%~dp0"

del /q tle.txt

c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://live.ariss.org/iss.txt" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=active&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=amateur&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=visual&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=cubesat&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=education&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=engineering&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=geo&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=globalstar&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=gnss&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=intelsat&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=iridium-NEXT&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=military&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=oneweb&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=orbcomm&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=resource&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=satnogs&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=science&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=spire&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=starlink&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=swarm&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=weather&FORMAT=tle" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?GROUP=x-comm&FORMAT=tle" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://celestrak.org/NORAD/elements/gp.php?INTDES=1998-067&FORMAT=tle" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://amsat.org/tle/current/nasabare.txt" >> tle.txt

c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://r4uab.ru/satonline.txt" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://api.tinygs.com/v1/tinygs_supported.txt" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "http://tle.pe0sat.nl/kepler/mykepler.txt" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "http://tle.pe0sat.nl/kepler/amateur.txt" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://satgs.ru/satonline.txt" >> tle.txt
rem c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://db.satnogs.org/api/tle/?format=3le" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "http://119.45.229.166/pages/AUTOTLE-BY04.txt" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "http://tle.today/mine/e603cd54a03b47cbbd059a2902d5db1f/tle.today.txt" >> tle.txt
c:\cmdtool64\curl.exe -# -f -A "Mozilla/5.0" "https://tledata.xanyi.eu.org/tledata/all.txt" >> tle.txt

pause
