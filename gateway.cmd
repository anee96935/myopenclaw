@echo off
rem OpenClaw Gateway (v2026.2.9)
set PATH=c:\Users\ANIL\AppData\Roaming\Code\User\globalStorage\github.copilot-chat\debugCommand;c:\Users\ANIL\AppData\Roaming\Code\User\globalStorage\github.copilot-chat\copilotCli;C:\Program Files (x86)\Microsoft SDKs\Azure\CLI2\wbin;C:\WINDOWS\system32;C:\WINDOWS;C:\WINDOWS\System32\Wbem;C:\WINDOWS\System32\WindowsPowerShell\v1.0\;C:\WINDOWS\System32\OpenSSH\;C:\Program Files\Git\cmd;C:\Program Files\MongoDB\Server\6.0\bin;C:\Program Files\OpenSSL-Win64\bin;C:\Program Files\cursor\resources\app\bin;C:\Program Files\Docker\Docker\resources\bin;C:\Program Files\nodejs\;C:\Ruby34-x64\bin;C:\Users\ANIL\AppData\Local\Microsoft\WindowsApps;C:\Users\ANIL\AppData\Local\Programs\Microsoft VS Code\bin;C:\Program Files\nodejs\;C:\Users\ANIL\AppData\Local\Programs\cursor\resources\app\bin;C:\Users\ANIL\AppData\Roaming\npm;C:\Users\ANIL\AppData\Local\Programs\Antigravity\bin
set OPENCLAW_GATEWAY_PORT=18789
set OPENCLAW_GATEWAY_TOKEN=f34810fa285df4ab75e2a9eb19fbdacd590d07a4c483358c
set OPENCLAW_SYSTEMD_UNIT=openclaw-gateway.service
set OPENCLAW_SERVICE_MARKER=openclaw
set OPENCLAW_SERVICE_KIND=gateway
set OPENCLAW_SERVICE_VERSION=2026.2.9
"C:\Program Files\nodejs\node.exe" C:\Users\ANIL\AppData\Roaming\npm\node_modules\openclaw\dist\index.js gateway --port 18789
