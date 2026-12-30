# WSL2 固有ルール

## パスとファイルシステム

- Windows のホームディレクトリ名は WSL2 のユーザー名と一致するとは限らない。`/mnt/c/Users/<名前>` を推測で組み立てず、`$env:USERPROFILE` で確認する
- パス変換は手書きせず WSL2 側の `wslpath` を使う（`-w` で Windows パス、`-u` で WSL パス）
- `/mnt/c` 越しのファイル操作は 9P 経由で非常に遅い。リポジトリは WSL 側、Windows アプリが触るファイルは Windows 側に置く
- Windows 側で作ったファイルを WSL で実行すると CRLF で死ぬことがある（`bad interpreter: /bin/bash^M` はこれ）
- Windows 側での作業中、カレントディレクトリが UNC パス（`\wsl$\...` など）だと `cmd` 系コマンドが動かないことがある

## Windows から WSL2 へのコマンド実行

- `wsl --shell-type login << 'SCRIPT'` のヒアドキュメント形式で渡す
- シェル決め打ち（`wsl -e bash` 等）はしない。ログインシェルの環境構築（プロキシ等）を素通りするし、デフォルトシェルは変わりうる。スクリプトは POSIX 互換寄りに書く
- `wsl <シェル> -c '...'` はクォートが三段解釈で壊れやすい。使わない
- スクリプトにヒアドキュメントが含まれる場合、デリミタ名の衝突で外側が早期終了する。内容に含まれない名前にすること
- 呼び出し元が PowerShell の場合、`<<` は構文エラーになるし、パイプ（`@'...'@ | wsl`）も UTF-16 BOM と CRLF が混入して壊れる（`command not found: ﻿locale^M` のような事故になる）。BOM なし UTF-8 の一時ファイルに書いて cmd の `<` リダイレクトで渡す：

  ```powershell
  $tmp = [System.IO.Path]::GetTempFileName()
  [System.IO.File]::WriteAllText($tmp, "スクリプト本文`n", (New-Object System.Text.UTF8Encoding $false))
  cmd /c "wsl --shell-type login < `"$tmp`""
  Remove-Item $tmp
  ```
