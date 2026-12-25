return {
  "nvim-pack/nvim-spectre",
  cmd = { "Spectre" },
  config = function() require("configs.spectre") end,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "catppuccin/nvim",
  },
  keys = {
    { "<Leader>R", function() require("spectre").toggle() end, desc = "Replace globally via Spectre" },
    {
      "<Leader>rw",
      function() require("spectre").open_visual({ select_word = true }) end,
      desc = "Replace current word",
    },
    {
      "<Leader>rf",
      function() require("spectre").open_file_search({ select_word = true }) end,
      desc = "Replace in current file",
    },
    { "<Leader>rw", function() require("spectre").open_visual() end, mode = "v", desc = "Search current word" },
  },
}
