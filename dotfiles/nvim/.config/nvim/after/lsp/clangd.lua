local function database_compiler(root)
    for _, rel in ipairs({ '.', 'build' }) do
        local file = io.open(vim.fs.joinpath(root, rel, 'compile_commands.json'))
        if file then
            local ok, entries = pcall(vim.json.decode, file:read('*a'))
            file:close()
            local entry = ok and type(entries) == 'table' and entries[1]
            if type(entry) ~= 'table' then
                return nil
            end
            return entry.arguments and entry.arguments[1] or (entry.command or ''):match('^%S+')
        end
    end
end

local function clangd_binary(root)
    if vim.fn.has('mac') == 0 then
        return 'clangd'
    end
    local compiler = root and database_compiler(root)
    if compiler and vim.startswith(compiler, '/nix/store/') then
        return 'clangd'
    end
    return '/usr/bin/clangd'
end

return {
    cmd = function(dispatchers, config)
        local cmd = {
            clangd_binary(config.root_dir),
            '--background-index',
            '--clang-tidy',
            '--header-insertion=never',
            '--completion-style=detailed',
            '--query-driver=/nix/store/**/bin/*,/usr/bin/*,/opt/homebrew/bin/*,/run/current-system/sw/bin/*,/etc/profiles/per-user/*/bin/*',
        }
        return vim.lsp.rpc.start(cmd, dispatchers, { cwd = config.cmd_cwd, env = config.cmd_env })
    end,
}
