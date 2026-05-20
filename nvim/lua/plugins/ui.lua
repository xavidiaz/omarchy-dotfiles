return {
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      -- This disables the automatic popup while typing
      opts.lsp.signature = {
        enabled = false,
      }
    end,
  },
}
