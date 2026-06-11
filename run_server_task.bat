@echo off
cd /d "%~dp0"
node serve_web.js > server-5177.log 2> server-5177.err.log
