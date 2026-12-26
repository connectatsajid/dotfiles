-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- harper_ls z= should apply first suggestion
vim.keymap.set("n", "z=", function()
  local target, seen = vim.v.count, 0
  vim.lsp.buf.code_action({
    apply = target > 0, -- apply directly only when a number is typed
    filter = function(action, client_id)
      local client = vim.lsp.get_client_by_id(client_id)
      if not client or client.name ~= "harper_ls" then
        return false
      end
      if target == 0 then
        return true -- show everything Harper offers
      end
      if not action.edit then
        return false
      end
      seen = seen + 1
      return seen == target
    end,
  })
end, { desc = "Harper suggestions (count applies Nth)" })
