#!/bin/bash

# Load settings from the .env file
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Check that the API key is set
if [ -z "$LLM_API_KEY" ]; then
  echo "Error: LLM_API_KEY is not set in the .env file."
  exit 1
fi

# Check that an EPUB file name was given
if [ -z "$1" ]; then
  echo "Usage: ./translate.sh <EPUB file to translate>"
  exit 1
fi

# Run the translation
uv run python make_book.py \
  --book_name "$1" \
  --gemini_key "$LLM_API_KEY" \
  --model "${MODEL:-gemini}" \
  --model_list "${MODEL_LIST:-gemini-flash-lite-latest}" \
  --accumulated_num "${ACCUMULATED_NUM:-2000}" \
  --language "${LANGUAGE:-Japanese}"
