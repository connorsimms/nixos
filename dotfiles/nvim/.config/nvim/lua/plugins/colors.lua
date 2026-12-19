pcall(vim.cmd.colorscheme, 'melange')

local ok, lualine = pcall(require, "lualine")
if ok then
    lualine.setup({
        options = { theme = 'melange' }
    })
end
