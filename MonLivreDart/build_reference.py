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
