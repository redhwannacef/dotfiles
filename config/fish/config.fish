# omarchy-fish's vendor conf.d enables vi keybindings by default, which makes
# Escape drop into vi "normal" mode. Restore standard emacs-style bindings.
fish_default_key_bindings

source $__fish_config_dir/config.local.fish
source $__fish_config_dir/aliases.fish

zoxide init fish | source
fzf --fish | source
fnm env --use-on-cd --shell fish | source

# omarchy-fish's vendor conf.d inits starship before this file loads, which
# defines fish_prompt/fish_right_prompt directly and shadows our autoloaded
# functions/fish_prompt.fish. Erase starship's and reload ours.
functions -e fish_prompt
functions -q fish_right_prompt; and functions -e fish_right_prompt
source $__fish_config_dir/functions/fish_prompt.fish
