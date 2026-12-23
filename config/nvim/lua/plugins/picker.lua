return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,
          },
        },
        formatters = {
          file = {
            filename_first = true,
          },
        },
        win = {
          preview = {
            wo = {
              -- keep relative line numbers when the preview reuses the main window (e.g. lines picker)
              relativenumber = true,
            },
          },
          input = {
            keys = {
              -- <c-v> defaults to edit_vsplit, which silently swallows paste attempts;
              -- rebind it to paste from the system clipboard like everywhere else
              ["<c-v>"] = { "<c-r>+", mode = "i", expr = true },
            },
          },
        },
      },
    },
    keys = {
      {
        "<leader>sb",
        function()
          Snacks.picker.lines({ layout = { preset = "default" } })
        end,
        desc = "Buffer Lines",
      },
    },
  },
}
