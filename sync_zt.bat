@echo off
chcp 65001 >nul
title ZT folder - GitHub auto sync
cd /d %~dp0
set REPO=KeenNeel/ZT
set REPO_URL=https://github.com/KeenNeel/ZT.git
set BRANCH=main

where git >nul 2>nul
if errorlevel 1 ( echo [ERROR] Git が見つかりません。Git for Windows をインストールしてください。 & pause & exit /b 1 )

if not exist .git (
  echo 初回セットアップ: git init します
  git init -b %BRANCH%
  git remote add origin %REPO_URL%
)
git config user.name >nul 2>nul || git config user.name "KeenNeel"
git config user.email >nul 2>nul || git config user.email "papagoukaku@gmail.com"

rem リポジトリが GitHub 側に無ければ gh で作成する
git ls-remote %REPO_URL% >nul 2>nul
if errorlevel 1 (
  where gh >nul 2>nul
  if not errorlevel 1 (
    echo GitHub にリポジトリ %REPO% を作成します
    gh repo create %REPO% --public --source . --remote origin
  ) else (
    echo [注意] GitHub 側にリポジトリがありません。https://github.com/new で ZT を作成してから再実行してください。
  )
)

git add -A
git status --porcelain | findstr . >nul
if not errorlevel 1 (
  git commit -m "sync %date% %time%"
) else (
  echo 変更はありません
)
git pull --rebase origin %BRANCH% 2>nul
git push -u origin %BRANCH%
if errorlevel 1 ( echo [ERROR] push に失敗しました。ネット接続と GitHub ログインを確認してください。 & pause & exit /b 1 )

rem GitHub Pages を有効化 (済みなら何も起きません)
where gh >nul 2>nul && gh api -X POST repos/%REPO%/pages -f "source[branch]=main" -f "source[path]=/" >nul 2>nul

echo.
echo 同期が完了しました: https://keenneel.github.io/ZT/
pause
