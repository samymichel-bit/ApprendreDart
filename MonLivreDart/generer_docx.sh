#!/usr/bin/env bash
# =============================================================================
# generer_docx.sh
#
# Convertit cours_dart_complet.md en un document Word (.docx) stylé :
# page de couverture, page de mentions légales, sommaire natif Word, titres
# colorés, 6 blocs pédagogiques (encadrés), code mis en valeur, tableaux
# avec en-tête teinté : le tout modifiable directement dans Word.
#
# C'est la suite logique de l'ancien generer_pdf.sh : au lieu de produire
# un PDF figé (LaTeX/XeLaTeX, pénible à corriger à la main), ce script
# produit un .docx que tu peux ouvrir, relire, corriger et mettre en forme
# librement dans Word : puis exporter toi-même proprement en PDF
# (Word : Fichier > Exporter > Créer un PDF, ou LibreOffice : Fichier >
# Exporter au format PDF) une fois le contenu validé.
#
# UTILISATION
#   1. Place ce script dans le même dossier que cours_dart_complet.md
#   2. ./generer_docx.sh                 -> génère Apprendre-Dart.docx
#   3. ./generer_docx.sh --pdf           -> génère aussi un PDF d'aperçu rapide
#   4. ./generer_docx.sh --reset-style   -> régénère reference.docx (styles
#                                            Word) à partir de zéro
#
# STYLES PERSISTANTS
#   reference.docx est le gabarit de styles Word (couleurs, polices,
#   encadrés). Il n'est généré qu'UNE SEULE FOIS : tu peux ensuite l'ouvrir
#   dans Word et modifier ses styles (Accueil > volet Styles) : tes
#   changements seront réutilisés à chaque régénération du document, tant
#   que tu ne relances pas avec --reset-style.
#
# ATTENTION
#   Apprendre-Dart.docx, lui, est régénéré à CHAQUE exécution à partir du
#   Markdown (comme l'était le PDF). Si tu as retouché ce fichier
#   directement dans Word, une sauvegarde horodatée est créée avant
#   d'écraser l'ancienne version, mais tes retouches ne seront pas
#   fusionnées automatiquement dans la nouvelle génération.
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

MD_FILE="cours_dart_complet.md"
REF_DOCX="reference.docx"
FILTER_FILE="filters/div-environments.lua"
REF_BUILDER="build_reference.py"
BUILD_FILE="_build.md"
OUTPUT="Apprendre-Dart.docx"

# --- Métadonnées du livre (modifie librement ces valeurs) -------------------
TITLE="APPRENDRE DART"
SUBTITLE="Cours complet et pratique : du premier programme aux projets réels"
AUTHOR="HackSam"
VERSION="1.0"
ANNEE="2026"
TAGLINE="Un manuel progressif pour apprendre Dart 3, comprendre ce qui se passe sous le capot, et écrire du code prêt pour de vrais projets."
COPYRIGHT_HOLDER="HackSam"
MENTION_LEGALE="Le contenu de ce livre est destiné à l'apprentissage et à l'éducation. Toute reproduction à des fins commerciales sans autorisation préalable de l'auteur est interdite. Les noms de marques, langages et outils cités (Dart, Flutter, VS Code, et autres) appartiennent à leurs détenteurs respectifs et sont mentionnés à titre purement descriptif."

# --- Options en ligne de commande --------------------------------------------
WANT_PDF=0
RESET_STYLE=0
for arg in "$@"; do
  case "$arg" in
    --pdf) WANT_PDF=1 ;;
    --reset-style) RESET_STYLE=1 ;;
    *) echo "Option inconnue : $arg (options valides : --pdf, --reset-style)"; exit 1 ;;
  esac
done

# --- Petites aides d'affichage ----------------------------------------------
c_reset="\033[0m"; c_bold="\033[1m"; c_green="\033[32m"; c_yellow="\033[33m"; c_red="\033[31m"; c_blue="\033[34m"
step()  { printf "\n${c_bold}${c_blue}==> %s${c_reset}\n" "$1"; }
ok()    { printf "${c_green}    OK${c_reset} : %s\n" "$1"; }
warn()  { printf "${c_yellow}    ATTENTION${c_reset} : %s\n" "$1"; }
fail()  { printf "${c_red}    ERREUR${c_reset} : %s\n" "$1"; }

step "Vérification du fichier source"
if [ ! -f "$MD_FILE" ]; then
  fail "« $MD_FILE » est introuvable dans ce dossier ($SCRIPT_DIR)."
  echo "    Place le fichier Markdown du cours à côté de ce script, puis relance-le."
  exit 1
fi
ok "$MD_FILE trouvé ($(wc -l < "$MD_FILE") lignes)."

# =============================================================================
# 1. Détection du système et installation des dépendances
#    (uniquement pandoc + python3 + zip/unzip : plus besoin de LaTeX/XeLaTeX)
# =============================================================================
step "Détection du système d'exploitation"

OS_FAMILY=""
if [ "$(uname -s)" = "Darwin" ]; then
  OS_FAMILY="macos"
elif command -v apt-get >/dev/null 2>&1; then
  OS_FAMILY="debian"
elif command -v dnf >/dev/null 2>&1; then
  OS_FAMILY="fedora"
elif command -v pacman >/dev/null 2>&1; then
  OS_FAMILY="arch"
fi

if [ -z "$OS_FAMILY" ]; then
  warn "Système non reconnu automatiquement (ni apt, ni dnf, ni pacman, ni macOS)."
  warn "Installe manuellement : pandoc et python3, puis relance ce script."
else
  ok "Système détecté : $OS_FAMILY"
fi

SUDO=""
if [ "$(id -u)" != "0" ]; then
  if command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
  fi
fi

NEED_PANDOC=0
NEED_PYTHON=0
command -v pandoc  >/dev/null 2>&1 || NEED_PANDOC=1
command -v python3 >/dev/null 2>&1 || NEED_PYTHON=1

if [ "$NEED_PANDOC" = "1" ] || [ "$NEED_PYTHON" = "1" ]; then
  step "Installation des outils manquants"
  case "$OS_FAMILY" in
    debian)
      $SUDO apt-get update -y
      $SUDO apt-get install -y pandoc python3
      ;;
    fedora)
      $SUDO dnf install -y pandoc python3
      ;;
    arch)
      $SUDO pacman -Sy --needed --noconfirm pandoc python
      ;;
    macos)
      if ! command -v brew >/dev/null 2>&1; then
        fail "Homebrew n'est pas installé. Installe-le depuis https://brew.sh puis relance ce script."
        exit 1
      fi
      brew update
      brew install pandoc python3 || true
      ;;
    *)
      ;;
  esac
else
  ok "pandoc et python3 sont déjà installés."
fi

command -v pandoc  >/dev/null 2>&1 || { fail "pandoc reste introuvable après installation. Installe-le manuellement puis relance ce script."; exit 1; }
command -v python3 >/dev/null 2>&1 || { fail "python3 reste introuvable après installation. Installe-le manuellement puis relance ce script."; exit 1; }
ok "pandoc  : $(pandoc --version | head -1)"
ok "python3 : $(python3 --version)"

if [ "$WANT_PDF" = "1" ] && ! command -v soffice >/dev/null 2>&1 && ! command -v libreoffice >/dev/null 2>&1; then
  warn "--pdf demandé mais LibreOffice (soffice) est introuvable : l'aperçu PDF sera ignoré."
  warn "Installe LibreOffice (ex. : apt-get install libreoffice) pour activer --pdf, ou exporte le PDF toi-même depuis Word."
  WANT_PDF=0
fi

# =============================================================================
# 2. Écriture des fichiers de mise en page (filtre Lua, générateur de styles)
#    Régénérés à chaque exécution pour rester synchronisés avec ce script.
# =============================================================================
step "Préparation des fichiers de mise en page"
mkdir -p filters

cat > "$FILTER_FILE" << 'PANDOC_ASSET_EOF'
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
PANDOC_ASSET_EOF

cat > "$REF_BUILDER" << 'PANDOC_ASSET_EOF'
#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_reference.py - construit reference.docx (gabarit de styles Word)
à partir du reference.docx par défaut de Pandoc, en y injectant la charte
graphique du livre (couleurs, titres, blocs pédagogiques, code, tableaux).

Usage: python3 build_reference.py <chemin_de_sortie.docx>
"""
import re
import shutil
import subprocess
import sys
import zipfile
import os

OUT = sys.argv[1] if len(sys.argv) > 1 else "reference.docx"

# --- Palette (identique à l'ancienne version LaTeX du script) --------------
BLUE        = "1F3864"
INK         = "2B2B2B"
GRAY        = "6E6E6E"
GRAY_LIGHT  = "E8EAF0"
AMBER       = "9A6400"
AMBER_BG    = "FBF3E3"
RED         = "8C2F2F"
RED_BG      = "FAEDEC"
GREEN       = "2E5E4E"
GREEN_BG    = "EAF3EF"
PURPLE      = "4B3A66"
PURPLE_BG   = "F1EEF6"
BLUE_BG     = "EAF0F9"
CODE_BG     = "F5F6F8"

CALLOUTS = [
    ("souslecapot", "Encadre Bleu",      "SOUS LE CAPOT",      BLUE,   BLUE_BG),
    ("erreur",      "Encadre Ambre",     "ERREUR FRÉQUENTE",   AMBER,  AMBER_BG),
    ("attention",   "Encadre Rouge",     "MAUVAISE PRATIQUE",  RED,    RED_BG),
    ("important",   "Encadre Important", "IMPORTANT",          BLUE,   GRAY_LIGHT),
    ("resume",      "Encadre Vert",      "À RETENIR",          GREEN,  GREEN_BG),
    ("projet",      "Encadre Violet",    "PROJET",             PURPLE, PURPLE_BG),
]

def style_block_re(style_id):
    return re.compile(r'<w:style [^>]*w:styleId="%s"[^>]*>.*?</w:style>' % re.escape(style_id), re.S)

def replace_style(xml, style_id, new_block):
    pattern = style_block_re(style_id)
    if not pattern.search(xml):
        raise RuntimeError(f"Style introuvable dans reference.docx : {style_id}")
    return pattern.sub(lambda _m: new_block, xml, count=1)

def append_styles(xml, blocks):
    return xml.replace("</w:styles>", "".join(blocks) + "</w:styles>")

def main():
    work = "_refbuild_tmp"
    if os.path.isdir(work):
        shutil.rmtree(work)
    os.makedirs(work)

    default_ref = os.path.join(work, "default.docx")
    with open(default_ref, "wb") as f:
        subprocess.run(["pandoc", "--print-default-data-file", "reference.docx"],
                        check=True, stdout=f)

    unpacked = os.path.join(work, "unpacked")
    os.makedirs(unpacked)
    with zipfile.ZipFile(default_ref) as z:
        z.extractall(unpacked)

    styles_path = os.path.join(unpacked, "word", "styles.xml")
    with open(styles_path, encoding="utf-8") as f:
        xml = f.read()

    # --- Page de couverture -----------------------------------------------
    xml = replace_style(xml, "Title", f'''<w:style w:type="paragraph" w:styleId="Title">
    <w:name w:val="Title" /><w:basedOn w:val="Normal" /><w:next w:val="BodyText" /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:spacing w:before="480" w:after="200" /><w:jc w:val="center" /></w:pPr>
    <w:rPr><w:rFonts w:asciiTheme="majorHAnsi" w:eastAsiaTheme="majorEastAsia" w:hAnsiTheme="majorHAnsi" w:cstheme="majorBidi" />
      <w:b /><w:bCs /><w:color w:val="{BLUE}" /><w:spacing w:val="6" /><w:sz w:val="76" /><w:szCs w:val="76" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Subtitle", f'''<w:style w:type="paragraph" w:styleId="Subtitle">
    <w:name w:val="Subtitle" /><w:basedOn w:val="Title" /><w:next w:val="BodyText" /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:spacing w:before="0" w:after="480" /><w:jc w:val="center" /></w:pPr>
    <w:rPr><w:b w:val="0" /><w:i /><w:color w:val="{GRAY}" /><w:sz w:val="30" /><w:szCs w:val="30" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Author", f'''<w:style w:type="paragraph" w:customStyle="1" w:styleId="Author">
    <w:name w:val="Author" /><w:next w:val="BodyText" /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:spacing w:before="600" w:after="0" /><w:jc w:val="center" /></w:pPr>
    <w:rPr><w:rFonts w:asciiTheme="majorHAnsi" w:hAnsiTheme="majorHAnsi" /><w:b /><w:color w:val="{INK}" />
      <w:sz w:val="28" /><w:szCs w:val="28" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Date", f'''<w:style w:type="paragraph" w:styleId="Date">
    <w:name w:val="Date" /><w:next w:val="BodyText" /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:spacing w:before="80" w:after="480" /><w:jc w:val="center" /></w:pPr>
    <w:rPr><w:color w:val="{GRAY}" /><w:sz w:val="20" /><w:szCs w:val="20" /></w:rPr>
  </w:style>''')

    # --- Titres (Partie / Chapitre / Section / Sous-section) ---------------
    xml = replace_style(xml, "Heading1", f'''<w:style w:type="paragraph" w:styleId="Heading1">
    <w:name w:val="Heading 1" /><w:basedOn w:val="Normal" /><w:next w:val="BodyText" /><w:uiPriority w:val="9" /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:pageBreakBefore /><w:spacing w:before="0" w:after="240" /><w:outlineLvl w:val="0" /></w:pPr>
    <w:rPr><w:rFonts w:asciiTheme="majorHAnsi" w:eastAsiaTheme="majorEastAsia" w:hAnsiTheme="majorHAnsi" w:cstheme="majorBidi" />
      <w:b /><w:bCs /><w:color w:val="{BLUE}" /><w:sz w:val="44" /><w:szCs w:val="44" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Heading2", f'''<w:style w:type="paragraph" w:styleId="Heading2">
    <w:name w:val="Heading 2" /><w:basedOn w:val="Normal" /><w:next w:val="BodyText" /><w:uiPriority w:val="9" /><w:unhideWhenUsed /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:pageBreakBefore /><w:spacing w:before="0" w:after="200" /><w:outlineLvl w:val="1" /></w:pPr>
    <w:rPr><w:rFonts w:asciiTheme="majorHAnsi" w:eastAsiaTheme="majorEastAsia" w:hAnsiTheme="majorHAnsi" w:cstheme="majorBidi" />
      <w:b /><w:bCs /><w:color w:val="{BLUE}" /><w:sz w:val="36" /><w:szCs w:val="36" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Heading3", f'''<w:style w:type="paragraph" w:styleId="Heading3">
    <w:name w:val="Heading 3" /><w:basedOn w:val="Normal" /><w:next w:val="BodyText" /><w:uiPriority w:val="9" /><w:unhideWhenUsed /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:spacing w:before="320" w:after="120" /><w:outlineLvl w:val="2" /></w:pPr>
    <w:rPr><w:rFonts w:asciiTheme="majorHAnsi" w:eastAsiaTheme="majorEastAsia" w:hAnsiTheme="majorHAnsi" w:cstheme="majorBidi" />
      <w:b /><w:bCs /><w:color w:val="{BLUE}" /><w:sz w:val="28" /><w:szCs w:val="28" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Heading4", f'''<w:style w:type="paragraph" w:styleId="Heading4">
    <w:name w:val="Heading 4" /><w:basedOn w:val="Normal" /><w:next w:val="BodyText" /><w:uiPriority w:val="9" /><w:unhideWhenUsed /><w:qFormat />
    <w:pPr><w:keepNext /><w:keepLines /><w:spacing w:before="260" w:after="100" /><w:outlineLvl w:val="3" /></w:pPr>
    <w:rPr><w:rFonts w:asciiTheme="majorHAnsi" w:eastAsiaTheme="majorEastAsia" w:hAnsiTheme="majorHAnsi" w:cstheme="majorBidi" />
      <w:b /><w:bCs /><w:color w:val="{INK}" /><w:sz w:val="24" /><w:szCs w:val="24" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "TOCHeading", f'''<w:style w:type="paragraph" w:styleId="TOCHeading">
    <w:name w:val="TOC Heading" /><w:basedOn w:val="Heading1" /><w:next w:val="Normal" /><w:uiPriority w:val="39" /><w:unhideWhenUsed /><w:qFormat />
    <w:pPr><w:pageBreakBefore /><w:outlineLvl w:val="9" /></w:pPr>
    <w:rPr><w:color w:val="{BLUE}" /></w:rPr>
  </w:style>''')

    xml = replace_style(xml, "Hyperlink", f'''<w:style w:type="character" w:styleId="Hyperlink">
    <w:name w:val="Hyperlink" /><w:basedOn w:val="DefaultParagraphFont" />
    <w:rPr><w:color w:val="{BLUE}" /><w:u w:val="single" /></w:rPr>
  </w:style>''')

    # --- Code source ---------------------------------------------------------
    source_code = f'''<w:style w:type="paragraph" w:customStyle="1" w:styleId="SourceCode">
    <w:name w:val="Source Code" /><w:basedOn w:val="Normal" /><w:link w:val="VerbatimChar" />
    <w:pPr><w:shd w:val="clear" w:fill="{CODE_BG}" /><w:spacing w:before="120" w:after="120" />
      <w:ind w:left="170" w:right="80" /><w:wordWrap w:val="off" /></w:pPr>
    <w:rPr><w:rFonts w:ascii="Consolas" w:hAnsi="Consolas" w:cs="Consolas" /><w:sz w:val="19" /><w:szCs w:val="19" /></w:rPr>
  </w:style>'''

    verbatim_char = f'''<w:style w:type="character" w:customStyle="1" w:styleId="VerbatimChar">
    <w:name w:val="Verbatim Char" /><w:basedOn w:val="DefaultParagraphFont" />
    <w:rPr><w:rFonts w:ascii="Consolas" w:hAnsi="Consolas" w:cs="Consolas" /><w:sz w:val="19" /><w:szCs w:val="19" /></w:rPr>
  </w:style>'''

    # --- Tagline / page de garde et mentions légales --------------------------
    tagline_style = f'''<w:style w:type="paragraph" w:customStyle="1" w:styleId="Tagline">
    <w:name w:val="Tagline" />
    <w:pPr><w:spacing w:before="0" w:after="0" /><w:jc w:val="center" /><w:ind w:left="1400" w:right="1400" /></w:pPr>
    <w:rPr><w:i /><w:color w:val="{INK}" /><w:sz w:val="21" /><w:szCs w:val="21" /></w:rPr>
  </w:style>'''

    copyright_style = f'''<w:style w:type="paragraph" w:customStyle="1" w:styleId="MentionsLegales">
    <w:name w:val="Mentions Legales" />
    <w:pPr><w:spacing w:before="0" w:after="160" /><w:jc w:val="center" /><w:ind w:left="900" w:right="900" /></w:pPr>
    <w:rPr><w:color w:val="{GRAY}" /><w:sz w:val="18" /><w:szCs w:val="18" /></w:rPr>
  </w:style>'''

    # --- 6 blocs pédagogiques (style paragraphe + style caractère étiquette) -
    box_blocks = []
    for cls, style_name, label, frame, bg in CALLOUTS:
        style_id = style_name.replace(" ", "")
        label_id = "Etiquette" + style_id
        box_blocks.append(f'''<w:style w:type="paragraph" w:customStyle="1" w:styleId="{style_id}">
    <w:name w:val="{style_name}" /><w:basedOn w:val="BodyText" />
    <w:pPr><w:shd w:val="clear" w:fill="{bg}" />
      <w:pBdr><w:left w:val="single" w:sz="24" w:space="10" w:color="{frame}" /></w:pBdr>
      <w:spacing w:before="200" w:after="200" w:line="264" w:lineRule="auto" />
      <w:contextualSpacing /><w:ind w:left="220" w:right="140" /></w:pPr>
  </w:style>''')
        box_blocks.append(f'''<w:style w:type="character" w:customStyle="1" w:styleId="{label_id}">
    <w:name w:val="Etiquette {style_name}" />
    <w:rPr><w:b /><w:caps /><w:color w:val="{frame}" /><w:sz w:val="18" /><w:szCs w:val="18" /><w:spacing w:val="6" /></w:rPr>
  </w:style>''')

    xml = append_styles(xml, [source_code, verbatim_char, tagline_style, copyright_style] + box_blocks)

    # --- Tableaux : ligne d'en-tête teintée -----------------------------------
    xml = replace_style(xml, "Table", f'''<w:style w:type="table" w:default="1" w:styleId="Table">
    <w:name w:val="Table" /><w:basedOn w:val="TableNormal" /><w:semiHidden /><w:unhideWhenUsed /><w:qFormat />
    <w:tblPr>
      <w:tblInd w:w="0" w:type="dxa" />
      <w:tblBorders>
        <w:top w:val="single" w:sz="4" w:color="{GRAY}" /><w:bottom w:val="single" w:sz="4" w:color="{GRAY}" />
        <w:insideH w:val="single" w:sz="4" w:color="D9D9D9" />
      </w:tblBorders>
      <w:tblCellMar><w:top w:w="60" w:type="dxa" /><w:left w:w="120" w:type="dxa" /><w:bottom w:w="60" w:type="dxa" /><w:right w:w="120" w:type="dxa" /></w:tblCellMar>
    </w:tblPr>
    <w:tblStylePr w:type="firstRow">
      <w:tblPr><w:jc w:val="left"/><w:tblInd w:w="0" w:type="dxa"/></w:tblPr>
      <w:trPr><w:jc w:val="left"/></w:trPr>
      <w:tcPr><w:vAlign w:val="bottom"/><w:shd w:val="clear" w:fill="{BLUE_BG}" />
        <w:tcBorders><w:bottom w:val="single" w:sz="8" w:color="{BLUE}" /></w:tcBorders></w:tcPr>
      <w:rPr><w:b/><w:color w:val="{BLUE}"/></w:rPr>
    </w:tblStylePr>
  </w:style>''')

    with open(styles_path, "w", encoding="utf-8") as f:
        f.write(xml)

    out_abs = os.path.abspath(OUT)
    if os.path.exists(out_abs):
        os.remove(out_abs)

    # Repaquetage en pur Python (aucune dépendance à la commande zip) :
    # [Content_Types].xml doit être la première entrée de l'archive.
    all_files = []
    for root, _dirs, files in os.walk(unpacked):
        for name in files:
            full = os.path.join(root, name)
            rel = os.path.relpath(full, unpacked)
            all_files.append(rel.replace(os.sep, "/"))
    all_files.sort(key=lambda p: (p != "[Content_Types].xml", p))

    with zipfile.ZipFile(out_abs, "w", zipfile.ZIP_DEFLATED) as zf:
        for rel in all_files:
            zf.write(os.path.join(unpacked, rel), rel)

    shutil.rmtree(work)
    print(f"reference.docx généré : {out_abs}")

if __name__ == "__main__":
    main()
PANDOC_ASSET_EOF

ok "filtre Lua et générateur de styles écrits."

# =============================================================================
# 3. Gabarit de styles Word (reference.docx) : généré UNE SEULE FOIS
# =============================================================================
if [ "$RESET_STYLE" = "1" ] && [ -f "$REF_DOCX" ]; then
  step "Réinitialisation du gabarit de styles (--reset-style)"
  rm -f "$REF_DOCX"
fi

if [ ! -f "$REF_DOCX" ]; then
  step "Génération du gabarit de styles Word (reference.docx)"
  python3 "$REF_BUILDER" "$REF_DOCX"
  ok "$REF_DOCX créé. Tu peux l'ouvrir dans Word pour ajuster couleurs/polices :"
  echo "    tes changements seront conservés tant que tu ne relances pas avec --reset-style."
else
  ok "$REF_DOCX existe déjà (styles personnalisés conservés)."
fi

# =============================================================================
# 4. Assemblage du document (page de garde + mentions légales + sommaire +
#    contenu du cours) puis conversion en .docx
# =============================================================================
step "Assemblage du document"

DATE_LIGNE="${ANNEE} - Version ${VERSION}"

cat > "$BUILD_FILE" << EOF
---
title: "${TITLE}"
subtitle: "${SUBTITLE}"
author: "${AUTHOR}"
date: "${DATE_LIGNE}"
lang: fr-FR
---

::: {custom-style="Tagline"}
${TAGLINE}
:::

\`\`\`{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
\`\`\`

::: {custom-style="Mentions Legales"}
© ${ANNEE} ${COPYRIGHT_HOLDER}. Tous droits réservés.
:::

::: {custom-style="Mentions Legales"}
${MENTION_LEGALE}
:::

::: {custom-style="Mentions Legales"}
Version ${VERSION} : ${ANNEE}.
:::

\`\`\`{=openxml}
<w:p><w:r><w:br w:type="page"/></w:r></w:p>
\`\`\`

\`\`\`{=openxml}
<w:sdt><w:sdtPr><w:docPartObj><w:docPartGallery w:val="Table of Contents" /><w:docPartUnique /></w:docPartObj></w:sdtPr><w:sdtContent><w:p><w:pPr><w:pStyle w:val="TOCHeading" /></w:pPr><w:r><w:t xml:space="preserve">Sommaire</w:t></w:r></w:p><w:p><w:r><w:fldChar w:fldCharType="begin" w:dirty="true" /><w:instrText xml:space="preserve">TOC \\o "1-3" \\h \\z \\u</w:instrText><w:fldChar w:fldCharType="separate" /><w:fldChar w:fldCharType="end" /></w:r></w:p></w:sdtContent></w:sdt>
\`\`\`

EOF
cat "$MD_FILE" >> "$BUILD_FILE"
ok "Document assemblé (page de garde + mentions légales + sommaire + $MD_FILE)."

step "Conversion en document Word"

if [ -f "$OUTPUT" ]; then
  BACKUP="${OUTPUT%.docx}.bak-$(date +%Y%m%d-%H%M%S).docx"
  cp "$OUTPUT" "$BACKUP"
  warn "Une version précédente existait : sauvegardée sous $BACKUP"
  echo "    (si tu avais retouché $OUTPUT à la main dans Word, tes changements sont"
  echo "     dans la sauvegarde, pas fusionnés automatiquement dans la nouvelle version.)"
fi

if pandoc "$BUILD_FILE" \
    --reference-doc="$REF_DOCX" \
    --lua-filter="$FILTER_FILE" \
    -o "$OUTPUT" 2> "_pandoc_error.log"; then
  rm -f "_pandoc_error.log" "$BUILD_FILE"
else
  fail "La génération du document a échoué. Détail de l'erreur :"
  cat "_pandoc_error.log"
  exit 1
fi

step "Document Word généré avec succès"
ls -lh "$OUTPUT"
ok "Fichier final : $SCRIPT_DIR/$OUTPUT"
echo "    Le sommaire est un champ Word natif : si besoin, clic droit dessus >"
echo "    « Mettre à jour les champs » pour le peupler/rafraîchir."

# --- Aperçu PDF optionnel (--pdf) --------------------------------------------
if [ "$WANT_PDF" = "1" ]; then
  step "Génération d'un aperçu PDF (--pdf)"
  SOFFICE_BIN="soffice"
  command -v soffice >/dev/null 2>&1 || SOFFICE_BIN="libreoffice"
  if "$SOFFICE_BIN" --headless --convert-to pdf "$OUTPUT" >/dev/null 2>&1; then
    ok "Aperçu PDF généré : $SCRIPT_DIR/${OUTPUT%.docx}.pdf"
    echo "    Ceci est un aperçu rapide. Pour l'export final, relis/corrige d'abord"
    echo "    $OUTPUT dans Word, puis exporte proprement en PDF depuis Word."
  else
    warn "La conversion PDF a échoué ; ouvre simplement $OUTPUT dans Word ou LibreOffice."
  fi
fi

# --- Ouverture automatique, si un outil est disponible -----------------------
if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "$OUTPUT" >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
  open "$OUTPUT" >/dev/null 2>&1 &
fi

printf "\n${c_bold}${c_green}Terminé.${c_reset} Ouvre %s pour relire et mettre en forme.\n" "$OUTPUT"
printf "Une fois validé : Word > Fichier > Exporter > Créer un PDF/XPS, pour l'export final.\n"
printf "Pour régénérer après avoir modifié %s, relance simplement ce script.\n" "$MD_FILE"
