#!/usr/bin/env bash
if [ -z "${1:-}" ]; then
  read -rp "Enter package name to restore (e.g. com.transsion.phonemaster): " PKG
else
  PKG="$1"
fi

adb shell cmd package install-existing "$PKG"