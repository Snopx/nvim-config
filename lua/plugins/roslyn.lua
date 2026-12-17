return {
  {
    "seblyng/roslyn.nvim",
    opts = {
      filewatching = "roslyn",
      broad_search = true,
      lock_target = false,
    },
    config = function(_, opts)
      require("roslyn").setup(opts)

      -- AstroNvim v7 / Neovim 0.13 LSP 注册方式
      vim.lsp.config("roslyn", {
        cmd = {
          "dotnet",
          "C:\\Roslyn\\Microsoft.CodeAnalysis.LanguageServer.dll",
          "--stdio",
        },

        settings = {
          ["csharp|completion"] = {
            dotnet_show_completion_items_from_unimported_namespaces = true,
            dotnet_show_name_completion_suggestions = true,
          },
          ["csharp|symbol_search"] = {
            dotnet_search_reference_assemblies = true,
          },

          ["csharp|inlay_hints"] = {
            csharp_enable_inlay_hints_for_implicit_object_creation = true,
            csharp_enable_inlay_hints_for_implicit_variable_types = true,
            csharp_enable_inlay_hints_for_lambda_parameter_types = true,
            csharp_enable_inlay_hints_for_types = true,
            dotnet_enable_inlay_hints_for_parameters = true,
          },
          ["csharp|code_lens"] = {
            dotnet_enable_references_code_lens = true,
            dotnet_enable_tests_code_lens = true,
          },
          ["csharp|formatting"] = {
            dotnet_organize_imports_on_format = true,
          },
        },
      })
    end,
  },
}
