# Windows 固有ルール

## 権限昇格

- Windows 上で管理者権限が必要な操作は、Windows の `sudo` コマンドで昇格する（WSL2 内の sudo とは別物）

## シンボリックリンク

- ここでの対象は Windows ファイルシステム上の symlink。WSL2 内のものは通常の `ln -s` でよい
- `New-Item -ItemType SymbolicLink` は Developer Mode オンでも管理者権限で失敗することがある。WSL から `/mnt/c/` への `ln -s` は WSL 形式（LX_SYMLINK）になり Windows から辿れない。作成は必ず `sudo cmd /c "del /f /a ... && mklink ..."` のワンライナーで行う
- `del /f /a` の `/a` は必須。ないと隠しファイルを消せず、`&&` で繋いだ `mklink` ごと静かにスキップされる
- 「先に消してから作る」を分けると、作成失敗時にリンクが消えたままになる。ワンライナーで原子的に
- 元ファイルの属性（Hidden 等）は `(Get-Item <path> -Force).Attributes` で控え、作成後に `attrib` で引き継ぐ。リンク自体に付けるときは `/L` を付ける（デフォルトはリンク先に作用する）
