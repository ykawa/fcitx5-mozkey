#!/usr/bin/env bash
# archlinux:base-devel のコンテナ内で root として実行し、packaging/arch/PKGBUILD をビルドする。
# 使い方: ci-build.sh <PKGBUILD のあるフォルダ> <パッケージの出力先>
set -euo pipefail

src="$(realpath "$1")"
out="$(realpath "$2")"

mapfile -t deps < <(bash -c '. "$1"; printf "%s\n" "${depends[@]}" "${makedepends[@]}"' _ "$src/PKGBUILD")

pacman -Syu --noconfirm --needed "${deps[@]}"

# makepkg は root では動かないので、専用のユーザーでビルドする
useradd -m builder
install -d -o builder /home/builder/build
cp "$src/PKGBUILD" /home/builder/build/
chown builder /home/builder/build/PKGBUILD
chmod 777 "$out"
su builder -c "cd /home/builder/build && PKGDEST='$out' makepkg --noconfirm"

ls -l "$out"
