-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
-- Remove LazyVim's filetype-based spell/wrap autocmd entirely
vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Populate Hugo content .MD from default archetypes
vim.api.nvim_create_autocmd({ "BufNewFile", "BufReadPost" }, {
  group = vim.api.nvim_create_augroup("hugo_archetype", { clear = true }),
  pattern = "*.md",
  callback = function(ev)
    local file = vim.api.nvim_buf_get_name(ev.buf)
    local root =
      vim.fs.root(file, { "hugo.toml", "hugo.yaml", "hugo.json", "archetypes" })
    if not root then
      return
    end

    -- only files inside <root>/content/
    local rel = vim.fs.relpath(vim.fs.joinpath(root, "content"), file)
    if not rel then
      return
    end

    -- only touch empty buffers
    local lines = vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false)
    if #lines > 1 or lines[1] ~= "" then
      return
    end

    vim.schedule(function()
      local cmd = { "hugo", "new", "content", rel }
      -- an existing empty file (e.g. made in the explorer) needs --force
      if vim.uv.fs_stat(file) then
        table.insert(cmd, "--force")
      end

      local res = vim.system(cmd, { cwd = root, text = true }):wait()
      if res.code ~= 0 then
        vim.notify(
          (res.stderr or "") .. (res.stdout or ""),
          vim.log.levels.ERROR
        )
        return
      end
      vim.api.nvim_buf_call(ev.buf, function()
        vim.cmd("edit!")
      end)
    end)
  end,
})

-- Run Python code from inside the Neovim
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function(event)
    vim.keymap.set("n", "<leader>rp", function()
      vim.cmd.update() -- save if modified
      Snacks.terminal({ "python3", vim.fn.expand("%:p") }, {
        auto_close = false,
        win = { position = "bottom", height = 0.5 },
      })
    end, { buffer = event.buf, desc = "Run Python file" })
  end,
})
