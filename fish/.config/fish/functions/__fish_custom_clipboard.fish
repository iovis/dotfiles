function __fish_custom_clipboard
    if command -q pbcopy
        fish_commandline_append "| pbcopy "
    else if command -q wl-copy
        fish_commandline_append "| wl-copy "
    end
end
