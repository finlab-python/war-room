#!/bin/sh
# 每天更新：抓新年報 → AI 抽關係 → 重建 ClickHouse → 更新公開版。每一步都只處理新的。
# chDB 一次只能一個程式開，本機網站（war-room）要先關。
set -e
cd "$(dirname "$0")"
uv run --extra pipeline python pipeline/fetch.py
uv run --extra pipeline python pipeline/fetch.py  # 第二輪補上被證交所限流的
uv run --extra pipeline python pipeline/extract.py
uv run --extra pipeline python pipeline/build.py
./deploy.sh
