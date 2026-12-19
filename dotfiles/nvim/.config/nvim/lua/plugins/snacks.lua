local ok, snacks = pcall(require, "snacks")
if not ok then return end

snacks.setup({
    picker = {
        enabled = true,
        ui_select = false,
    },
    bigfile = { enabled = false },
    dashboard = { enabled = false },
    explorer = { enabled = false },
    image = { enabled = false },
    indent = { enabled = false },
    input = { enabled = false },
    notifier = { enabled = false },
    quickfile = { enabled = false },
    scope = { enabled = false },
    scroll = { enabled = false },
    statuscolumn = { enabled = false },
    words = { enabled = false },
})

local picker = snacks.picker

vim.keymap.set('n', '<leader>ff', function() picker.files() end, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', function() picker.grep() end, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fh', function() picker.help() end, { desc = 'Help tags' })
vim.keymap.set('n', '<leader>fr', function() picker.recent() end, { desc = 'Recent files' })
vim.keymap.set({ 'n', 'x' }, '<leader>fc', function() picker.grep_word() end, { desc = 'Grep word under cursor' })
vim.keymap.set('n', '<leader>fz', function() picker.resume() end, { desc = 'Resume last picker' })
vim.keymap.set('n', '<leader>fb', function()
    picker.buffers({ layout = { preset = 'dropdown', hidden = { 'preview' } } })
end, { desc = 'Buffers (dropdown)' })
