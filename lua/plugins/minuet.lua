return {
{
"milanglacier/minuet-ai.nvim",
dependencies = {
"nvim-lua/plenary.nvim",
"saghen/blink.cmp",
},

config = function()
  require("minuet").setup({
    provider = "ollama",

    provider_options = {
      ollama = {
        model = "qwen2.5-coder:3b",
        stream = true,
      },
    },
  })
end,

},

{
"saghen/blink.cmp",

opts = {
  sources = {
    default = {
      "minuet",
      "lsp",
      "path",
      "snippets",
      "buffer",
    },

    providers = {
      minuet = {
        name = "minuet",
        module = "minuet.blink",
        score_offset = 100,
      },
    },
  },
},

},
}

