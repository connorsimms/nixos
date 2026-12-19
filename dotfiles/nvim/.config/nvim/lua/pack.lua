-- Updating:
--   nvim --cmd 'set packlockfile=~/nixos/dotfiles/nvim/.config/nvim/nvim-pack-lock.json' +packupdate

if not vim.pack then
    vim.notify('pack.lua: nvim ' .. tostring(vim.version()) .. ' has no vim.pack',
        vim.log.levels.WARN)
    return
end

local gh = function(repo) return 'https://github.com/' .. repo end

local ok, err = pcall(vim.pack.add, {
    -- Icons (oil, lualine, snacks)
    gh('nvim-tree/nvim-web-devicons'),

    -- Navigation
    gh('stevearc/oil.nvim'),
    gh('folke/snacks.nvim'),

    -- Treesitter
    { src = gh('nvim-treesitter/nvim-treesitter-textobjects'), version = 'main' },

    -- LSP
    gh('neovim/nvim-lspconfig'),

    -- Appearance
    gh('savq/melange-nvim'),
    gh('nvim-lualine/lualine.nvim'),
}, { confirm = false })

if not ok then
    vim.notify('pack.lua: could not install plugins: ' .. tostring(err), vim.log.levels.WARN)
end
