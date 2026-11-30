local M = {}

M.url = "https://github.com/barrettruth/canola.nvim"

-- Unified with nvim-tree and Miller/NVPreview: directories use `c.secondary`
-- (blue), symlinks use `c.cyan`, link targets are muted, broken links are red.

---@type arrowlake.HighlightsFn
---@param c arrowlake.ColorScheme
function M.get(c)
  -- stylua: ignore
  return {
    CanolaDir                    = { fg = c.secondary },
    CanolaDirIcon                = { fg = c.secondary },
    CanolaDirHidden              = { fg = c.foregrounds.muted },
    CanolaFile                   = { fg = c.foregrounds.normal },
    CanolaFileHidden             = { fg = c.foregrounds.muted },
    CanolaHidden                 = { fg = c.foregrounds.muted },
    CanolaEmpty                  = { fg = c.foregrounds.muted },
    CanolaLink                   = { fg = c.cyan },
    CanolaLinkHidden             = { fg = c.foregrounds.muted },
    CanolaLinkArrow              = { fg = c.foregrounds.muted },
    CanolaLinkArrowHidden        = { fg = c.foregrounds.muted },
    CanolaLinkPath               = { fg = c.foregrounds.muted },
    CanolaLinkPathHidden         = { fg = c.foregrounds.muted },
    CanolaLinkTarget             = { fg = c.foregrounds.muted },
    CanolaLinkTargetHidden       = { fg = c.foregrounds.muted },
    CanolaOrphanLink             = { fg = c.red, bold = true },
    CanolaOrphanLinkHidden       = { fg = c.red },
    CanolaOrphanLinkTarget       = { fg = c.red, underline = true },
    CanolaOrphanLinkTargetHidden = { fg = c.red, underline = true },
    CanolaExecutable             = { fg = c.green },
    CanolaExecutableHidden       = { fg = c.foregrounds.muted },
    CanolaSocket                 = { fg = c.magenta },
    CanolaSocketHidden           = { fg = c.foregrounds.muted },
    CanolaCreate                 = { fg = c.git.add },
    CanolaDelete                 = { fg = c.git.delete },
    CanolaMove                   = { fg = c.git.change },
    CanolaCopy                   = { fg = c.blue },
    CanolaChange                 = { fg = c.orange },
    CanolaRestore                = { fg = c.cyan },
    CanolaPurge                  = { fg = c.red, bold = true },
    CanolaTrash                  = { fg = c.red },
    CanolaTrashSourcePath        = { fg = c.foregrounds.muted },
  }
end

return M
