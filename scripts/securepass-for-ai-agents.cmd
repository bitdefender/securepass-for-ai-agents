@echo off
setlocal
rem Starts the agent of the Bitdefender SecurePass for AI Agents app. The app is installed on its own, outside this
rem plugin; on macOS the script next to this one, without the extension, does the same.
set "app=%LOCALAPPDATA%\Programs\Bitdefender SecurePass for AI Agents\securepass-for-ai-agents.exe"
if exist "%app%" (
    "%app%" %*
    exit /b
)
echo Bitdefender SecurePass for AI Agents is not installed: "%app%" was not found. 1>&2
exit /b 1
