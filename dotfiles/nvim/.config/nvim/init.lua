pcall(function()
  require('vim._core.ui2').enable({
    enable = true,
  })
end)

require("options")
require("keymaps")
require("pack")
require("plugins")
require("lsp")
