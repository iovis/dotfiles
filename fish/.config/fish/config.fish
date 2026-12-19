# Profiling: fish --profile-startup /tmp/fish.profile -ic exit

## Environment
set -gx XDG_CACHE_HOME "$HOME/.cache"
set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_STATE_HOME "$HOME/.local/state"

set -gx DOTFILES "$HOME/.dotfiles"
set -gx FDOTDIR "$XDG_CONFIG_HOME/fish"
set -gx GOPATH "$XDG_DATA_HOME/go"
set -gx NOTES_HOME "$HOME/vaults/io"
set -gx PROJECT_HOME "$HOME/code"

set -gx EDITOR nvim
set -gx MANPAGER 'nvim +Man!'

set -gx FZF_ALT_C_OPTS "--preview='fzf-preview {}'"
set -gx FZF_CTRL_T_OPTS "--preview='fzf-preview {}'"
set -gx FZF_DEFAULT_COMMAND "fd -H -E '.git' -E '.keep' --type file --follow --color=always"
set -gx FZF_DEFAULT_OPTS_FILE "$HOME/.config/fzf/fzfrc"

## PATH
if test -e /opt/homebrew/bin/brew
    # /opt/homebrew/bin/brew shellenv | source
    set --global --export HOMEBREW_PREFIX /opt/homebrew
    set --global --export HOMEBREW_CELLAR /opt/homebrew/Cellar
    set --global --export HOMEBREW_REPOSITORY /opt/homebrew

    fish_add_path --global --move --path /opt/homebrew/bin /opt/homebrew/sbin

    if test -n "$MANPATH[1]"
        set --global --export MANPATH '' $MANPATH
    end

    if not contains /opt/homebrew/share/info $INFOPATH
        set --global --export INFOPATH /opt/homebrew/share/info $INFOPATH
    end
end

fish_add_path --global $XDG_DATA_HOME/nvim/mason/bin
fish_add_path --global $HOME/.dotfiles/bin
fish_add_path --global $HOME/.local/bin

mise activate fish | source

for local_override in $FDOTDIR/local/*.fish
    source $local_override
end

## Interactive
if not status is-interactive
    return
end

fish_config theme choose "Catppuccin Mocha"

if test -x /usr/bin/sw_vers
    ulimit --soft -n 4096
end

source $FDOTDIR/abbrs.fish

if command -q fzf
    fzf --fish | source
end

if command -q starship
    # starship init fish | source
    starship init fish --print-full-init | source
end

if command -q zoxide
    zoxide init fish | source
end
