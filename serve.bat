@echo off
echo ========================================
echo   我的日常 - 手机端访问启动器
echo ========================================
echo.

where python >nul 2>nul
if %errorlevel% equ 0 (
    echo 启动 HTTP 服务器 (端口 8080)...
    echo.
    echo 手机操作步骤:
    echo 1. 确保手机连接了同一个 WiFi
    echo 2. 在本窗口查看本机 IP:
    for /f "tokens=4 delims=: " %%i in ('ipconfig ^| findstr /i "IPv4"') do set MY_IP=%%i
    echo    本机 IP: %MY_IP%
    echo 3. 手机浏览器打开: http://%MY_IP%:8080/daily-planner/
    echo 4. 用 Safari/Chrome 的"添加到主屏幕"可生成图标
    echo.
    echo 按 Ctrl+C 停止服务器
    echo ========================================
    echo.
    python -m http.server 8080
) else (
    echo 未检测到 Python，尝试使用 PowerShell 启动...
    echo.
    echo 请手动执行以下命令:
    echo.
    echo   powershell -Command "Start-Job { New-Object Net.HttpListener }; $p=New-Object Net.HttpListener; ..."
    echo.
    echo 或安装 Python 后重试 (https://www.python.org/downloads/)
    pause
)
