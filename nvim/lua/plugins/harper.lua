return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        harper_ls = {
          settings = {
            ["harper-ls"] = {
              linters = {
                ToDoHyphen = false,
              },
            },
          },
        },
      },
    },
  },
}
