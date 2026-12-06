-- 回车只换行，不用来接受补全；接受补全改用 <C-y>。
-- LazyVim 默认用 blink.cmp 的 "enter" 预设（<CR> = accept），这里改成 "default"。
return {
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "default",
      },
    },
  },
}
