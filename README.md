# fcitx5-mozkey

日本語入力 [Mozkey](https://github.com/koyasi777/mozkey)（Mozc の派生版）を Linux の Fcitx5 で使うための、非公式の接続部分とパッチです。
[chkw-iua/fcitx5-mozkey-chikuwa](https://github.com/chkw-iua/fcitx5-mozkey-chikuwa) の fork で、Mozkey v1.4.0 に対応しています。

## 元の版との違い

- 対応する Mozkey を v1.1.0 から v1.4.0 に上げた
- Zenz（ローカル AI 補正）の Linux 対応は、Mozkey 本体に入った実装を使う。そのため独自パッチの大半を削除した
- llama.cpp のパッチも Mozkey 同梱のものを使う
- Arch Linux 系を対象にし、deb の作成スクリプトと AppArmor 設定は削除した

## 中身

- `unix/fcitx5/` … Fcitx5 アドオン。Mozkey の `src/unix/fcitx5` に置いてビルドする
- `packaging/patches/upstream-linux-port.patch` … Mozkey 本体へのパッチ
- `packaging/prepare_daily_dictionary_linux.py` … UT 系などの辞書を、ハッシュを検証しながら取得・生成する
- `packaging/fcitx5/` … Fcitx5 への登録ファイル

## Mozkey の版を上げるとき

1. 新しいタグで `git apply --check packaging/patches/upstream-linux-port.patch` が通るか確かめる
2. `src/zenz_runtime/llama_runtime.lock.json` の llama.cpp のコミットが変わっていれば、合わせる
3. ビルドして、Fcitx5 での変換と Zenz の起動を確かめる

## ライセンス

構成要素ごとに異なります。`LICENSE` と `packaging/copyright` を参照してください。
Mozkey・Mozc・Fcitx の公式プロジェクトとは関係ありません。
