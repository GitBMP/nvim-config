return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    if vim.fn.has("win32") == 1 then
      require("nvim-treesitter.install").compilers = { "zig" }
    end

    -- parsers to download and compile
    local parsers = {
      "python", "cpp", "javascript", "typescript", "tsx",
      "html", "css", "json", "lua", "rust", "toml",
    }

    -- filetypes that use treesitter highlighting
    local filetypes = {
      "python", "cpp", "javascript", "typescript", "typescriptreact",
      "html", "css", "json", "lua", "rust", "toml",
    }

    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = filetypes,
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
