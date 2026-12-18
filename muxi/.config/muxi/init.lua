-- muxi.print(muxi)

---@type muxi.Config
return {
  use_current_pane_path = true,
  fzf = { input = false },
  editor = {
    args = { "-c", "ZenModeBorder", "-c", "nmap q <cmd>silent wqa<cr>" },
  },
  plugins = {
    {
      url = "tmux-plugins/tmux-resurrect",
      opts = {
        ["resurrect-capture-pane-contents"] = "on",
        ["resurrect-delete-backup-after"] = "0",
        ["resurrect-pane-contents-area"] = "visible",
        ["resurrect-processes"] = "lazygit",
        ["resurrect-save"] = "S",
        ["resurrect-strategy-nvim"] = "session",
      },
    },
  },
}
