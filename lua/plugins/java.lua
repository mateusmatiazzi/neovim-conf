-- Use Homebrew jdtls because Mason's upstream Eclipse snapshot URL returns 404
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jdtls = {
          mason = false,
        },
      },
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      local cmd = { vim.fn.exepath("jdtls") }
      local lombok_jar = vim.fn.expand("$MASON/share/jdtls/lombok.jar")
      if vim.uv.fs_stat(lombok_jar) then
        table.insert(cmd, string.format("--jvm-arg=-javaagent:%s", lombok_jar))
      end
      opts.cmd = cmd
    end,
  },
}
