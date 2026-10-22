vim.opt.number = true          -- Zeilennummern
vim.opt.relativenumber = false  -- Relative Nummern (sehr nützlich für Motions)
vim.opt.tabstop = 4            -- Tab = 4 Spaces
vim.opt.shiftwidth = 4         -- Einrückung = 4 Spaces
vim.opt.expandtab = true       -- Tabs in Spaces umwandeln
vim.opt.smartindent = true     -- Automatisch einrücken
vim.opt.wrap = false           -- Kein Zeilenumbruch
vim.opt.termguicolors = true   -- Volle Farbunterstützung
vim.opt.scrolloff = 8          -- 8 Zeilen Abstand zum Rand beim Scrollen
vim.opt.signcolumn = "yes"     -- Spalte links für LSP-Fehlerzeichen, springt nicht
vim.opt.updatetime = 250       -- Schnellere UI-Updates
vim.opt.splitright = true      -- Vertikale Splits gehen nach rechts
vim.opt.splitbelow = true      -- Horizontale Splits gehen nach unten

-- Kommentar-Zeichen (// oder *) nicht auf neue Zeile übernehmen (Enter, o, O)
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "r", "o" })
    end,
})
