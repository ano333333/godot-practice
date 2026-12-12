-- プロジェクトローカルの Neovim 設定 (exrc)
-- 有効化するにはユーザー設定で `vim.o.exrc = true` が必要。
-- 初回読み込み時に :trust で信頼済みにすること。

-- ========================================
-- LSP/gdscript (Godot 4 エディタ内蔵の LSP に TCP で接続する)
-- Godot エディタ (または `godot --headless --editor --path godot`) を
-- 起動しておく必要がある。
-- ポートは エディタ設定 > Network > Language Server > Remote Port (既定 6005)
-- ========================================
local port = tonumber(os.getenv("GDScript_Port") or "6005")

vim.lsp.config("gdscript", {
  cmd = vim.lsp.rpc.connect("127.0.0.1", port),
  filetypes = { "gd", "gdscript", "gdscript3" },
  root_markers = { "project.godot", ".git" },
  on_attach = function(client, bufnr)
    vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
    vim.lsp.completion.enable(true, client.id, bufnr, {
      autotrigger = true,
    })
  end,
})
vim.lsp.enable("gdscript")

-- ========================================
-- conform.nvim/gdformat (devShell の gdtoolkit_4 に含まれる)
-- ========================================
local ok, conform = pcall(require, "conform")
if ok then
  conform.formatters_by_ft.gdscript = { "gdformat" }
end
