#!/bin/sh
# Claude Code status line script
input=$(cat)

cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // ""')
model=$(echo "$input" | jq -r '.model.display_name // ""')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# Build directory display: show only the last two path components
if [ -n "$cwd" ]; then
  dir=$(printf '%s' "$cwd" | sed 's|.*[\\/]\([^\\/]*[\\/][^\\/]*\)$|\1|')
  if [ "$dir" = "$cwd" ]; then
    dir="$cwd"
  fi
else
  dir=""
fi

# Build context usage indicator
if [ -n "$used" ]; then
  ctx_int=$(printf "%.0f" "$used")
  ctx_str=" | ctx:${ctx_int}%"
else
  ctx_str=""
fi

# Build vim mode indicator
vim_mode=$(echo "$input" | jq -r '.vim.mode // empty')
if [ -n "$vim_mode" ]; then
  vim_str=" | ${vim_mode}"
else
  vim_str=""
fi

printf "\033[2m%s | %s%s%s\033[0m" "$dir" "$model" "$ctx_str" "$vim_str"
