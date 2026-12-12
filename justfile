# https://just.systems

# レシピ一覧を表示する
default:
    @just --list

# Nixでエクスポートしたゲームをビルドする (./result/bin/survivors)
build:
    nix build -L

# ゲームをターミナルで動かす
run:
    godot --path godot

# Godotエディタでプロジェクトを開く
edit:
    godot -e --path godot

# エディタをheadlessで起動する (GDScriptのLSPサーバーだけ使いたいとき)
headless:
    godot --headless --editor --path godot
