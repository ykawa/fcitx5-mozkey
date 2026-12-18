# fcitx5-mozkey

日本語入力 [Mozkey](https://github.com/koyasi777/mozkey)（Mozc の派生版）を Linux の Fcitx5 で使うための、非公式の接続部分とパッチです。
[chkw-iua/fcitx5-mozkey-chikuwa](https://github.com/chkw-iua/fcitx5-mozkey-chikuwa) の fork で、Mozkey v1.4.0 に対応しています。

## 元の版との違い

- 対応する Mozkey を v1.1.0 から v1.4.0 に上げた
- Zenz（ローカル AI 補正）の Linux 対応は、Mozkey 本体に入った実装を使う。そのため独自パッチの大半を削除した
- llama.cpp のパッチも Mozkey 同梱のものを使う
- 動作を確かめているのは Arch Linux 系（CachyOS）だけ

## 中身

- `unix/fcitx5/` … Fcitx5 アドオン。Mozkey の `src/unix/fcitx5` に置いてビルドする
- `packaging/arch/PKGBUILD` … Arch Linux 用パッケージのビルド手順
- `.github/workflows/release.yml` … タグ `v<pkgver>-<pkgrel>` を push すると、上の PKGBUILD でビルドして下書きリリースを作る
- `packaging/patches/upstream-linux-port.patch` … Mozkey 本体へのパッチ
- `packaging/prepare_daily_dictionary_linux.py` … UT 系などの辞書を、ハッシュを検証しながら取得・生成する
- `packaging/fcitx5/` … Fcitx5 への登録ファイル
- `packaging/apparmor/mozkey` … AppArmor で制限されたアプリから Mozkey へ接続するための許可
- `packaging/build_deb.sh`、`start_local_mozkey.sh` … Debian/Ubuntu 向けの deb 作成と、ローカルでの起動。元の版のまま残しており、この fork では動作を確かめていない

## Mozkey の版を上げるとき

1. 新しいタグで `git apply --check packaging/patches/upstream-linux-port.patch` が通るか確かめる
2. `src/zenz_runtime/llama_runtime.lock.json` の llama.cpp のコミットが変わっていれば、合わせる
3. ビルドして、Fcitx5 での変換と Zenz の起動を確かめる
4. `packaging/arch/PKGBUILD` の `pkgver` を上げてコミットし、タグ `v<pkgver>-1` を push する。下書きリリースの中身を確かめてから公開する

## ライセンス

構成要素ごとに異なります。`LICENSE` と `packaging/copyright` を参照してください。
Mozkey・Mozc・Fcitx の公式プロジェクトとは関係ありません。
