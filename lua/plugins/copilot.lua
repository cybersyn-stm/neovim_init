-- GitHub release 下载在当前网络下经常超时，copilot.lua 会因此每次启动都重试
-- 下载 1.574.2，退出时留下半截 zip / staging 目录，表现为启动和退出变卡。
-- 这里直接复用已完整安装的 1.573.0 原生服务端，彻底跳过下载。
local server = vim.fs.joinpath(
  vim.fn.stdpath("data"),
  "copilot.lua",
  "lsp",
  "1.573.0",
  "linux-x64",
  "72de86365fd9bc7a622746053d1f8ea9c15ae879b6f211ce819b5e7cd05f7e9e",
  "copilot-language-server"
)

return {
  "zbirenbaum/copilot.lua",
  opts = {
    server = {
      type = "binary",
      custom_server_filepath = server,
    },
  },
}
