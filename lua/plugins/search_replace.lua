return {
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>fd",
        function()
          local find = vim.fn.input { prompt = "Find: ", cancelreturn = "\0" }
          if find == "\0" or find == "" then return end

          local replace = vim.fn.input { prompt = "Replace: ", cancelreturn = "\0" }
          if replace == "\0" then return end

          local lines = vim.fn.systemlist { "rg", "--vimgrep", "-i", "--", find }
          if vim.v.shell_error ~= 0 or #lines == 0 then
            vim.notify("No matches for: " .. find, vim.log.levels.INFO)
            return
          end

          vim.fn.setqflist({}, " ", {
            title = "Search & Replace: " .. find,
            efm = "%f:%l:%c:%m",
            lines = lines,
          })
          vim.cmd.copen()

          local find_vim = find:gsub("([\\/])", "\\%1")
          local replace_vim = replace:gsub("([\\/&])", "\\%1")

          vim.cmd("cfdo %s/" .. find_vim .. "/" .. replace_vim .. "/gice | update")
        end,
        desc = "Global search & replace (rg + cfdo)",
      },
    },
  },
}
