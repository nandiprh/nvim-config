local opt = vim.opt

opt.number         = true
opt.relativenumber = true
opt.signcolumn     = "yes"
opt.termguicolors  = false
opt.cursorline     = true

opt.expandtab      = true
opt.tabstop        = 4
opt.shiftwidth     = 4
opt.smartindent    = true

opt.ignorecase     = true
opt.smartcase      = true
opt.hlsearch       = true

opt.splitright     = true
opt.splitbelow     = true

opt.scrolloff      = 8
opt.wrap           = false
opt.undofile       = true
opt.clipboard      = "unnamedplus"
opt.termguicolors = false

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.cmd("highlight Normal guibg=NONE ctermbg=NONE")
    vim.cmd("highlight NormalNC guibg=NONE ctermbg=NONE")
    vim.cmd("highlight SignColumn guibg=NONE ctermbg=NONE")
    vim.cmd("highlight LineNr guibg=NONE ctermbg=NONE")
    vim.cmd("highlight EndOfBuffer guibg=NONE ctermbg=NONE")
  end,
})

vim.cmd("highlight TelescopeSelection ctermbg=NONE ctermfg=red")
vim.cmd("highlight TelescopeMatching ctermfg=blue")
