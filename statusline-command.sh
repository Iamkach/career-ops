#!/usr/bin/env bash
# Claude Code status line
# Shows: cwd | branch | mode | context bar | tokens

input=$(cat)

# --- Fields from JSON ---
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // "?"')
mode=$(echo "$input" | jq -r '.output_style.name // "default"')

used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
total_input=$(echo "$input" | jq -r '.context_window.total_input_tokens // 0')
total_output=$(echo "$input" | jq -r '.context_window.total_output_tokens // 0')
cache_read=$(echo "$input" | jq -r '.context_window.current_usage.cache_read_input_tokens // 0')
ctx_size=$(echo "$input" | jq -r '.context_window.context_window_size // 0')

# --- Git branch (skip optional locks) ---
branch=$(GIT_OPTIONAL_LOCKS=0 git -C "$cwd" rev-parse --abbrev-ref HEAD 2>/dev/null || echo "no-git")

# --- Context progress bar (10 blocks) ---
bar=""
if [ -n "$used_pct" ]; then
  filled=$(echo "$used_pct" | awk '{printf "%d", ($1 / 10 + 0.5)}')
  filled=${filled:-0}
  [ "$filled" -gt 10 ] && filled=10
  empty=$((10 - filled))
  for i in $(seq 1 "$filled"); do bar="${bar}█"; done
  for i in $(seq 1 "$empty");  do bar="${bar}░"; done
  used_int=$(printf "%.0f" "$used_pct")
else
  bar="░░░░░░░░░░"
  used_int="?"
fi

# --- Shorten cwd (basename) ---
short_cwd=$(echo "$cwd" | sed 's|.*[/\\]\([^/\\]*\)[/\\]*$|\1|')
[ -z "$short_cwd" ] && short_cwd="$cwd"

# --- Format token counts (K suffix) ---
fmt_k() {
  echo "$1" | awk '{if($1>=1000) printf "%.1fK", $1/1000; else printf "%d", $1}'
}

in_k=$(fmt_k "$total_input")
out_k=$(fmt_k "$total_output")
cr_k=$(fmt_k "$cache_read")
ctx_k=$(fmt_k "$ctx_size")

# --- ANSI colors ---
C_RESET='\033[0m'
C_CYAN='\033[36m'
C_YELLOW='\033[33m'
C_GREEN='\033[32m'
C_MAGENTA='\033[35m'
C_BLUE='\033[34m'
C_DIM='\033[2m'

printf "${C_CYAN}%s${C_RESET}" "$short_cwd"
printf " ${C_DIM}|${C_RESET} "
printf "${C_YELLOW}%s${C_RESET}" "$branch"
printf " ${C_DIM}|${C_RESET} "
printf "${C_MAGENTA}mode:%s${C_RESET}" "$mode"
printf " ${C_DIM}|${C_RESET} "
printf "${C_GREEN}[%s] %s%%%${C_RESET}" "$bar" "$used_int"
printf " ${C_DIM}|${C_RESET} "
printf "${C_BLUE}in:%s out:%s cache:%s / %s${C_RESET}" "$in_k" "$out_k" "$cr_k" "$ctx_k"
printf "\n"
