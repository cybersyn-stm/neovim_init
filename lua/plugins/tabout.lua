return {
  "abecodes/tabout.nvim",
  lazy = false, -- 启动时直接加载，不再等待 InsertCharPre 事件
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    require("tabout").setup({
      tabkey = "<Tab>", -- 触发 tabout 的按键，设为空字符串可禁用
      backwards_tabkey = "<S-Tab>", -- 反向 tabout 的按键，设为空字符串可禁用
      act_as_tab = true, -- 当无法 tabout 时，模拟正常的 Tab 键行为
      act_as_shift_tab = false, -- 当无法反向 tabout 时，是否模拟 Shift-Tab 行为
      enable_backwards = true, -- 启用反向 tabout
      completion = true, -- 如果 Tab 用于补全菜单（pum）的选择，保持为 true 可避免冲突
      ignore_beginning = true, -- 当光标在元素开头时，也尝试 tabout 而不是移动内容
      tabouts = {
        { open = "'", close = "'" },
        { open = '"', close = '"' },
        { open = "`", close = "`" },
        { open = "(", close = ")" },
        { open = "[", close = "]" },
        { open = "{", close = "}" },
      },
    })
  end,
}
