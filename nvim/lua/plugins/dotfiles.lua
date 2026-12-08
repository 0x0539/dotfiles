-- Personal AstroNvim overrides, managed by this dotfiles repo.
-- Symlinked to ~/.config/nvim/lua/plugins/dotfiles.lua by scripts/install_nvim.sh.
--
-- HOW THIS WORKS (the "AstroNvim way"):
--   AstroNvim's lua/lazy_setup.lua does `{ import = "plugins" }`, which makes
--   lazy.nvim auto-load EVERY file in lua/plugins/. So this file is picked up
--   automatically and is purely ADDITIVE -- it never replaces AstroNvim's own
--   config. Options/keymaps below are merged into AstroNvim's AstroCore opts,
--   and any plugins you list are installed by lazy.nvim (AstroNvim's plugin
--   manager). No vim-plug, nothing clobbered.

---@type LazySpec
return {
  -- Personal options + keymaps, merged into AstroNvim's existing AstroCore opts.
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      options = {
        opt = {
          tabstop = 2, -- tab width is 2 spaces
          shiftwidth = 2, -- indent with 2 spaces
          expandtab = true, -- use spaces instead of tabs
          clipboard = "unnamedplus", -- use the system clipboard
        },
      },
      mappings = {
        n = {
          -- Fuzzy finding via fzf-lua (ibhagwan/fzf-lua, from astrocommunity).
          -- These mirror the old vim-plug/fzf muscle memory; delete if unwanted.
          -- AstroNvim's native maps also work: <Leader>ff (files), <Leader>fw (grep in files).
          ["<C-f>"] = { function() require("fzf-lua").files() end, desc = "Find files" },
          ["<C-g>"] = { function() require("fzf-lua").live_grep_native() end, desc = "Live grep (find in files)" },
        },
      },
    },
  },

  -- fzf-lua defaults to fd/rg without `--hidden`, so dotfiles like `.github`
  -- never show up in files/live-grep. Opts here merge into the astrocommunity
  -- fzf-lua spec (lua/community.lua), since lazy.nvim deep-merges opts tables
  -- across specs for the same plugin.
  {
    "ibhagwan/fzf-lua",
    opts = {
      files = {
        fd_opts = [[--color=never --type f --type l --hidden --exclude .git --exclude .jj]],
      },
      grep = {
        rg_opts = [[--column --line-number --no-heading --color=always --smart-case --hidden -g "!.git"]],
      },
    },
  },

  {
    "nvim-telescope/telescope.nvim",
    enabled = true, -- Override the fzf-lua community pack's Telescope disable.
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<Leader>?", function() require("telescope.builtin").keymaps() end, desc = "Search keymaps" },
    },
    opts = {},
  },

  {
    "NeogitOrg/neogit",
    cmd = "Neogit",
    dependencies = { "ibhagwan/fzf-lua" },
    keys = {
      { "<Leader>gg", "<cmd>Neogit<cr>", desc = "Open Neogit" },
    },
  },

  -- == Add your own plugins below, the AstroNvim/lazy way ==
  -- They'll be installed by lazy.nvim on next launch (or `:Lazy sync`). Examples:
  --   "tpope/vim-surround",
  --   { "numToStr/Comment.nvim", event = "User AstroFile", opts = {} },
  --
  -- To pull in an AstroCommunity pack instead, prefer adding the import to
  -- lua/community.lua, e.g.: { import = "astrocommunity.motion.leap-nvim" }
}
