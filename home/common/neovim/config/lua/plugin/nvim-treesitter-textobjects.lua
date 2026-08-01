return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  depedencies = {
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    textobjects = {
      select = {
        lookahead = true,
      },
      move = {
        set_jumps = true,
      },
    },
  },
  keys = {
    -- select
    {
      "ac",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
      end,
    },
    {
      "ic",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
      end,
    },
    {
      "af",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
      end,
    },
    {
      "if",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
      end,
    },
    {
      "ac",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
      end,
    },
    {
      "ic",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
      end,
    },
    {
      "ai",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@conditional.outer", "textobjects")
      end,
    },
    {
      "ii",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@conditional.inner", "textobjects")
      end,
    },
    {
      "al",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@loop.outer", "textobjects")
      end,
    },
    {
      "il",
      mode = { "x", "o" },
      function()
        require("nvim-treesitter-textobjects.select").select_textobject("@loop.inner", "textobjects")
      end,
    },
    -- swap
    {
      "<leader>sn",
      mode = { "n" },
      function()
        require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
      end,
    },
    {
      "<leader>sp",
      mode = { "n" },
      function()
        require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.outer")
      end,
    },
    -- move
    {
      "]]",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
      end,
    },
    {
      "]f",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
      end,
    },
    {
      "]i",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@conditional.outer", "textobjects")
      end,
    },
    {
      "]l",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_start("@loop.outer", "textobjects")
      end,
    },
    {
      "]F",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_end("@function.outer", "textobjects")
      end,
    },
    {
      "]I",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_end("@conditional.outer", "textobjects")
      end,
    },
    {
      "]L",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_next_end("@loop.outer", "textobjects")
      end,
    },
    {
      "[[",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects")
      end,
    },
    {
      "[f",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
      end,
    },
    {
      "[i",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@conditional.outer", "textobjects")
      end,
    },
    {
      "[l",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_start("@loop.outer", "textobjects")
      end,
    },
    {
      "[F",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("@function.outer", "textobjects")
      end,
    },
    {
      "[I",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("@conditional.outer", "textobjects")
      end,
    },
    {
      "[L",
      mode = { "n", "x", "o" },
      function()
        require("nvim-treesitter-textobjects.move").goto_previous_end("@loop.outer", "textobjects")
      end,
    },
  },
}
