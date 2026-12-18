return {
  "carderne/pi-nvim",
  lazy = false,
  opts = {},
  config = function(_, opts)
    require("pi-nvim").setup(opts)

    local pi_term = { buf = nil, win = nil }

    local function toggle_pi_terminal()
      if pi_term.win and vim.api.nvim_win_is_valid(pi_term.win) then
        vim.api.nvim_win_close(pi_term.win, true)
        pi_term.win = nil
        return
      end

      vim.cmd("botright vsplit")
      pi_term.win = vim.api.nvim_get_current_win()
      vim.api.nvim_win_set_width(pi_term.win, math.floor(vim.o.columns * 0.35))

      if pi_term.buf and vim.api.nvim_buf_is_valid(pi_term.buf) then
        vim.api.nvim_win_set_buf(pi_term.win, pi_term.buf)
        vim.bo[pi_term.buf].buflisted = false
      else
        vim.cmd("terminal env NODE_TLS_REJECT_UNAUTHORIZED=0 pi")
        pi_term.buf = vim.api.nvim_get_current_buf()
        vim.bo[pi_term.buf].buflisted = false
      end

      vim.cmd("startinsert")
    end

    vim.keymap.set({ "n", "t" }, "<leader>pp", toggle_pi_terminal, { desc = "Toggle Pi terminal" })
    vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
  end,
}
