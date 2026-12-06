-- LazyVim extras 的 import 已移到 lua/config/lazy.lua，
-- 以保证 lazyvim.plugins -> extras -> plugins 的导入顺序。
-- 这里只保留对已启用插件的覆盖配置。
return {
  -- codelldb 的 GitHub release 资源在当前网络下无法下载，且嵌入式 RISC-V
  -- 调试本来就应该用工具链里的 gdb。关掉自动安装，避免每次启动卡在下载。
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(function(p)
        return p ~= "codelldb"
      end, opts.ensure_installed or {})
    end,
  },
  {
    "jay-babu/mason-nvim-dap.nvim",
    opts = function(_, opts)
      opts.automatic_installation = false
      opts.ensure_installed = {}
    end,
  },
}
