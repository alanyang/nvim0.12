-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

---@type LazySpec
return {

  -- == Examples of Adding Plugins ==

  "andweeb/presence.nvim",
  {
    "ray-x/lsp_signature.nvim",
    event = "BufRead",
    config = function() require("lsp_signature").setup() end,
  },

  -- == Examples of Overriding Plugins ==

  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            {
              icon = " ",
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            { icon = " ", key = "s", desc = "Restore Session", section = "session" },
            { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
          header = table.concat({
            "███    ██ ██    ██ ██ ███    ███",
            "████   ██ ██    ██ ██ ████  ████",
            "██ ██  ██ ██    ██ ██ ██ ████ ██",
            "██  ██ ██  ██  ██  ██ ██  ██  ██",
            "██   ████   ████   ██ ██      ██",
          }, "\n"),
        },
      },
    },
  },

  -- You can disable default plugins as follows:
  { "max397574/better-escape.nvim", enabled = false },

  -- You can also easily customize additional setup of plugins that is outside of the plugin's setup call
  {
    "L3MON4D3/LuaSnip",
    config = function(plugin, opts)
      -- add more custom luasnip configuration such as filetype extend or custom snippets
      local luasnip = require "luasnip"
      luasnip.filetype_extend("javascript", { "javascriptreact" })

      -- include the default astronvim config that calls the setup call
      require "astronvim.plugins.configs.luasnip"(plugin, opts)
    end,
  },

  {
    "windwp/nvim-autopairs",
    config = function(plugin, opts)
      require "astronvim.plugins.configs.nvim-autopairs"(plugin, opts) -- include the default astronvim config that calls the setup call
      -- add more custom autopairs configuration such as custom rules
      local npairs = require "nvim-autopairs"
      local Rule = require "nvim-autopairs.rule"
      local cond = require "nvim-autopairs.conds"
      npairs.add_rules(
        {
          Rule("$", "$", { "tex", "latex" })
            -- don't add a pair if the next character is %
            :with_pair(cond.not_after_regex "%%")
            -- don't add a pair if  the previous character is xxx
            :with_pair(
              cond.not_before_regex("xxx", 3)
            )
            -- don't move right when repeat character
            :with_move(cond.none())
            -- don't delete if the next character is xx
            :with_del(cond.not_after_regex "xx")
            -- disable adding a newline when you press <cr>
            :with_cr(cond.none()),
        },
        -- disable for .vim files, but it work for another filetypes
        Rule("a", "a", "-vim")
      )
    end,
  },
  {
    "fedepujol/move.nvim",
    config = function()
      require("move").setup {}
      local opts = { noremap = true, silent = true }
      -- Normal-mode commands
      vim.keymap.set("n", "<A-j>", ":MoveLine(1)<CR>", opts)
      vim.keymap.set("n", "<A-k>", ":MoveLine(-1)<CR>", opts)
      vim.keymap.set("n", "<A-h>", ":MoveHChar(-1)<CR>", opts)
      vim.keymap.set("n", "<A-l>", ":MoveHChar(1)<CR>", opts)
      vim.keymap.set("n", "<leader>wf", ":MoveWord(1)<CR>", opts)
      vim.keymap.set("n", "<leader>wb", ":MoveWord(-1)<CR>", opts)

      -- Visual-mode commands
      vim.keymap.set("v", "<A-j>", ":MoveBlock(1)<CR>", opts)
      vim.keymap.set("v", "<A-k>", ":MoveBlock(-1)<CR>", opts)
      vim.keymap.set("v", "<A-h>", ":MoveHBlock(-1)<CR>", opts)
      vim.keymap.set("v", "<A-l>", ":MoveHBlock(1)<CR>", opts)
    end,
  },
  {
    "jake-stewart/multicursor.nvim",
    branch = "1.0",
    config = function()
      local mc = require "multicursor-nvim"
      mc.setup()

      local set = vim.keymap.set

      set({ "n", "x" }, "<a-d>", function() mc.matchAddCursor(1) end)
      set({ "n", "x" }, "<a-s>", function() mc.matchSkipCursor(1) end)
      set({ "n", "x" }, "<a-e>", mc.toggleCursor)
      mc.addKeymapLayer(function(layerSet)
        layerSet("n", "<esc>", function()
          if not mc.cursorsEnabled() then
            mc.enableCursors()
          else
            mc.clearCursors()
          end
        end)
      end)
    end,
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "R", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "r", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
    config = function() require("flash").setup {} end,
  },
  {
    "olimorris/codecompanion.nvim",
    version = "^19.0.0",
    opts = {},
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("codecompanion").setup {
        interactions = {
          chat = {
            adapter = "deepseek", -- Or "openai", "gemini", "deepseek", "mistral", "openrouter" and more
            model = "deepseek-flash",
          },
          inline = {
            adapter = "deepseek",
            model = "deepseek-flash",
          },
        },
      }
    end,
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    opts = {
      lsp = {
        hover = {
          enabled = false,
        },

        signature = {
          enabled = false,
        },

        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
      },
      presets = {
        bottom_search = false,
        command_palette = true,
        long_message_to_split = true,
      },
    },
  },
  {
    "saghen/blink.cmp",
    version = "*",
    event = { "InsertEnter", "CmdlineEnter" },
    build = "cargo build --release",
    opts = {
      keymap = {
        preset = "default",
        ["<CR>"] = { "accept", "fallback" },
      },

      fuzzy = {
        -- 不要写 implementation = "rust"，否则加载失败会直接报错
        implementation = "prefer_rust_with_warning",
        -- 原 fuzzy.rust.library_path 删掉，路径是固定的
        prebuilt_binaries = {
          download = false, -- 手动编译，禁止联网下载
          ignore_version_mismatch = true, -- 顺手兜底：sha 失配时不会因此报错
        },
      },

      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
      },

      sources = {
        default = { "lsp", "path", "snippets", "buffer" },

        providers = {
          cmdline = {
            name = "cmdline",
            module = "blink.cmp.sources.cmdline",
            min_keyword_length = 0,
            score_offset = 1000,
          },
          path = {
            name = "path",
            module = "blink.cmp.sources.path",
            min_keyword_length = 0,
          },
        },
      },

      cmdline = {
        enabled = true,
        keymap = nil,
        sources = function()
          local type = vim.fn.getcmdtype()
          if type == "/" or type == "?" then return { "buffer" } end
          if type == ":" then return { "cmdline", "path" } end
          return {}
        end,
        completion = {
          menu = { auto_show = true },
          ghost_text = { enabled = true },
        },
      },

      completion = {
        menu = {
          border = "single",
          draw = {
            columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
          },
        },
        documentation = {
          auto_show = true,
          window = { border = "single" },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {},
    config = function()
      require("conform").setup {
        formatters_by_ft = {
          lua = { "stylua" },
          python = { "isort", "black" },
          rust = { "rustfmt", lsp_format = "fallback" },
          javascript = { "prettierd", "prettier", stop_after_first = true },
          go = { "gofmt" },
        },
        format_on_save = {
          timeout_ms = 200,
          lsp_format = "fallback", -- 如果没找到对应的外部格式化器，则回退到 LSP
        },
      }
    end,
  },

  {
    "milanglacier/minuet-ai.nvim",
    config = function()
      require("minuet").setup {
        provider = "openai_fim_compatible",
        provider_options = {
          openai_fim_compatible = {
            -- api_key = os.getenv "DEEPSEEK_API_KEY",
            api_key = "DEEPSEEK_API_KEY",
            name = "DeepSeek",
            end_point = "https://api.deepseek.com/beta/completions",
            model = "deepseek-flash",
            optional = {
              max_tokens = 256,
              top_p = 0.9,
              thinking = { type = "disabled" },
            },
          },
        },
        virtualtext = {
          auto_trigger_ft = { "lua", "python", "javascript", "typescript", "go", "rust" },
          keymap = {
            accept = "<A-i>", -- 接受全部补全
            accept_line = "<A-j>", -- 接受一行
            accept_n_lines = "<A-a>", -- 接受 n 行
            prev = "<A-[>", -- 上一个建议
            next = "<A-]>", -- 下一个建议
            dismiss = "<A-`>", -- 关闭建议
          },
        },
      }
    end,
  },
}
