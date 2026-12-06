return {
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    event = "VeryLazy",
    init = function()
      vim.o.foldcolumn = "0"
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true
    end,
    keys = {
      { "zR", function() require("ufo").openAllFolds() end, desc = "打开全部折叠" },
      { "zM", function() require("ufo").closeAllFolds() end, desc = "关闭全部折叠" },
    },
    opts = {
      provider_selector = function(_, filetype)
        if filetype == "markdown" then
          return { "treesitter", "indent" }
        end
        return { "lsp", "indent" }
      end,
    },
  },
}
