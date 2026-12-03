#-----------------------------------------------------------------
# docker
#-----------------------------------------------------------------
alias dks='docker stop $(docker ps -aq)'

dksh() {
  docker exec -it $1 ${2:-bash}
}

# no reason to use docker-compose anymore, https://docs.docker.com/compose/migrate/
alias docker-compose='docker compose'

#-----------------------------------------------------------------
# pick-git; https://github.com/kylebebak/pick-git
#-----------------------------------------------------------------
# Use /bin/bash, not /bin/zsh, because zsh doesn't support --rcfile
alias gbp="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function branch"
alias gtp="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function tag"
alias ghp="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function commit"
alias grp="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function commit_reflog"
alias gfp="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function file"

alias gbpf="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function branch_file"
alias ghpf="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function commit_file"
alias grpf="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function commit_reflog_file"
alias gpf="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function file_commit"

alias gbc="pick-git --shell /bin/bash --rcfile ~/.git.zsh --function branch_compare"

#-----------------------------------------------------------------
# ripgrep
#-----------------------------------------------------------------
alias rga='rg --smart-case --hidden --no-ignore'
alias rgh='rg --smart-case --hidden'
alias rg='rg --smart-case'

#-----------------------------------------------------------------
# herdr
#-----------------------------------------------------------------
alias hl='herdr session list'
alias ha='herdr session attach'
alias hs='herdr session stop'

#-----------------------------------------------------------------
# tmux
#-----------------------------------------------------------------
alias tl='tmux ls'
alias tn='tmux new -s'
alias ta='tmux attach-session -t'
alias tk='tmux kill-session -t'

#-----------------------------------------------------------------
# other
#-----------------------------------------------------------------
alias ports='lsof -nP | rg listen'
alias process='ps -ef | fzf'

alias ll='ls -alF'

# After creating venv in home directory with `uv venv`, we can activate it and use this as "system python"
alias ap='source ~/.venv/bin/activate'

alias ip='ipython --no-confirm-exit'
alias oxf="oxfmt -c ~/.oxfmtrc.json"

#-----------------------------------------------------------------
# youtube-music-dl
#-----------------------------------------------------------------
export YMD_OUTPUT_DIR="$HOME/Google Drive/My Drive/Music"
