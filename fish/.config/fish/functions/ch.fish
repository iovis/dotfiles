function ch
    if command -q brew
        header $(green brew) outdated
        brew outdated
    end

    if command -q checkupdates
        header $(green pacman) outdated
        checkupdates || test $status -eq 2
    end
end
