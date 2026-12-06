return {
  "brenton-leighton/multiple-cursors.nvim",
  version = "*",
  opts = {},
  keys = {
    -- 在普通模式和可视模式下，使用 <Leader>j/k 来上下添加光标
    { "<Tab>j", "<Cmd>MultipleCursorsAddDown<CR>", mode = { "n", "x" }, desc = "向下添加光标" },
    { "<Tab>k", "<Cmd>MultipleCursorsAddUp<CR>", mode = { "n", "x" }, desc = "向上添加光标" },

    -- 使用 <Leader>a 为当前单词或选中的文本添加所有匹配的光标
    { "<Tab>a", "<Cmd>MultipleCursorsAddMatches<CR>", mode = { "n", "x" }, desc = "为所有匹配项添加光标" },

    -- 更多命令可以参考插件的官方文档
    -- { "<Leader>d", "<Cmd>MultipleCursorsAddJumpNextMatch<CR>", mode = {"n", "x"}, desc = "添加光标并跳转到下一个匹配项" },
    { "<Tab>n", "<Cmd>MultipleCursorsAddJumpNextMatch<CR>", mode = { "n", "x" }, desc = "添加下个匹配光标" },
    {
      "<Tab>p",
      "<Cmd>MultipleCursorsAddJumpPreviousMatch<CR>",
      mode = { "n", "x" },
      desc = "添加上个匹配光标",
    },
  },
}
