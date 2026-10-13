-- div-environments.lua
--
-- Convertit les fenced divs Pandoc :
--   ::: {.souslecapot}
--   ...
--   :::
-- en paragraphes utilisant un style Word personnalisé (défini dans
-- reference.docx), avec une étiquette de titre injectée en première ligne.
--
-- N'agit que pour une sortie docx ; laisse les divs intacts pour les
-- autres formats.

local BOXES = {
  souslecapot = { style = "Encadre Bleu",      label = "SOUS LE CAPOT" },
  erreur      = { style = "Encadre Ambre",     label = "ERREUR FRÉQUENTE" },
  attention   = { style = "Encadre Rouge",     label = "MAUVAISE PRATIQUE" },
  important   = { style = "Encadre Important", label = "IMPORTANT" },
  resume      = { style = "Encadre Vert",      label = "À RETENIR" },
  projet      = { style = "Encadre Violet",    label = "PROJET" },
}

function Div(el)
  if not FORMAT:match("docx") then
    return el
  end

  for cls, def in pairs(BOXES) do
    if el.classes:includes(cls) then
      el.attributes["custom-style"] = def.style

      local label_span = pandoc.Span(
        { pandoc.Str(def.label) },
        pandoc.Attr("", {}, { ["custom-style"] = "Etiquette " .. def.style })
      )
      table.insert(el.content, 1, pandoc.Para({ label_span }))

      return el
    end
  end

  return el
end
