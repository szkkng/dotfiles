vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" })

require("nvim-treesitter-textobjects").setup({
  select = {
    lookahead = true,
  },
  move = {
    set_jumps = true,
  },
})

local move = require("nvim-treesitter-textobjects.move")
local select = require("nvim-treesitter-textobjects.select")
local swap = require("nvim-treesitter-textobjects.swap")

-- select
vim.keymap.set({ "x", "o" }, "ac", function()
  select.select_textobject("@class.outer", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "ic", function()
  select.select_textobject("@class.inner", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "af", function()
  select.select_textobject("@function.outer", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "if", function()
  select.select_textobject("@function.inner", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "ai", function()
  select.select_textobject("@conditional.outer", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "ii", function()
  select.select_textobject("@conditional.inner", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "al", function()
  select.select_textobject("@loop.outer", "textobjects")
end)

vim.keymap.set({ "x", "o" }, "il", function()
  select.select_textobject("@loop.inner", "textobjects")
end)

-- swap
vim.keymap.set("n", "<leader>sn", function()
  swap.swap_next("@parameter.inner")
end)

vim.keymap.set("n", "<leader>sp", function()
  swap.swap_previous("@parameter.outer")
end)

-- move: next start
vim.keymap.set({ "n", "x", "o" }, "]]", function()
  move.goto_next_start("@class.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "]f", function()
  move.goto_next_start("@function.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "]i", function()
  move.goto_next_start("@conditional.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "]l", function()
  move.goto_next_start("@loop.outer", "textobjects")
end)

-- move: next end
vim.keymap.set({ "n", "x", "o" }, "]F", function()
  move.goto_next_end("@function.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "]I", function()
  move.goto_next_end("@conditional.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "]L", function()
  move.goto_next_end("@loop.outer", "textobjects")
end)

-- move: previous start
vim.keymap.set({ "n", "x", "o" }, "[[", function()
  move.goto_previous_start("@class.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[f", function()
  move.goto_previous_start("@function.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[i", function()
  move.goto_previous_start("@conditional.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[l", function()
  move.goto_previous_start("@loop.outer", "textobjects")
end)

-- move: previous end
vim.keymap.set({ "n", "x", "o" }, "[F", function()
  move.goto_previous_end("@function.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[I", function()
  move.goto_previous_end("@conditional.outer", "textobjects")
end)

vim.keymap.set({ "n", "x", "o" }, "[L", function()
  move.goto_previous_end("@loop.outer", "textobjects")
end)
