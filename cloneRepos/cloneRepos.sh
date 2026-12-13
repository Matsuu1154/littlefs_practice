#!/bin/bash

BASE_URL="http://localhost/svn"
CONFIG_FILE="repos.conf"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "設定ファイル $CONFIG_FILE が見つかりません"
    exit 1
fi

while read -r DIR REVISION
do
    # 空行・コメント行をスキップ
    [[ -z "$DIR" || "$DIR" =~ ^# ]] && continue

    URL="${BASE_URL}/${DIR}"

    echo "=== Checkout ${DIR} (revision: ${REVISION}) ==="

    if [ "$REVISION" = "HEAD" ]; then
        svn checkout "$URL" "$DIR"
    else
        svn checkout -r "$REVISION" "$URL" "$DIR"
    fi

    if [ $? -ne 0 ]; then
        echo "ERROR: ${DIR} のチェックアウトに失敗しました"
    fi

done < "$CONFIG_FILE"
