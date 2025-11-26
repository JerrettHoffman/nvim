return {
  'nvim-telescope/telescope.nvim',
  tag = '0.1.8',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
    vim.keymap.set('n', '<leader>fw', builtin.grep_string, { desc = 'Telescope grep word' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

    function fuzzyGrep()
      builtin.grep_string({ only_sort_text = true, search = '', })
    end

    vim.keymap.set('n', '<leader>fz', '<cmd>lua fuzzyGrep{}<cr>', { desc = 'Telescope fuzzy grep' })
  end,
}
