return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      on_highlights = function(hl)
        hl.String = { italic = true, fg = "#67CC21" }
        hl.Type = { bold = true, fg = "#FB5245" }
        hl["@operator"] = { italic = true, fg = "#FFFF47" }
        -- lsp
        hl["@lsp.type.macro.cpp"] = { italic = true, fg = "#8EC07C" }
        hl["@lsp.type.variable.cpp"] = { italic = true, fg = "#8BE9FD" }
        hl["@lsp.type.property.cpp"] = { italic = true, fg = "#FF7EFA" }
        hl["@lsp.type.namespace.cpp"] = { bold = true, fg = "#C8D3F5" }
        hl["@lsp.typemod.class.fileScope.cpp"] = { fg = "#FB5245" }
        hl["@lsp.typemod.enumMember.defaultLibrary.cpp"] = { fg = "#FF966C" }
        -- keywords
        hl["@keyword.type.cpp"] = { fg = "#8EC07C" }
        hl["@keyword.return.cpp"] = { bold = true, fg = "#FDEC70" }
        hl["@keyword.import.cpp"] = { bold = true, fg = "#859CFF" }
        hl["@keyword.directive.cpp"] = { italic = true, fg = "#93A4FD" }
        hl["@keyword.modifier.cpp"] = { italic = true, fg = "#D8FF66" }
        -- others
        hl["@punctuation.delimiter.cpp"] = { bold = true, fg = "#CC9BFF" }
        hl["@punctuation.bracket.cpp"] = { italic = true, fg = "#D3869B" }
        hl["@variable.builtin.cpp"] = { bold = true, fg = "#FF757F" }
        hl["@variable.cpp"] = { bold = true, fg = "#8BE9FD" }
        hl["@type.builtin.cpp"] = { fg = "#FB5245" }
        -- slang
        hl["@lsp.type.variable.slang"] = { italic = true, fg = "#8BE9FD" }
        -- glsl
        hl["@variable.glsl"] = { italic = true, fg = "#8BE9FD" }
        hl["@property.glsl"] = { italic = true, fg = "#FF7EFA" }
        -- go
        hl["@keyword.import.go"] = { fg = "#8EC07C" }
        hl["@variable.go"] = { italic = true, fg = "#8BE9FD" }
        hl["@module.go"] = { bold = true, fg = "#FDEC70" }
        hl["@type.builtin.go"] = { bold = true, fg = "#FB5245" }
        hl["@variable.member.go"] = { bold = true, italic = true, fg = "#FF7EFA" }
        hl["@property.go"] = { bold = true, italic = true, fg = "#FF7EFA" }
        hl["@character.printf"] = { bold = true, italic = true, fg = "#93A4FD" }
        hl["@punctuation.bracket.go"] = { italic = true, fg = "#D3869B" }
      end,
    },
  },
}
