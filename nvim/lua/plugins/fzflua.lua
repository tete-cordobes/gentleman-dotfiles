return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {},
  keys = {
    {
      "<leader>gw",
      function()
        local fzf = require("fzf-lua")
        fzf.fzf_exec(function(fzf_cb)
          local handle = io.popen("git worktree list --porcelain")
          if not handle then
            fzf_cb()
            return
          end
          local path, branch
          for line in handle:lines() do
            local p = line:match("^worktree%s+(.+)$")
            local b = line:match("^branch%s+refs/heads/(.+)$")
            if p then path = p end
            if b then branch = b end
            if line == "" and path then
              local name = branch or path:match("([^/]+)$")
              fzf_cb(name .. "  →  " .. path)
              path, branch = nil, nil
            end
          end
          if path then
            local name = branch or path:match("([^/]+)$")
            fzf_cb(name .. "  →  " .. path)
          end
          handle:close()
          fzf_cb()
        end, {
          prompt = "Worktrees❯ ",
          previewer = false,
          actions = {
            ["default"] = function(selected)
              local wt_path = selected[1]:match("→%s+(.+)$")
              if wt_path then
                vim.cmd("cd " .. vim.fn.fnameescape(wt_path))
                vim.notify("Worktree: " .. wt_path, vim.log.levels.INFO)
              end
            end,
            ["ctrl-d"] = function(selected)
              local wt_path = selected[1]:match("→%s+(.+)$")
              if wt_path then
                local confirm = vim.fn.confirm("Remove worktree " .. wt_path .. "?", "&Yes\n&No", 2)
                if confirm == 1 then
                  vim.fn.system("git worktree remove " .. vim.fn.shellescape(wt_path))
                  vim.notify("Removed: " .. wt_path, vim.log.levels.WARN)
                end
              end
            end,
          },
        })
      end,
      desc = "Git worktrees",
    },
    {
      "<leader>ga",
      function()
        vim.ui.input({ prompt = "Branch name: " }, function(branch)
          if not branch or branch == "" then return end
          local parent = vim.fn.fnamemodify(vim.fn.getcwd(), ":h")
          local wt_path = parent .. "/" .. branch
          local result = vim.fn.system("git worktree add " .. vim.fn.shellescape(wt_path) .. " -b " .. vim.fn.shellescape(branch))
          if vim.v.shell_error == 0 then
            vim.cmd("cd " .. vim.fn.fnameescape(wt_path))
            vim.notify("Created worktree: " .. wt_path, vim.log.levels.INFO)
          else
            vim.notify("Error: " .. result, vim.log.levels.ERROR)
          end
        end)
      end,
      desc = "Add git worktree",
    },
  },
}
