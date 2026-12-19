function gemo
    set -l gems (string escape --style=regex < $DOTFILES/default/gems | string join "|")
    gem outdated | rg --color=always "^($gems) "
end
