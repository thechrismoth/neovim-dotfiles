return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- Lazygit integration in Neovim
  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit", -- Load plugin only when `:LazyGit` is used
    dependencies = {
      "nvim-lua/plenary.nvim", -- Required dependency for lazygit.nvim
    },
  },

  -- Comandline
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      views = {
        cmdline_popup = {
          position = {
            row = 5,
            col = "50%",
          },
          filter_options = {},
          win_options = {
            winblend = 10,
            winhighlight = {
              Normal = "NoiceCmdlinePopup",
              FloatBorder = "NoiceCmdlinePopupBorder",
            },
          },
        },
      },
    },
    dependencies = {
      "MunifTanjim/nui.nvim",      -- Обязательный dependency для стилей
    }
  },

  -- GitHub Copilot integration
  --{
  --  "github/copilot.vim",
  --  lazy = false, -- Load immediately
  --  config = function()
  --    -- Use default key mappings
  --    vim.g.copilot_assume_mapped = true
  --  end,
  --},

  -- Codeium integration
  --{
  --  "Exafunction/codeium.vim",
  --  lazy = false,
  --  config = function()
  --    vim.g.codeium_no_map_tab = 1
  --    vim.keymap.set("i", "<C-l>", function() return vim.fn["codeium#Accept"]() end, { expr = true })
  --  end,
  --},

  -- UI enhancement: Replace vim.ui.select with Telescope dropdown
  {
    "nvim-telescope/telescope-ui-select.nvim",
    dependencies = { "nvim-telescope/telescope.nvim" },
    lazy = false,
    config = function()
      require("telescope").setup {
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown {}, -- Use dropdown style for select menus
          },
        },
      }
      require("telescope").load_extension "ui-select"
    end,
  },

  -- Import custom spec from NvChad's Blink module
  { import = "nvchad.blink.lazyspec" },

  -- Treesitter syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "python",
      },
    },
    auto_install = true, -- Automatically install missing parsers
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      filters = {
        dotfiles = false, -- ПОКАЗЫВАТЬ файлы, начинающиеся с точки (например, .git, .env)
        custom = {
          ".idea",        -- скрыть .idea
          ".vscode",      -- скрыть .vscode
          "node_modules", -- скрыть node_modules (если нужно)
          "__pycache__",
          ".pytest_cache",
        },
        -- Дополнительно можно исключить определённые файлы (например, *.tmp)
        exclude = { "*.tmp", "*.bak" }, -- необязательно
      },
      git = {
        enable = true,   -- подсвечивать git-статус файлов
        ignore = false,  -- НЕ игнорировать .gitignore
      },
      update_focused_file = {
        enable = true,          -- автоматически обновлять при изменении файла
        update_root = true,     -- обновлять корневую директорию
        ignore_list = {},       -- не игнорировать никакие события
      },
      diagnostics = {
        enable = true,
        show_on_dirs = true,
        show_on_open_dirs = true,
        debounce_delay = 50,
        severity = {
          min = vim.diagnostic.severity.HINT,
          max = vim.diagnostic.severity.ERROR,
        },
      },
      renderer = {
        group_empty = true,
        full_name = true,
      },
      view = {
        width = 30,
        side = "left",
      },
    },
    config = function(_, opts)
      -- Требуем плагин и настраиваем его
      require("nvim-tree").setup(opts)

      -- Автоматическое обновление при событиях файловой системы
      vim.api.nvim_create_autocmd({"VimEnter", "DirChanged"}, {
        callback = function()
          require("nvim-tree.api").tree.reload()
        end
      })
    end
  },

  {
    "iamcco/markdown-preview.nvim",
    cmd = {"MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop"},
    build = function() vim.fn["mkdp#util#install"]() end,
    config = function()
      -- Опциональные настройки
      vim.g.mkdp_theme = 'dark' -- тема (dark/light)
    end,
  },
 }
