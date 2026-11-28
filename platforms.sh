#!/usr/bin/env bash

OUTPUT=$(nvim --headless -u NONE -c "lua package.path = package.path .. ';./lua/?/init.lua;./lua/?.lua'; require('nordic.platforms').setup() ; vim.api.nvim_command('quit')" 2>&1)

echo "$OUTPUT"

if grep -q "ERROR" <<<"$OUTPUT"; then
  echo "---"
  echo "There were errors while generating the platform files"
  exit 1
fi
