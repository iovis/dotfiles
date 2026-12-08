function paco
    header $(green pacman) orphaned
    pacman -Qtdq || echo 'No orphaned packages'
end
