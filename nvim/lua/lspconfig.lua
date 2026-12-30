
vim.lsp.config['rust_analyzer'] = {
    cmd = { 'rust-analyzer' },
    filetypes = { 'rust' }, 
    root_markers = { '.git', 'Cargo.toml' },
    settings = {
        ["rust-analyzer"] = {
            imports = {
                granularity = {
                    group = "module",
                },
                prefix = "self",
            },
            cargo = {
                buildScripts = {
                    enable = true,
                },
            },
            procMacro = {
                enable = true
            },
        }
    }
}

vim.lsp.config['clangd'] = {
    cmd = { 'clangd' }, 
    filetypes = { 'c', 'cpp' },
    root_markers = { '.git', 'Makefile' },
    settings = {}
}

vim.lsp.config['solidity'] = {
    cmd = { 'nomicfoundation-solidity-language-server', '--stdio' }, 
    filetypes = { 'solidity' },
    root_markers = { '.git', 'foundry.toml' },
    settings = {}
}

vim.lsp.config['go'] = {
    cmd = { 'gopls' },
    filetypes = { 'go' },
    root_markers = { '.git', 'go.mod' },
    settings = {}
}

vim.lsp.config['deno'] = {
    cmd = { 'deno', 'lsp' },
    filetypes = { 'typescript', 'javascript' },
    root_dir = function(bufnr, on_dir)
        local bufname = vim.api.nvim_buf_get_name(bufnr)
        if bufname == '' then return end

        local root = vim.fs.root(vim.fs.dirname(bufname), { 'deno.json', 'deno.jsonc' })
        if root then
            on_dir(root)
        end
    end,
    settings = {}
}

vim.lsp.config['ts_ls'] = {
    cmd = { 'typescript-language-server', '--stdio' },
    filetypes = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact' },
    root_dir = function(bufnr, on_dir)
        local bufname = vim.api.nvim_buf_get_name(bufnr)
        if bufname == '' then return end

        local dir = vim.fs.dirname(bufname)

        if vim.fs.root(dir, { 'deno.json', 'deno.jsonc' }) then
            return
        end

        local root = vim.fs.root(dir, { 'package.json', 'tsconfig.json', 'jsconfig.json' })
        if root then
            on_dir(root)
        end
    end,
    settings = {}
}

vim.lsp.config['zig'] = {
    cmd = { 'zls' },
    filetypes = { 'zig' },
    root_markers = { '.git', 'build.zig' },
    settings = {}
}

-- enabling all the lsps
vim.lsp.enable('rust_analyzer')
vim.lsp.enable('clangd')
vim.lsp.enable('solidity')
vim.lsp.enable('go')
vim.lsp.enable('ts_ls')
vim.lsp.enable('deno')
vim.lsp.enable('zig')
