vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/ibhagwan/fzf-lua",
})

local fzf = require("fzf-lua")

fzf.setup({
  winopts = {
    backdrop = 100,
  },

  files = {
    prompt = " ",
    cwd_prompt = false,
    winopts = {
      height = 0.4,
      width = 0.4,
      row = 0.5,
      col = 0.5,
      title = "",
      title_flags = false,
      preview = { hidden = true },
    },
  },

  buffers = {
    prompt = " ",
    winopts = {
      height = 0.4,
      width = 0.4,
      row = 0.5,
      col = 0.5,
      title = "",
      title_flags = false,
      preview = { hidden = true },
    },
  },

  dap = {
    commands = {
      prompt = " ",
      winopts = {
        row = 0.5,
        col = 0.5,
        title = "",
        title_flags = false,
      },
    },
    configurations = {
      prompt = " ",
      winopts = {
        row = 0.5,
        col = 0.5,
        title = "",
        title_flags = false,
      },
    },
    variables = {
      prompt = " ",
      winopts = {
        row = 0.5,
        col = 0.5,
        title = "",
        title_flags = false,
      },
    },
    frames = {
      prompt = " ",
      winopts = {
        row = 0.5,
        col = 0.5,
        title = "",
        title_flags = false,
      },
    },
    breakpoints = {
      prompt = " ",
      winopts = {
        row = 0.5,
        col = 0.5,
        title = "",
        title_flags = false,
      },
    },
  },

  grep = {
    prompt = " ",
    winopts = {
      row = 0.5,
      col = 0.5,
      title = "",
      title_flags = false,
    },
  },

  grep_curbuf = {
    prompt = " ",
    winopts = {
      row = 0.5,
      col = 0.5,
      title = "",
      title_flags = false,
    },
  },

  helptags = {
    prompt = " ",
    winopts = {
      row = 0.5,
      col = 0.5,
      title = "",
      title_flags = false,
    },
  },

  lsp = {
    code_actions = {
      prompt = " ",
      winopts = {
        preview = {
          vertical = "down:50%",
          layout = "vertical",
          scrollbar = false,
        },
        row = 0.5,
        col = 0.5,
        title = "",
        title_flags = false,
      },
    },
  },
})

vim.keymap.set("n", "<leader>fr", fzf.resume)
vim.keymap.set("n", "<leader>ff", fzf.files)
vim.keymap.set("n", "<leader>b", fzf.buffers)
vim.keymap.set("n", "<leader>fg", fzf.live_grep)
vim.keymap.set("n", "<leader>fh", fzf.help_tags)
vim.keymap.set("n", "<leader>/", fzf.lgrep_curbuf)
