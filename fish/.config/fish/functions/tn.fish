function tn --wraps='tmux' --description="start tmux with no configuration file"
    tmux -L test -f /dev/null $argv
end
