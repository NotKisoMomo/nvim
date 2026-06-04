local opt = vim.opt

opt.relativenumber = true

opt.pumblend = 0
opt.winblend = 0
opt.fillchars = {
  horiz = "─",
  horizup = "┴",
  horizdown = "┬",
  vert = "│",
  vertleft = "┤",
  vertright = "├",
  verthoriz = "┼",
  fold = " ",
  eob = " ",
  diff = "╱",
  msgsep = "─",
}

opt.hlsearch = false

opt.timeoutlen = 300

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldenable = false
opt.guifont = "Iosvmata:h17"
