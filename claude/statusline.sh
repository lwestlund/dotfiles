#!/bin/env bash

# Claude Code status line: model + context usage in thousands of tokens.
# The usage count turns red above 150k tokens.
jq -r '
  (.context_window.total_input_tokens // 0) as $used
  | (.context_window.context_window_size // 0) as $size
  | "\($used / 1000 | floor)k" as $count
  | (if $used > 150000 then "\u001b[31m\($count)\u001b[0m" else $count end) as $count
  | "\(.model.display_name) · \($count) / \($size / 1000 | floor)k"
'
