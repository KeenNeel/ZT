@echo off
chcp 65001 >nul
title ZT folder - GitHub から最新を取得 (pull only)
cd /d %~dp0
set REPO_URL=https://github.com/KeenNeel/ZT.git
set BRANCH=main

where git >nul 2>nul
if errorlevel 1 ( echo [ERROR] Git が見つかりません。Git for Windows をインストールしてください。 & pause & exit /b 1 )

if not exist .git (
  echo 初回セットアップ: git init します
  git init -b %BRANCH%
  git remote add origin %REPO_URL%
)

echo GitHub の最新を取得します（このフォルダで編集した内容は上書きされます）
git fetch origin
if errorlevel 1 ( echo [ERROR] fetch に失敗しました。ネット接続を確認してください。 & pause & exit /b 1 )
git reset --hard origin/%BRANCH%
if errorlevel 1 ( echo [ERROR] 取得に失敗しました。 & pause & exit /b 1 )

echo.
echo 取得が完了しました: このフォルダは GitHub の最新と同じ状態です
echo 公開ページ: https://keenneel.github.io/ZT/
pause
