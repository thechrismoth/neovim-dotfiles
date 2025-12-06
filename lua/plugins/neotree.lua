return {
  "nvim-neo-tree/neo-tree.nvim",
  event = "User FilePost",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", 
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  keys = {
    { "<Leader><Tab>", "<CMD>Neotree toggle<CR>", desc = "Toggle Neotree" },
  },
  config = function()
    if package.loaded["nvim-web-devicons"] then
      require("nvim-web-devicons").setup({
        override = {
          py = { icon = "", name = "Python" },   
          toml = { icon = "", name = "Toml" },     
          md = { icon = "", name = "Markdown" }, 
          lock = { icon = "", name = "Lock" },    
        }
      })
    end

    require("neo-tree").setup({
      close_if_last_window = true,
      popup_border_style = "rounded",
      
      window = {
        position = "left", 
        width = 35,
        mappings = {
          ["<space>"] = "none",
        }
      },
      
      filesystem = {
        follow_current_file = { enabled = true },
        group_empty_dirs = true,
        use_libuv_file_watcher = true,
        
        hide_gitignored = false,
        hide_hidden = false,
        hide_dotfiles = false,   
        
        git_status_async = true,
        git_status_async_options = {
          batch_size = 1000,
          batch_delay = 10,
          max_lines = 10000,
        },
        
        filtered_items = {
          visible = false,
          hide_dotfiles = false,
          hide_gitignored = false,
          hide_by_name = {
            ".git",
            ".idea", 
            ".vscode",
            "node_modules", 
            "__pycache__",
            ".pytest_cache",
            "*.tmp",
            "*.bak",
            ".venv",
            "*.egg-info",
          },
          never_show = {
            ".DS_Store",
            "thumbs.db"
          },
        },
      },
      
      default_component_configs = {
        icon = {
          folder_closed = "",
          folder_open = "",
          folder_empty = "", 
          default = "",
        },
        
        name = {
          trailing_slash = false,
          use_git_status_colors = true, 
        },
        
        git_status = {
          symbols = {
            added     = "",
            modified  = "", 
            deleted   = "",
            renamed   = "➜",
            untracked = "",
            ignored   = "",
            unstaged  = "󰄱",
            staged    = "",
            conflict  = "",
          }
        },
      },

      renderers = {
        directory = {
          { "icon" },
          { "name" },
          { "git_status" },
        },
        file = {
          { "icon" },
          { "name", use_git_status_colors = true }, 
          { "git_status" }, 
        }
      },
      
      event_handlers = {
        {
          event = "file_opened",
          handler = function()
            require("neo-tree").close_all()
          end
        }
      }
    })
  end,
}
