vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

require("nvim-treesitter").install({
  "astro",
  "bash",
  "cpp",
  "css",
  "cmake",
  "haskell",
  "javascript",
  "json",
  "just",
  "lua",
  "markdown",
  "markdown_inline",
  "yaml",
  "typescript",
  "tsx",
  "nix",
  "zig",
  "rust",
})

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(e)
    local name, kind = e.data.spec.name, e.data.kind
    if name == "nvim-treesitter" and kind == "update" then
      vim.cmd("TSUpdate")
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
