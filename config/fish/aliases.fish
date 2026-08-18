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
alias c="claude"
alias wa='workapps'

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
    if test (count $argv) -gt 0
        nvim $argv
    else
        nvim .
    end
end

function wt -d "Jump to the same path in another git worktree"
    set target (pwd)
    set repo_root (command git -C "$target" rev-parse --show-toplevel 2>/dev/null)
    if test $status -ne 0
        printf 'not in a git repository\n' >&2
        return 1
    end

    set relative_path (string replace -r "^"(string escape --style=regex -- "$repo_root")"/?" '' -- "$target")
    set worktrees (command git -C "$repo_root" worktree list)

    if test -z "$worktrees"
        printf 'no worktrees found\n' >&2
        return 1
    end

    set entries
    for line in $worktrees
        set -a entries "$line"
    end

    if not set -q entries[1]
        printf 'no worktrees found\n' >&2
        return 1
    end

    set selected_entry (printf '%s\n' $entries | fzf --height=40% --layout=reverse --border --info=inline --cycle --prompt='worktree> ')
    if test -z "$selected_entry"
        return 1
    end

    set selected_path (string split -m 1 ' ' -- "$selected_entry")[1]
    set destination "$selected_path"

    if test -n "$relative_path"
        set destination "$selected_path/$relative_path"
    end

    if not test -d "$destination"
        printf 'path does not exist in selected worktree: %s\n' "$destination" >&2
        return 1
    end

    cd "$destination"; or return 1
end
