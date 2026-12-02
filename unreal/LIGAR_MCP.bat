@echo off
rem Liga o Claude Code (no teu PC) ao editor do Unreal, atraves do MCP
rem runreal/unreal-mcp (licenca MIT). Corre uma vez; depois fica registado.
setlocal
where node >nul 2>nul
if errorlevel 1 (
  echo Falta o Node.js. Instala a versao LTS de https://nodejs.org e volta a correr este ficheiro.
  pause
  exit /b 1
)
where claude >nul 2>nul
if errorlevel 1 (
  echo Falta o Claude Code no terminal. Instala com:  npm install -g @anthropic-ai/claude-code
  echo ou usa a app Claude Desktop e segue o README desta pasta.
  pause
  exit /b 1
)
echo A registar o MCP do Unreal no Claude Code...
claude mcp add unreal --scope user -- cmd /c npx -y @runreal/unreal-mcp@0.1.4
if errorlevel 1 (
  echo Nao consegui registar. Se ja estava registado, esta tudo bem: ve com  claude mcp list
  pause
  exit /b 1
)
echo.
echo Feito. Abre o teu projeto no Unreal (com o Python e a Remote Execution ligados,
echo ver README.md) e depois abre o Claude Code na pasta do jogo.
pause
