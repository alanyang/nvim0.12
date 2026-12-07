return {
  { "NTBBloodbath/doom-one.nvim" },
  {
    "olimorris/onedarkpro.nvim",
    init = function()
      require("onedarkpro").setup {
        options = {
          transparency = true,
        },
        Visual = { bg = "${purple}", fg = "${bg}" },
        styles = {
          types = "bold",
          methods = "italic",
          numbers = "NONE",
          strings = "NONE",
          comments = "italic",
          keywords = "italic",
          constants = "NONE",
          functions = "italic",
          operators = "NONE",
          variables = "NONE",
          parameters = "NONE",
          conditionals = "italic",
          virtual_text = "italic",
        },
      }
    end,
  },
  { "embark-theme/vim" },
  { "catppuccin/nvim", name = "catppuccin" },
  {
    "folke/tokyonight.nvim",
    name = "tokyonight",
  },
  { "projekt0n/github-nvim-theme", name = "github-theme" },
  { "macguirerintoul/night_owl_light.vim" },
  {
    "oxfist/night-owl.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
  },
  {
    "miikanissi/modus-themes.nvim",
  },
  {
    "Tsuzat/NeoSolarized.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    init = function()
      require("NeoSolarized").setup {
        style = "dark", -- "dark" or "light"
        transparent = true, -- true/false; Enable this to disable setting the background color
        terminal_colors = true, -- Configure the colors used when opening a `:terminal` in Neovim
        enable_italics = true, -- Italics for different hightlight groups (eg. Statement, Condition, Comment, Include, etc.)
        styles = {
          -- Style to be applied to different syntax groups
          comments = { italic = true },
          keywords = { italic = true },
          functions = { bold = true },
          variables = {},
          string = { italic = true },
          underline = true, -- true/false; for global underline
          undercurl = true, -- true/false; for global undercurl
        },
        -- Add specific hightlight groups
        on_highlights = function(highlights, colors)
          -- highlights.Include.fg = colors.red -- Using `red` foreground for Includes
        end,
      }
    end,
  },
  {
    "marko-cerovac/material.nvim",
    init = function()
      require("material").setup {
        contrast = {
          terminal = true, -- Enable contrast for the built-in terminal
          sidebars = true, -- Enable contrast for sidebar-like windows ( for example Nvim-Tree )
          floating_windows = true, -- Enable contrast for floating windows
          cursor_line = true, -- Enable darker background for the cursor line
          lsp_virtual_text = true, -- Enable contrasted background for lsp virtual text
          non_current_windows = true, -- Enable contrasted background for non-current windows
          filetypes = {}, -- Specify which filetypes get the contrasted (darker) background
        },

        styles = { -- Give comments style such as bold, italic, underline etc.
          comments = { --[[ italic = true ]]
            italic = true,
          },
          strings = { --[[ bold = true ]]
            italic = false,
            underline = false,
          },
          keywords = { --[[ underline = true ]]
            italic = false,
            bold = false,
          },
          functions = { --[[ bold = true, undercurl = true ]]
            italic = false,
          },
          variables = {
            italic = false,
          },
          operators = {
            italic = false,
          },
          types = {
            bold = false,
            italic = false,
          },
        },

        plugins = { -- Uncomment the plugins that you use to highlight them
          -- Available plugins:
          -- "coc",
          -- "colorful-winsep",
          -- "dap",
          -- "dashboard",
          -- "eyeliner",
          -- "fidget",
          -- "flash",
          -- "gitsigns",
          -- "harpoon",
          -- "hop",
          -- "illuminate",
          "indent-blankline",
          -- "lspsaga",
          -- "mini",
          -- "neogit",
          -- "neotest",
          "neo-tree",
          -- "neorg",
          "noice",
          "nvim-cmp",
          -- "nvim-navic",
          "nvim-tree",
          "nvim-web-devicons",
          "rainbow-delimiters",
          "sneak",
          "telescope",
          "trouble",
          "which-key",
          "nvim-notify",
        },

        disable = {
          colored_cursor = false, -- Disable the colored cursor
          borders = false, -- Disable borders between vertically split windows
          background = true, -- Prevent the theme from setting the background (NeoVim then uses your terminal background)
          term_colors = false, -- Prevent the theme from setting terminal colors
          eob_lines = false, -- Hide the end-of-buffer lines
        },

        high_visibility = {
          lighter = true, -- Enable higher contrast text for lighter style
          darker = true, -- Enable higher contrast text for darker style
        },

        lualine_style = "default", -- Lualine style ( can be 'stealth' or 'default' )

        async_loading = true, -- Load parts of the theme asynchronously for faster startup (turned on by default)

        custom_colors = nil, -- If you want to override the default colors, set this to a function

        custom_highlights = {}, -- Overwrite highlights with your own
      }
    end,
  },
}
