local function create_dir()
  local api = require("nvim-tree.api")
  local original_input = vim.ui.input

  local ok, err = pcall(function()
    vim.ui.input = function(opts, on_confirm)
      local wrapped_confirm = on_confirm
      if type(on_confirm) == "function" then
        wrapped_confirm = function(input)
          if input and input ~= "" and input ~= opts.default and not input:match("[/\\]$") then
            input = input .. "/"
          end
          on_confirm(input)
        end
      end
      return original_input(opts, wrapped_confirm)
    end

    api.fs.create()
  end)

  vim.ui.input = original_input

  if not ok then
    error(err)
  end
end

local function on_attach(bufnr)
  require("nvim-tree.api").map.on_attach.default(bufnr)

  vim.keymap.set("n", "A", create_dir, {
    desc = "nvim-tree: Create Directory",
    buffer = bufnr,
    noremap = true,
    silent = true,
    nowait = true,
  })
end

require("nvim-tree").setup({
  on_attach = on_attach,
})
