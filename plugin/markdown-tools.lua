if vim.g.loaded_markdown_tools then
    return
end

if vim.fn.has "nvim-0.13" == 0 then
    error "markdown-tools.nvim requires Neovim 0.13 or newer"
end

vim.g.loaded_markdown_tools = true
