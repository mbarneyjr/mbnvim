if (vim.env.REX_SESSION or "") == "" then
  vim.env.REX_SESSION = vim.env.REX_BLOCK
end

require("rex-navigator").setup()
