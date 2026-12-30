@echo off
rem Creates "Halfway.lnk" in this folder: a shortcut that opens Halfway and has its icon.
rem Keep this file, halfway.ico and halfway.html in the same folder.
rem Nothing is installed. If you move the folder, run this again.
setlocal DisableDelayedExpansion
set "APP_HOME=%~dp0"
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; try { $d=$env:APP_HOME.TrimEnd('\'); $i=Join-Path $d 'halfway.ico'; $p=Join-Path $d 'halfway.html'; foreach($f in 'halfway.ico','halfway.html'){ if(-not (Test-Path -LiteralPath (Join-Path $d $f))){ throw ($f+' was not found next to this file.') } }; $n=Join-Path $d 'Halfway.lnk'; $t=Join-Path (New-Object -ComObject Scripting.FileSystemObject).GetFolder($env:TEMP).ShortPath ('app-'+$PID+'.lnk'); $b=(New-Object -ComObject WScript.Shell).CreateShortcut($t); $b.TargetPath=$env:ComSpec; $b.Description='Halfway'; $b.Save(); Move-Item -LiteralPath $t -Destination $n -Force; $l=(New-Object -ComObject Shell.Application).NameSpace($d).ParseName('Halfway.lnk').GetLink; $l.Path=$p; $l.WorkingDirectory=$d; $l.ShowCommand=1; $l.SetIconLocation($i,0); $l.Save(); Write-Host 'Done. Created Halfway.lnk. You can move it to your Desktop.' } catch { Write-Host $_.Exception.Message; exit 1 }"
set "APP_RESULT=%errorlevel%"
if not defined APP_QUIET pause
exit /b %APP_RESULT%
