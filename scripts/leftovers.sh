#!/bin/bash
# leftovers.sh: what is left lying around on this machine: uncommitted edits, worktrees, local branches
# not in origin/main, unpushed commits, tmux sessions. Read-only; it lists, it never removes.
#
#   bash scripts/leftovers.sh                 # this machine
#   ssh laptop 'bash -s' < scripts/leftovers.sh   # the other one (or ssh macmini)
#
# what to do with each line is CLAUDE.md's "Leave no leftovers" rule
ROOT=${CALCOFI_GITHUB_DIR:-$HOME/Github/CalCOFI}
echo "== $(hostname -s) $(date '+%F %H:%M')"
cd "$ROOT" || exit 1
for r in */; do
  r=${r%/}; [ -e "$r/.git" ] || continue
  # a linked worktree is listed under its main repo, below
  [ -f "$r/.git" ] && continue
  git -C "$r" fetch -q origin 2>/dev/null
  cur=$(git -C "$r" branch --show-current)
  mod=$(git -C "$r" status --porcelain --untracked-files=no | grep -vE "^ ?[MD] +(_output/|_targets/)" | wc -l | tr -d ' ')
  unmerged=$(git -C "$r" branch --no-merged origin/main --format='%(refname:short)' 2>/dev/null | wc -l | tr -d ' ')
  wts=$(git -C "$r" worktree list | tail -n +2)
  [ "$mod" = 0 ] && [ "$cur" = main ] && [ "$unmerged" = 0 ] && [ -z "$wts" ] && continue
  # a branch whose PR merged, with nothing committed after the PR's head, belongs back on main
  pr=""
  if [ -n "$cur" ] && [ "$cur" != main ] && command -v gh >/dev/null; then
    slug=$(git -C "$r" remote get-url origin 2>/dev/null | sed -E 's#.*github.com[:/]##; s#\.git$##')
    read -r prn prs proid <<<"$(gh pr list -R "$slug" --head "$cur" --state all --json number,state,headRefOid \
      --jq '.[0] | "\(.number) \(.state) \(.headRefOid)"' 2>/dev/null)"
    [ "$prs" = MERGED ] && pr="; PR #$prn MERGED, $(git -C "$r" rev-list --count "$proid"..HEAD 2>/dev/null || echo '?') commits since: back to main"
  fi
  echo "-- $r (on ${cur:-detached}; $mod uncommitted tracked edits; $unmerged local branches not in origin/main$pr)"
  echo "$wts" | while read -r p h b; do
    [ -n "$p" ] || continue
    br=${b#[}; br=${br%]}
    m=$(git -C "$p" status --porcelain --untracked-files=no | grep -vE "^ ?[MD] +(_output/|_targets/)" | wc -l | tr -d ' ')
    if [ "$br" = "detached" ] || [ -z "$br" ]; then ahead="detached"
    else ahead="$(git -C "$r" rev-list --count origin/main.."$br" 2>/dev/null) commits not in main, $(git -C "$r" ls-remote --heads origin "$br" | grep -c . ) remote"; fi
    echo "   worktree $(basename "$p") [$br] $ahead; $m uncommitted; last $(git -C "$p" log -1 --format=%cs)"
  done
done
if command -v tmux >/dev/null && tmux ls >/dev/null 2>&1; then
  echo "-- tmux"
  tmux list-panes -a -F '   #{session_name}:#{window_index} #{window_name} | #{pane_current_command} | #{pane_current_path} | since #{t:session_created}'
fi
