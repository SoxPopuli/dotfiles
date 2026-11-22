return {
  {
    'sindrets/diffview.nvim',
    cmd = 'Diffview',
    opts = {
      hooks = {
        diff_buf_win_enter = function()
          vim.opt_local.foldenable = false
        end,
      },
    },
  },
  {
    'NeogitOrg/neogit',
    dependencies = {
      'nvim-lua/plenary.nvim', -- required
      'sindrets/diffview.nvim', -- optional - Diff integration

      -- Only one of these is needed.
      'nvim-telescope/telescope.nvim', -- optional
      -- "ibhagwan/fzf-lua",              -- optional
      -- "echasnovski/mini.pick",         -- optional
    },
    cmd = 'Neogit',
    keys = {
      -- {
      --   '<leader>ga',
      --   function()
      --     require('lua.plugins.git').open({ kind = 'split_above_all' })
      --   end,
      --   desc = 'Open Neogit above all',
      -- },
      -- {
      --   '<leader>gf',
      --   function()
      --     require('lua.plugins.git').open({ kind = 'floating' })
      --   end,
      --   desc = 'Open Neogit floating',
      -- },
      -- {
      --   '<leader>gt',
      --   function()
      --     require('lua.plugins.git').open({ kind = 'tab' })
      --   end,
      --   desc = 'Open Neogit in new tab',
      -- },
      -- {
      --   '<leader>gl',
      --   function()
      --     require('lua.plugins.git').open({ kind = 'vsplit' })
      --   end,
      --   desc = 'Open Neogit in vsplit',
      -- },
    },

    opts = {
      graph_style = 'unicode',
    },
  },
  {
    'NicholasZolton/neojj',
    version = '^1.0.0', -- recommended: track 1.x releases (see Versioning below)
    lazy = true,
    dependencies = {
      'nvim-lua/plenary.nvim', -- required

      -- Only one of these is needed.
      'sindrets/diffview.nvim', -- optional
      -- 'esmuellert/codediff.nvim', -- optional

      -- Only one of these is needed.
      'nvim-telescope/telescope.nvim', -- optional
      -- 'ibhagwan/fzf-lua', -- optional
      -- 'nvim-mini/mini.pick', -- optional
      -- 'folke/snacks.nvim', -- optional
    },
    cmd = 'Neojj',
    keys = {
      { '<leader>gg', '<cmd>Neojj<cr>', desc = 'Show Neojj UI' },
      {
        '<leader>ga',
        function()
          require('neojj').open({ kind = 'split_above_all' })
        end,
        desc = 'Open Neojj above all',
      },
      {
        '<leader>gf',
        function()
          require('neojj').open({ kind = 'floating' })
        end,
        desc = 'Open Neojj floating',
      },
      {
        '<leader>gt',
        function()
          require('neojj').open({ kind = 'tab' })
        end,
        desc = 'Open Neojj in new tab',
      },
      {
        '<leader>gl',
        function()
          require('neojj').open({ kind = 'vsplit' })
        end,
        desc = 'Open Neojj in vsplit',
      },
    },
  },
}
