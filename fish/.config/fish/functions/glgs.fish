function glgs --wraps="git log"
    if not set -q argv[1]
        set argv -5
    end

    glg --stat $argv
end
