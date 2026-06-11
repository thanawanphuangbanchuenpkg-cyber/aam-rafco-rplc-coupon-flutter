# Local Web Server Troubleshooting

## Symptom

`http://127.0.0.1:5177` sometimes cannot be opened in the in-app browser.

## Cause Found

The Flutter web build itself was valid, but the local server process was not persistent enough.
The previous server was started as a child process of the PowerShell command session. After that session ended or Codex cleaned up process children, the `node` process disappeared. Nothing was left listening on port `5177`, so the browser showed a connection error.

## Current Fix

Use `serve_web.js` as the static server for `build/web`, and start it through `start_web_server.ps1`. The script now creates and runs an on-demand Windows Scheduled Task (`PMSCouponServer5177`) that launches `run_server_task.bat`. This detaches the `node` server from the Codex/PowerShell launcher so it does not disappear when the launcher process exits.

The script:

- stops the old tracked server process from `server-5177.pid`
- clears any process still owning port `5177`
- starts `node serve_web.js`
- writes logs to `server-5177.log` and `server-5177.err.log`
- writes the process id to `server-5177.pid`
- verifies `http://127.0.0.1:5177` returns HTTP 200

## Restart Command

```powershell
.\start_web_server.ps1
```

## Quick Check

```powershell
Invoke-WebRequest -Uri 'http://127.0.0.1:5177' -UseBasicParsing
Get-Content .\server-5177.pid
Get-Content .\server-5177.err.log
```
