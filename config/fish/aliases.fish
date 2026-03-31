alias e="exit"
alias cdw='cd ~/workspace'

alias g='git'
alias gl='g l'
alias gs='g s'
alias gp='g p'
alias gb='g b'
alias gd='g d'
alias glo="g lo"
alias gc='g c'
alias gco='g checkout'
alias gw='g worktree'
alias ga='g add'
alias gm='g merge'
alias gf='g fetch --all -p'
alias gca='g commit --amend'

alias n='npm'
alias nr='n run'
alias nrd='n run dev'
alias nrt='n run test'
alias ns='n run start'
alias nsp='n run start:with-proxy'

alias gg='lazygit'
alias lzg='lazygit'
alias lzd='lazydocker'
alias lzs='lazysql'

alias m='make'
alias mc='m clean'
alias mr='m run'

alias ls="eza --icons --group-directories-first"
alias l="ls -l"
alias ll="ls -la"
alias tree='ls --tree --level 2'
alias t='tree'

alias ff="fzf --preview 'bat --style=numbers --color=always {}'"
alias o="open ."
alias oc="opencode"

function gr -d "Rebase ontop of deault branch or supplied branch"
    if test (count $argv) -eq 0
        set default_branch (git remote show origin | awk '/HEAD branch/ {print $NF}')
        g rebase origin/$default_branch
    else
        g rebase $argv
    end
end

function kill_port -d "Kill process given a port"
    kill -9 $(lsof -t -i:$argv -sTCP:LISTEN)
end

function v -d "Run Neovim in current directory or choose a git worktree"
    if test (count $argv) -ge 1
        cd $argv[1]; or return 1
    end

    command git rev-parse --show-toplevel >/dev/null 2>/dev/null
    if test $status -ne 0
        nvim .
        return
    end

    set worktrees (command git worktree list)

    if not set -q worktrees[2]
        nvim .
        return
    end

    set selected_worktree (printf '%s\n' $worktrees | fzf --height=40% --layout=reverse --border --info=inline --cycle --prompt='worktree> ')

    if test -z "$selected_worktree"
        return
    end

    set selected_path (string split -m 1 ' ' -- $selected_worktree)[1]

    cd "$selected_path"; or return 1
    nvim .
end
