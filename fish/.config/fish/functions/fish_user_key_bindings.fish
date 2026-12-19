function fish_user_key_bindings
    # NOTE: Use `bind` to check your bindings in the terminal
    bind alt-l accept-autosuggestion
    bind alt-w nextd-or-forward-word

    # quick command pipes
    bind alt-f 'fish_commandline_append "| fzf "' end-of-line
    bind alt-g __fish_custom_grep end-of-line
    bind alt-j 'fish_commandline_append "| jq "' end-of-line
    bind alt-n 'fish_commandline_append "| nvim "' end-of-line
    bind alt-p __fish_custom_clipboard end-of-line
    bind alt-r 'fish_commandline_prepend RUST_LOG=debug'

    # commands
    bind alt-o 'nvim +"Oil --preview"'
end
