return {
  filetypes = {
    "markdown",
    "text",
    "html",
    "gitcommit",
    "lua",
    "rust",
    "go",
  },
  settings = {
    ["harper-ls"] = {
      linters = {
        spell_check = true,
        sentence_capitalization = true,
        long_sentences = false,
      },
    },
  },
}
