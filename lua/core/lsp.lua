vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
})

vim.lsp.config('gopls', {
    settings = {
        gopls = {
            buildFlags = { "-tags=integration" },
            staticcheck = true,
            usePlaceholders = true,
            symbolMatcher = "fuzzy",
            analyses = {
                shadow = true,
                slicesdelete = true,
            }
        },
    },
})

vim.lsp.config('arduino_language_server', {
    cmd = {
        'arduino-language-server', '-cli-config', '/Users/romarik/.config/arduino-cli/arduino-cli.yaml',
    },
})


vim.lsp.enable({
    'gopls',
    'lua_ls',
    'taplo',
    'jsonls',
    'bashls',
    'pyright',
    "ruff",
    "eslint",
    "yamlls",
    "ts_ls",
    "arduino_language_server" })

vim.lsp.codelens.enable(true)

-- MasonInstall gopls lua-language-server taplo json-lsp bash-language-server pyright ruff eslint-lsp yaml-language-server typescript-language-server arduino-language-server delve
