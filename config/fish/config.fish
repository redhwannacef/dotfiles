# omarchy-fish's vendor conf.d enables vi keybindings by default, which makes
# Escape drop into vi "normal" mode. Restore standard emacs-style bindings.
fish_default_key_bindings

# -g keeps this out of the tracked fish_variables file
fish_add_path -g ~/.local/bin

source $__fish_config_dir/config.local.fish
source $__fish_config_dir/aliases.fish

command -q zoxide; and zoxide init fish | source
command -q fzf; and fzf --fish | source
# Omarchy already activates mise before this file loads
if command -q mise; and not functions -q mise
    mise activate fish | source
end
command -q fnm; and fnm env --use-on-cd --shell fish | source

# omarchy-fish's vendor conf.d inits starship before this file loads, which
# defines fish_prompt/fish_right_prompt directly and shadows our autoloaded
# functions/fish_prompt.fish. Erase starship's and reload ours.
functions -e fish_prompt
functions -q fish_right_prompt; and functions -e fish_right_prompt
source $__fish_config_dir/functions/fish_prompt.fish
