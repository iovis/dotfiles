return {
  "kevinhwang91/nvim-bqf",
  ft = "qf",
  config = function()
    require("bqf").setup({
      func_map = {
        pscrolldown = "<m-j>",
        pscrollorig = "<m-;>",
        pscrollup = "<m-k>",
        ptoggleauto = "<m-p>",
        ptoggleitem = "",
        split = "<c-s>",
        tab = "<c-t>",
      },
      preview = {
        winblend = 0,
      },
    })

    -- TODO: remove when fixed
    if vim.fn.has("nvim-0.13") == 1 then
      local preview_treesitter = require("bqf.preview.treesitter")

      -- Bqf already removes its preview listeners, but its register_cbs wrapper
      -- doesn't return the cleanup callback that Neovim 0.13 expects.
      local function with_cleanup(attach)
        return function(source, target, ...)
          local attached = attach(source, target, ...)
          local highlighter = attached and vim.treesitter.highlighter.active[target]
          if highlighter and highlighter._unregister_cbs == nil then
            highlighter._unregister_cbs = function() end
          end
          return attached
        end
      end

      preview_treesitter.attach = with_cleanup(preview_treesitter.attach)
      preview_treesitter.tryAttach = with_cleanup(preview_treesitter.tryAttach)
    end
  end,
}
