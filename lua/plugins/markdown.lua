return {
  {
    "iamcco/markdown-preview.nvim",
    build = "cd app && npm install",
    ft = { "markdown", "markdown.mdx" },
    config = function()
      vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreview<CR>", { desc = "Markdown Preview" })
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "markdown.mdx" },
    opts = {
      latex = { enabled = false },
      anti_conceal = { enabled = false },
      heading = {
        enabled = true,
        sign = false,
        icons = { "", "", "", "", "", "" },
        width = "full",
      },
      checkbox = { enabled = true },
    },
  },
}
