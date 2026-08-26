@echo off
REM ============================================================
REM  一键部署《世界摄影史》网页到 GitHub Pages
REM  在【你自己的电脑】上双击运行本文件
REM  前提:已安装 Git,并已配置 GitHub SSH 密钥
REM        (你给过 git@github.com 格式地址,说明此前应已配置)
REM ============================================================
chcp 65001 >nul
cd /d "%~dp0"
echo [1/5] 初始化仓库...
git init -b main 2>nul || git init
echo [2/5] 添加全部文件...
git add .
echo [3/5] 提交...
git commit -m "部署《世界摄影史》各章详细阐述网页版"
echo [4/5] 关联远程仓库...
git remote remove origin 2>nul
git remote add origin git@github.com:xiaoshao-11y/world-photography.git
echo [5/5] 推送(若远端已有内容,首次请加 -f 强制覆盖;否则请去掉 -f)...
git push -u origin main
if errorlevel 1 (
    echo.
    echo 推送失败。常见原因:
    echo   1. 未配置 SSH 密钥 -> 改用 HTTPS: git remote set-url origin https://github.com/xiaoshao-11y/world-photography.git 后重试(需输入用户名与 Personal Access Token)
    echo   2. 远端分支为 master -> 推送前执行: git branch -M main
    echo   3. 远端已有内容 -> 执行: git pull --rebase origin main 后重推;或仍失败则: git push -u origin main -f
)
pause