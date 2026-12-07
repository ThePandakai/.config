return {
  {
    "selimacerbas/mdkite.nvim",
    dependencies = {
      "selimacerbas/kitehost.nvim",
    },
    config = function()
      require("mdkite").setup({
        default_theme = "dark",
        open_browser = true,
        debounce_ms = 300,
      })
    end,
  },
}
