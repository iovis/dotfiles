function paro --description="remove orphaned packages"
    par (pacman -Qtdq)
end
