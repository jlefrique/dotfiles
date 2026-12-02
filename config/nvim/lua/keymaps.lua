-- Turn off search highlight
vim.keymap.set('n', '<leader>q', '<CMD>nohlsearch<CR>')
vim.keymap.set('n', '<Esc>', '<CMD>nohlsearch<CR>')

-- These diagnostic keymaps are created unconditionally when Nvim starts:
-- `]d` jumps to the next diagnostic in the buffer. |]d-default|
-- [d` jumps to the previous diagnostic in the buffer. |[d-default|
-- ]D` jumps to the last diagnostic in the buffer. |]D-default|
-- [D` jumps to the first diagnostic in the buffer. |[D-default|
-- <C-w>d` shows diagnostic at cursor in a floating window. |CTRL-W_d-default|
vim.keymap.set('n', '<leader>dl', vim.diagnostic.setloclist, { desc = 'Open diagnostics list' })
vim.keymap.set('n', '<leader>dq', vim.diagnostic.setqflist, { desc = 'Open diagnostics quickfix list' })

-- Switch between source/header
vim.api.nvim_create_user_command('A', 'LspClangdSwitchSourceHeader', {})

-- Make Oil behave like vim-vinegar
vim.keymap.set("n", "-", function()
    if vim.api.nvim_win_get_config(0).relative ~= "" then
        -- In a floating window, let - behave normally
        vim.api.nvim_feedkeys("-", "n", false)
        return
    end
    vim.cmd("Oil")
end, { desc = "Open parent directory" })

-- telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>t', builtin.git_files, { desc = 'Telescope git files' })
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Telescope keymaps' })
vim.keymap.set('n', '<leader>fr', builtin.resume, {})
-- Use Ctrl-q to send the result in the quickfix window

-- clipboard=autoselect is not implemented yet
vim.keymap.set('v', '<LeftRelease>', '"*ygv', { noremap = true, silent = true })
vim.keymap.set('v', '<2-LeftRelease>', '"*ygv', { noremap = true, silent = true })

-- Render LaTex formula in a popup
-- nabla-nvim requires the LaTeX tree-sitter parser. which requires
-- tree-sitter-cli to build it. It can be installed with:
--     npm install -g tree-sitter-cli
local nabla = require('nabla')
vim.keymap.set('n', '<leader>p', nabla.popup, {})

-- CopilotChat
vim.keymap.set("n", "<leader>cc", "<cmd>CopilotChatToggle<cr>", { desc = "Toggle CopilotChat" })
vim.keymap.set("n", "<leader>ce", "<cmd>CopilotChatExplain<cr>", { desc = "Explain code" })
vim.keymap.set("n", "<leader>cr", "<cmd>CopilotChatReview<cr>", { desc = "Review code" })
vim.keymap.set("n", "<leader>cf", "<cmd>CopilotChatFix<cr>", { desc = "Fix code" })
vim.keymap.set("n", "<leader>co", "<cmd>CopilotChatOptimize<cr>", { desc = "Optimize code" })
vim.keymap.set("n", "<leader>cd", "<cmd>CopilotChatDocs<cr>", { desc = "Generate docs" })
vim.keymap.set("n", "<leader>ct", "<cmd>CopilotChatTests<cr>", { desc = "Generate tests" })

-- CopilotChat visual mode
vim.keymap.set("v", "<leader>cc", "<cmd>CopilotChatToggle<cr>", { desc = "Toggle CopilotChat" })
vim.keymap.set("v", "<leader>ce", "<cmd>CopilotChatExplain<cr>", { desc = "Explain selection" })
vim.keymap.set("v", "<leader>cr", "<cmd>CopilotChatReview<cr>", { desc = "Review selection" })
vim.keymap.set("v", "<leader>cf", "<cmd>CopilotChatFix<cr>", { desc = "Fix selection" })
vim.keymap.set("v", "<leader>co", "<cmd>CopilotChatOptimize<cr>", { desc = "Optimize selection" })

-- Lazygit
vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<cr>', { desc = 'Open LazyGit' })

-- git beam: save everything, then copy the checkout to the build host
vim.keymap.set('n', '<leader>gb', '<cmd>wall | botright 12split | terminal git beam<cr>',
    { desc = 'Save all and beam to the build host' })

-- Review the branch: its changes since the merge-base with the remote default
-- branch (fetch first, or the base is stale), or its commits.
vim.keymap.set('n', '<leader>gr', '<cmd>DiffviewOpen origin/HEAD...HEAD<cr>', { desc = 'Review branch against the remote default branch' })
vim.keymap.set('n', '<leader>gd', '<cmd>DiffviewOpen<cr>', { desc = 'Review uncommitted changes' })
vim.keymap.set('n', '<leader>gh', '<cmd>DiffviewFileHistory<cr>', { desc = 'Review branch commits' })
vim.keymap.set('n', '<leader>gq', '<cmd>DiffviewClose<cr>', { desc = 'Close the review' })

-- Send a review comment, with the selected code, to the attached Claude session.
vim.keymap.set({ 'n', 'x' }, '<leader>ac', function()
    vim.ui.input({ prompt = 'Comment for Claude: ' }, function(comment)
        if comment and comment ~= '' then
            require('sidekick.cli').send({ name = 'claude', msg = comment .. '\n\n{this}' })
        end
    end)
end, { desc = 'Send a review comment to Claude' })

-- Zen mode
vim.keymap.set('n', '<leader>z', '<cmd>ZenMode<cr>', { desc = 'Toggle reading view' })

-- Format the buffer, or the given line range (e.g. :'<,'>Format).
vim.api.nvim_create_user_command('Format', function(opts)
    local range
    if opts.range > 0 then
        range = { start = { opts.line1, 0 }, ['end'] = { opts.line2, math.huge } }
    end
    vim.lsp.buf.format({ range = range })
end, { range = true })

-- Shorten vim.pack.update().
vim.api.nvim_create_user_command('PU', function() vim.pack.update() end, {})
