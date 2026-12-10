@echo off
chcp 65001 >nul
cd /d %~dp0
echo 正在启动圣诞树，第一次要下载一个小工具，请稍等...
start "" /min cmd /c "npx -y http-server . -p 8000"
for /L %%i in (1,1,30) do (
  curl -s -o nul http://localhost:8000/ && goto :open
  timeout /t 1 /nobreak >nul
)
:open
start http://localhost:8000
echo.
echo 圣诞树已经打开了。这个窗口不要关，关了树就停了。
echo 不想玩的时候，直接关掉这个窗口就行。
pause
