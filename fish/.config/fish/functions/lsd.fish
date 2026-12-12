function lsd --description 'Stage files and directories in LocalSend'
    if not set -q argv[1]
        echo 'Usage: lsd PATH...' >&2
        return 2
    end

    set -l paths
    for item in $argv
        if not test -f "$item"; and not test -d "$item"
            printf 'lsd: not a file or directory: %s\n' "$item" >&2
            return 1
        end

        if string match -q '/*' -- "$item"
            set -a paths "$item"
        else
            set -a paths "$PWD/$item"
        end
    end

    command localsend $paths
end
