@echo off
chcp 65001 >nul
echo ========================================
echo  gstack-dev-workflow 自动发布脚本
echo ========================================
echo.

REM 检查 GitHub Desktop 是否安装
if exist "%LOCALAPPDATA%\GitHubDesktop\GitHubDesktop.exe" (
    echo [1/3] 找到 GitHub Desktop，正在启动...
    start "" "%LOCALAPPDATA%\GitHubDesktop\GitHubDesktop.exe"
) else if exist "%ProgramFiles%\GitHub Desktop\GitHubDesktop.exe" (
    echo [1/3] 找到 GitHub Desktop，正在启动...
    start "" "%ProgramFiles%\GitHub Desktop\GitHubDesktop.exe"
) else (
    echo [错误] 未找到 GitHub Desktop，请先安装
    pause
    exit /b 1
)

echo.
echo [2/3] 请按以下步骤操作：
echo.
echo 步骤 1：在 GitHub Desktop 中登录你的账号
echo 步骤 2：点击 "File" -^> "Add local repository"
echo 步骤 3：选择这个文件夹：
echo       C:\Users\Toney\WorkBuddy\20260321225753\github-gstack-dev-workflow
echo 步骤 4：点击 "Add repository"
echo 步骤 5：点击 "Publish repository"
echo       - Name: gstack-dev-workflow
echo       - Description: gstack-style 全栈开发工作流 for WorkBuddy
echo       - 保持 "Keep this code private" 未勾选
echo 步骤 6：点击 "Publish repository" 按钮
echo.
echo [3/3] 发布完成后：
echo 1. 打开浏览器访问：https://github.com/Toney51999/gstack-dev-workflow
echo 2. 点击 "Releases" -^> "Create a new release"
echo 3. Tag: v2.0.0
echo 4. 上传文件：gstack-dev-workflow-v2.0.0-release.zip
echo.
echo ========================================
echo 按任意键打开 GitHub Desktop...
echo ========================================
pause >nul

REM 再次尝试启动 GitHub Desktop
if exist "%LOCALAPPDATA%\GitHubDesktop\GitHubDesktop.exe" (
    start "" "%LOCALAPPDATA%\GitHubDesktop\GitHubDesktop.exe"
) else if exist "%ProgramFiles%\GitHub Desktop\GitHubDesktop.exe" (
    start "" "%ProgramFiles%\GitHub Desktop\GitHubDesktop.exe"
)

echo.
echo GitHub Desktop 已启动，请按照上述步骤操作。
echo.
pause
