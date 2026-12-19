local ok, textobjects = pcall(require, "nvim-treesitter-textobjects")
if not ok then return end

textobjects.setup({
    select = {
        enable = true,
        lookahead = true,
        selection_modes = {
            ["@parameter.outer"] = "v", -- char wise
            ["@function.outer"] = "V", -- line wise
            ["@class.outer"] = "<c-v>", -- block wise
        },
        include_surrounding_whitespace = false,
    },
    move = {
        enable = true,
        set_jumps = true,
    },
})
