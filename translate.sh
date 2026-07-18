#!/bin/bash

# .env ファイルから API Key を読み込む
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# API Key の存在チェック
if [ -z "$GEMINI_API_KEY" ]; then
  echo "エラー: .env ファイルに GEMINI_API_KEY が設定されていません。"
  exit 1
fi

# EPUBファイル名の指定チェック
if [ -z "$1" ]; then
  echo "使い方: ./translate.sh <翻訳したいEPUBファイル名>"
  exit 1
fi

# 翻訳実行
uv run python make_book.py \
  --book_name "$1" \
  --gemini_key "$GEMINI_API_KEY" \
  --model gemini \
  --model_list "gemini-flash-lite-latest,gemini-3.1-flash-lite,gemini-3.5-flash,gemini-3-flash-preview" \
  --accumulated_num 2000 \
  --language "Japanese"
