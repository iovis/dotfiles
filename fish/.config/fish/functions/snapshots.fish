function snapshots
    header $(green snapper) list
    sudo snapper list

    header $(green btrfs) filesystem du -s "/.snapshots/*/snapshot"
    sudo bash -lc 'btrfs filesystem du -s /.snapshots/*/snapshot'
end
