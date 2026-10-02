vim.lsp.enable({
  "astro",
  "lua_ls",
  "clangd",
  "cssls",
  "html",
  "just",
  "ts_ls",
  "eslint",
  "bashls",
  "jsonls",
  "yamlls",
  "neocmake",
  "nixd",
  "hls",
  "zls",
  "rust_analyzer",
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(event)
    local keymap = function(mode, keys, func)
      vim.keymap.set(mode, keys, func, { buffer = event.buf, silent = true })
    end

    keymap("n", "gd", function()
      require("fzf-lua").lsp_definitions()
    end)
    keymap("n", "gD", vim.lsp.buf.declaration)
    keymap("n", "gt", function()
      require("fzf-lua").lsp_typedefs()
    end)
    keymap("n", "gr", function()
      require("fzf-lua").lsp_references()
    end)
    keymap("n", "gI", function()
      require("fzf-lua").lsp_implementations()
    end)
    keymap("n", "gS", function()
      require("fzf-lua").lsp_document_symbols()
    end)
    keymap("n", "<leader>la", function()
      require("fzf-lua").lsp_code_actions()
    end)
    keymap("n", "<leader>lo", vim.diagnostic.open_float)

    local diagnostic_goto = function(next, severity)
      vim.diagnostic.jump({ count = next and 1 or -1, severity = severity or nil, float = true })
    end
    keymap("n", "]d", function()
      diagnostic_goto(true)
    end)
    keymap("n", "[d", function()
      diagnostic_goto(false)
    end)
    keymap("n", "]w", function()
      diagnostic_goto(true, "WARN")
    end)
    keymap("n", "[w", function()
      diagnostic_goto(false, "WARN")
    end)
    keymap("n", "]e", function()
      diagnostic_goto(true, "ERROR")
    end)
    keymap("n", "[e", function()
      diagnostic_goto(false, "ERROR")
    end)

    local client = vim.lsp.get_client_by_id(event.data.client_id)

    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
      keymap("n", "<leader>lh", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
      end)
    end

    if client and client.name == "clangd" then
      keymap("n", "gs", "<cmd>LspClangdSwitchSourceHeader<CR>")
    end

    if client and client.name == "copilot" then
      vim.lsp.inline_completion.enable(true, { bufnr = event.buf })
      vim.keymap.set("i", "<tab>", function()
        if not vim.lsp.inline_completion.get() then
          return "<tab>"
        end
      end, { expr = true })
    end
  end,
})

vim.lsp.config("lua_ls", {
  on_init = function(client)
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if
        path ~= vim.fn.stdpath("config")
        and (vim.uv.fs_stat(path .. "/.luarc.json") or vim.uv.fs_stat(path .. "/.luarc.jsonc"))
      then
        return
      end
    end

    client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
      runtime = {
        -- Tell the language server which version of Lua you're using (most
        -- likely LuaJIT in the case of Neovim)
        version = "LuaJIT",
        -- Tell the language server how to find Lua modules same way as Neovim
        -- (see `:h lua-module-load`)
        path = {
          "lua/?.lua",
          "lua/?/init.lua",
        },
      },
      -- Make the server aware of Neovim runtime files
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          -- For LSP Settings Type Annotations: https://github.com/neovim/nvim-lspconfig#lsp-settings-type-annotations
          vim.api.nvim_get_runtime_file("lua/lspconfig", false)[1],
        },
        -- Or pull in all of 'runtimepath'.
        -- NOTE: this is a lot slower and will cause issues when working on
        -- your own configuration.
        -- See https://github.com/neovim/nvim-lspconfig/issues/3189
        -- library = vim.api.nvim_get_runtime_file('', true),
      },
    })
  end,
  settings = {
    Lua = {},
  },
})
