local function current_file()
  if vim.api.nvim_buf_get_name(0) == "" then
    require("snacks").notify.warn("Current buffer is not associated with a file", { title = "Git" })
    return
  end
  if not require("snacks").git.get_root(0) then
    require("snacks").notify.warn("Current file is not in a Git repository", { title = "Git" })
    return
  end
  return true
end

local function current_file_history()
  if current_file() then
    require("snacks").picker.git_log_file({ confirm = "jump" })
  end
end

local function current_line_history()
  if current_file() then
    require("snacks").picker.git_log_line({ confirm = "jump" })
  end
end

local function repo_picker(name, opts)
  return function()
    local snacks = require "snacks"
    if not snacks.git.get_root(0) then
      snacks.notify.warn("Current buffer is not in a Git repository", { title = "Git" })
      return
    end
    snacks.picker[name](opts)
  end
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    local maps = opts.mappings.n

    maps["<Leader>g"] = vim.tbl_get(opts, "_map_sections", "g") or { desc = "Git" }
    maps["<Leader>gh"] = { current_file_history, desc = "Git history (current file)" }
    maps["<Leader>gH"] = { current_line_history, desc = "Git history (current line)" }
    maps["<Leader>gD"] = { repo_picker("git_diff"), desc = "Git diff (working tree)" }
    maps["<Leader>gB"] = { repo_picker("git_branches", { all = true }), desc = "Git branches (all)" }
  end,
}
