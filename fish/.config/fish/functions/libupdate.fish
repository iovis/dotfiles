function libupdate
    upgrade_libraries

    header $(green rust) updates
    rust_update

    header Refreshing $(green fish) completions
    fish -c "fish_update_completions >/dev/null 2>&1" &
    generate_completions

    header $(green mise) self-update
    mise self-update --yes --quiet

    header $(green mise) outdated
    mise outdated

    header $(green muxi) plugins update
    muxi plugins update

    # log_step $(green npm) outdated
    # npm -g outdated

    # log_step $(green gem) outdated
    # gemo

    header Done!
end
