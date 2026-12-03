alias gp='git push'
alias gf='git fetch'
alias gl='git pull'
alias glr='git pull --rebase'
alias gs='git status'
alias gst='git stash'
alias gsp='git stash pop'
alias gb='git branch'
alias gco='git checkout'
alias gc='git commit'
alias gm='git merge'
alias gd='git diff'
alias ga='git add'
alias gr='git rebase'
alias gcp='git cherry-pick'
alias ghh="git log --pretty=format:'%h %ad | %s%d [%an]' --graph --date=short"

alias gd_merge='git diff --merge-base'

# Create a branch-specific ref we can go back to, under `refs/branches/<branch_name>`
gb_book () {
  git update-ref "refs/branches/$(git symbolic-ref --short HEAD)" HEAD
}

# "Go back" to branch pointer we were at before running `gb_set_ref`, using ref (bookmark) we created
gb_unbook () {
  git reset --soft "refs/branches/$(git symbolic-ref --short HEAD)"
}

# For PR review in e.g. Sublime Text; keep working tree the same, but update branch pointer to merge-base of feature branch and "main" branch
gco_merge () {
  local base_branch="${1:-main}"
  local branch="${2:-HEAD}"
  gb_book
  git reset --soft $(git merge-base "$base_branch" "$branch")
}

gco_book () {
  gb_book
  git reset --soft $1
}

alias hunk='EDITOR=subl hunk'
alias hd='hunk diff'
hd_merge() {
  local base_branch="${1:-main}"
  local branch="${2:-HEAD}"
  hunk diff $(git merge-base "$base_branch" "$branch")
}
