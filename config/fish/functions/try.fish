# Override of omarchy-fish's vendored try.fish (/usr/share/fish/vendor_functions.d/try.fish)
# to point tries_path at ~/workspace/playground instead of ~/Work/tries.
function try
    set -l script_path "/usr/bin/try"

    if not test -x "$script_path"
        echo "Error: 'try' command not found."
        echo "Please install it with: sudo pacman -S tobi-try"
        return 1
    end

    set -l tries_path ~/workspace/playground

    set -l cmd
    switch "$argv[1]"
        case worktree
            # Always use the current dir as the repo, so `try worktree <name>` works.
            set -l rest $argv[2..]
            if test "$rest[1]" = dir
                set -e rest[1]
            end
            set cmd (/usr/bin/env ruby "$script_path" --path "$tries_path" worktree dir $rest 2>/dev/tty | string collect)
        case clone init
            set cmd (/usr/bin/env ruby "$script_path" --path "$tries_path" $argv 2>/dev/tty | string collect)
        case '*'
            set cmd (/usr/bin/env ruby "$script_path" exec --path "$tries_path" $argv 2>/dev/tty | string collect)
    end
    set -l rc $status

    if test $rc -eq 0
        if string match -q "*try something!*" -- $cmd
            printf "%s\n" $cmd
        else
            eval $cmd
        end
    else
        printf "%s\n" $cmd
    end
end
