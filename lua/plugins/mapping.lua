local ruffFixAll = function()
  vim.lsp.buf.code_action {
    context = {
      only = { "source.fixAll.ruff" },
    },
    apply = true,
  }
  vim.lsp.buf.format { async = true }
end

local ruffOrganizeImports = function()
  vim.lsp.buf.code_action {
    context = {
      only = { "source.organizeImports.ruff" },
    },
    apply = true,
  }
  vim.lsp.buf.format { async = true }
end

local Terminal = require("toggleterm.terminal").Terminal
local claude = Terminal:new {
  cmd = "claude",
  direction = "float",
}
function claude_toggle() claude:toggle() end

local opencode = Terminal:new {
  cmd = "opencode",
  direction = "float",
}
function opencode_toggle() opencode:toggle() end

vim.api.nvim_create_user_command(
  "FixAll",
  ruffFixAll,
  { desc = "Fix python issues with ruff using code actions and format" }
)
vim.api.nvim_create_user_command(
  "OrganizeImports",
  ruffOrganizeImports,
  { desc = "Organize python imports with ruff using code actions and format" }
)

local run_python_in_term = function()
  local file = vim.fn.expand "%:p"
  if vim.fn.expand "%:e" ~= "py" then
    print "Not a Python file"
    return
  end

  local cmd = ""
  if vim.fn.isdirectory ".venv" == 1 then
    if vim.fn.has "win32" == 1 then
      cmd = ".venv\\Scripts\\activate && python " .. vim.fn.shellescape(file)
    else
      cmd = "source .venv/bin/activate && python " .. vim.fn.shellescape(file)
    end
  else
    cmd = "python3 " .. vim.fn.shellescape(file)
  end

  require("toggleterm").exec(cmd)
end

local run_python_with_uv_in_term = function()
  local file = vim.fn.expand "%:t"
  if vim.fn.expand "%:e" ~= "py" then
    print "Not a Python file"
    return
  end

  local cmd = "uv run " .. vim.fn.shellescape(file)
  require("toggleterm").exec(cmd)
end

local dos2unix = function()
  -- 使用 vim.cmd 执行 Ex 命令
  -- :%s/\r//ge
  -- %s: 对整个文件进行替换
  -- \r: 匹配回车符 (CR)
  -- //: 替换为空，即删除
  -- g: 全局替换，替换行内所有匹配项
  -- e: 静默模式，如果找不到匹配项，不显示错误信息（这很重要，避免在干净的文件上运行时报错）
  vim.cmd ":%s/\\r//ge"

  -- 提供一个友好的通知，告诉用户操作已完成
  vim.notify("✅ Converted to Unix line endings (removed ^M).", vim.log.levels.INFO, {
    title = "File Format",
  })
end

return {
  {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<Leader>ld"] = { dos2unix, desc = "Convert to Unix line endings (remove ^M)" },
          ["<Leader>km"] = { "<cmd>RustLsp relatedDiagnostics<cr>", desc = "Rust diagnostics" },
          ["<Leader>kc"] = { "<cmd>RustLsp openCargo<cr>", desc = "Rust open cargo file" },
          ["<Leader>ki"] = { "<cmd>RustLsp hover actions<cr>", desc = "Rust hover actions" },
          ["<Leader>k"] = { desc = " Language action" },
          ["<leader>kk"] = {
            function()
              if vim.bo.filetype == "typescript" or vim.bo.filetype == "typescriptreact" then
                vim.lsp.buf.code_action {
                  apply = true,
                  context = {
                    only = { "source" },
                    diagnostics = {},
                  },
                }
              elseif vim.bo.filetype == "python" then
                vim.lsp.buf.code_action()
              elseif vim.bo.filetype == "rust" then
                vim.cmd.RustLsp "codeAction"
              elseif vim.bo.filetype == "go" then
                vim.lsp.buf.code_action()
              end
            end,
            desc = "Run code actions",
          },
          ["<Leader>kj"] = {
            function()
              if vim.bo.filetype == "typescript" or vim.bo.filetype == "typescriptreact" then
                vim.lsp.buf.code_action {
                  apply = true,
                  context = {
                    only = { "source.addMissingImports.ts" },
                    diagnostics = {},
                  },
                }
              elseif vim.bo.filetype == "python" then
                ruffOrganizeImports()
              end
              vim.cmd "write"
            end,
            desc = "Import miss",
          },
          ["<Leader>ku"] = {
            function()
              if vim.bo.filetype == "typescript" or vim.bo.filetype == "typescriptreact" then
                vim.lsp.buf.code_action {
                  apply = true,
                  context = {
                    only = { "source.removeUnused.ts" },
                    diagnostics = {},
                  },
                }
              elseif vim.bo.filetype == "python" then
                ruffFixAll()
              end
              vim.cmd "write"
            end,
            desc = "Remove unused import",
          },

          ["<leader>r"] = { desc = "Run python file" },
          ["<leader>rr"] = { run_python_with_uv_in_term, desc = "Run python file with uv" },
          ["<leader>rt"] = { run_python_in_term, desc = "Run python file in terminal" },

          ["<Leader>a"] = { desc = "󰧑 Codecompanion AI" },
          ["<Leader>aa"] = { "<cmd>CodeCompanion<cr>", desc = "Codecompanion inline assistant" },
          ["<Leader>as"] = { "<cmd>CodeCompanionActions<cr>", desc = "Codecompanion actions" },

          ["<Leader>ac"] = {
            function() require("codecompanion").toggle() end,
            desc = "Codecompanion chat (Open on left)",
          },

          ["<Leader><space>"] = { function() Snacks.picker.smart() end, desc = "Explore files" },

          -- ["<Leader>s"] = { desc = " Search" },
          -- ["<Leader>ss"] = { function() require("flash").jump() end, desc = "Flash" },
          -- ["<Leader>sd"] = { function() require("flash").treesitter_search() end, desc = "Flash treesitter search" },
          -- ["<Leader>sw"] = { "/", desc = "Search current document" },
          ["<Leader>fR"] = { "<cmd>lua require('spectre').toggle()<CR>", desc = "Find and replace global (rg)" },
          --
          -- ["<Leader>ui"] = { function() require("dbee").toggle() end, desc = " Toggle database ui" },
          ["<Leader>fh"] = { "<cmd>Telescope frecency<cr>", desc = "Find history files" },
          -- ["<Leader>ff"] = { function() require("fzf-lua").files() end, desc = "Find files" },
          ["<Leader>uk"] = { "<cmd>DBUIToggle<cr>", desc = "Toggle database ui" },

          ["<Leader>fy"] = { "<cmd>Telescope yank_history<cr>", desc = "Find yank history" },
          ["<A-c>"] = { claude_toggle, desc = "Open Claude code" },
          ["<A-o>"] = { opencode_toggle, desc = "Open OpenCode code" },
        },
      },
    },
  },
}
