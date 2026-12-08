function ch
    if command -q brew
        log_step $(green brew) outdated
        brew outdated
    end

    if command -q checkupdates
        log_step $(green pacman) outdated
        checkupdates || true
    end
end
