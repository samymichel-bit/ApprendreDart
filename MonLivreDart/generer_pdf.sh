#!/usr/bin/env bash
# =============================================================================
# generer_pdf.sh
#
# Script tout-en-un : installe les outils nécessaires (Pandoc, XeLaTeX,
# paquets LaTeX, polices) puis convertit cours_dart_complet.md en un PDF
# premium (couverture, page de copyright, sommaire, blocs pédagogiques
# colorés, en-têtes/pieds de page, typographie soignée).
#
# UTILISATION
#   1. Place ce script dans le même dossier que cours_dart_complet.md
#   2. ./generer_pdf.sh
#   3. Le PDF final s'appelle Apprendre-Dart.pdf, dans ce même dossier.
#
# Le script est idempotent : le relancer ne réinstalle rien d'inutile et
# régénère simplement le PDF à partir du Markdown.
#
# Systèmes pris en charge pour l'installation automatique :
#   - Debian / Ubuntu / WSL Ubuntu (apt-get)
#   - Fedora / RHEL (dnf)
#   - Arch / Manjaro (pacman)
#   - macOS (Homebrew)
# Sur un autre système, le script explique quoi installer manuellement puis
# continue (il ne s'arrête que si pandoc/xelatex restent introuvables).
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

MD_FILE="cours_dart_complet.md"
META_FILE="metadata.yaml"
TEMPLATE_FILE="template.tex"
PREAMBLE_FILE="preamble.tex"
FILTER_FILE="filters/div-environments.lua"
OUTPUT="Apprendre-Dart.pdf"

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
  warn "Installe manuellement : pandoc, une distribution LaTeX avec XeLaTeX"
  warn "(paquets tcolorbox, titlesec, fancyhdr, enumitem, needspace, fontspec),"
  warn "ainsi que les polices DejaVu Sans Mono et Latin Modern. Puis relance ce script."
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
NEED_XELATEX=0
command -v pandoc  >/dev/null 2>&1 || NEED_PANDOC=1
command -v xelatex >/dev/null 2>&1 || NEED_XELATEX=1

if [ "$NEED_PANDOC" = "1" ] || [ "$NEED_XELATEX" = "1" ]; then
  step "Installation des outils manquants (cela peut prendre plusieurs minutes)"
  case "$OS_FAMILY" in
    debian)
      $SUDO apt-get update -y
      $SUDO apt-get install -y \
        pandoc \
        texlive-xetex \
        texlive-latex-extra \
        texlive-fonts-extra \
        texlive-fonts-recommended \
        texlive-plain-generic \
        texlive-pictures \
        fonts-lmodern \
        fonts-dejavu-core \
        fonts-dejavu-extra
      ;;
    fedora)
      $SUDO dnf install -y \
        pandoc \
        texlive-xetex \
        texlive-collection-latexextra \
        texlive-collection-fontsextra \
        texlive-collection-pictures \
        lmodern \
        dejavu-sans-mono-fonts
      ;;
    arch)
      $SUDO pacman -Sy --needed --noconfirm \
        pandoc \
        texlive-core \
        texlive-latexextra \
        texlive-fontsextra \
        texlive-pictures \
        ttf-dejavu \
        ttf-liberation
      ;;
    macos)
      if ! command -v brew >/dev/null 2>&1; then
        fail "Homebrew n'est pas installé. Installe-le depuis https://brew.sh puis relance ce script."
        exit 1
      fi
      brew update
      brew install pandoc || true
      if ! command -v xelatex >/dev/null 2>&1; then
        echo "    Installation de BasicTeX (plus léger que MacTeX complet)..."
        brew install --cask basictex || true
        echo "    Ajout au PATH de cette session..."
        eval "$(/usr/libexec/path_helper)"
        export PATH="/Library/TeX/texbin:$PATH"
        if command -v tlmgr >/dev/null 2>&1; then
          $SUDO tlmgr update --self || true
          $SUDO tlmgr install \
            collection-xetex tcolorbox titlesec fancyhdr enumitem needspace \
            fontspec pgf xcolor etoolbox environ trimspaces tikzfill \
            || warn "Certains paquets tlmgr n'ont pas pu être installés automatiquement."
        fi
      fi
      ;;
    *)
      ;;
  esac
else
  ok "pandoc et xelatex sont déjà installés."
fi

# --- Vérification finale des deux outils essentiels -------------------------
command -v pandoc  >/dev/null 2>&1 || { fail "pandoc reste introuvable après installation. Installe-le manuellement puis relance ce script."; exit 1; }
command -v xelatex >/dev/null 2>&1 || { fail "xelatex reste introuvable après installation. Installe-le manuellement (paquet texlive-xetex / mactex) puis relance ce script."; exit 1; }
ok "pandoc  : $(pandoc --version | head -1)"
ok "xelatex : $(xelatex --version | head -1)"

# --- Vérification des paquets LaTeX requis -----------------------------------
step "Vérification des paquets LaTeX requis"
REQUIRED_STY="tcolorbox titlesec titletoc fancyhdr enumitem needspace xcolor fontspec"
MISSING_STY=""
for pkg in $REQUIRED_STY; do
  if ! kpsewhich "${pkg}.sty" >/dev/null 2>&1; then
    MISSING_STY="$MISSING_STY $pkg"
  fi
done

if [ -n "$MISSING_STY" ]; then
  warn "Paquets LaTeX introuvables :$MISSING_STY"
  if [ "$OS_FAMILY" = "debian" ]; then
    echo "    Tentative de réinstallation via apt (paquets étendus)..."
    $SUDO apt-get install -y texlive-latex-extra texlive-pictures texlive-science || true
  elif command -v tlmgr >/dev/null 2>&1; then
    echo "    Tentative d'installation via tlmgr..."
    $SUDO tlmgr install $MISSING_STY || true
  fi
  STILL_MISSING=""
  for pkg in $MISSING_STY; do
    kpsewhich "${pkg}.sty" >/dev/null 2>&1 || STILL_MISSING="$STILL_MISSING $pkg"
  done
  if [ -n "$STILL_MISSING" ]; then
    fail "Toujours manquants :$STILL_MISSING"
    echo "    Installe-les manuellement (ex. tlmgr install <paquet>) puis relance ce script."
    exit 1
  fi
fi
ok "Tous les paquets LaTeX nécessaires sont disponibles."

# =============================================================================
# 2. Écriture des fichiers de mise en page (métadonnées, template, préambule,
#    filtre Lua) : régénérés à chaque exécution pour rester synchronisés avec
#    ce script.
# =============================================================================
step "Préparation des fichiers de mise en page"
mkdir -p filters

cat > "$META_FILE" << 'PANDOC_ASSET_EOF'
# =============================================================================
# metadata.yaml : métadonnées et variables Pandoc/LaTeX pour la génération du
# PDF « Apprendre Dart ».
#
# Modifie librement les champs marqués [PLACEHOLDER] : ils ne contiennent
# aucune donnée inventée, seulement des valeurs par défaut raisonnables.
# =============================================================================

# --- Identité de l'ouvrage ---------------------------------------------------
title: "APPRENDRE DART"
subtitle: "Cours complet et pratique : du premier programme aux projets réels"
author: "HackSam"                 # [PLACEHOLDER] remplace si besoin
date: "2026"                      # [PLACEHOLDER] année d'édition
version: "1.0"                    # [PLACEHOLDER] version du document
tagline: "Un manuel progressif pour apprendre Dart 3, comprendre ce qui se passe sous le capot, et écrire du code prêt pour de vrais projets."
lang: fr-FR
subject: "Programmation, langage Dart, informatique"
keywords: [Dart, programmation, informatique, Flutter, développement logiciel]

# --- Copyright ----------------------------------------------------------------
copyright-year: "2026"            # [PLACEHOLDER]
copyright-holder: "HackSam"       # [PLACEHOLDER]

# --- Pandoc : sortie et structure ---------------------------------------------
documentclass: book
classoption:
  - openany          # les chapitres n'ont pas besoin de commencer sur une page impaire
toc: true
toc-depth: 3
top-level-division: part
numbersections: true
secnumdepth: 3
lof: false
lot: false
has-frontmatter: true

# --- Mise en page ---------------------------------------------------------------
papersize: a4
geometry:
  - top=2.6cm
  - bottom=2.8cm
  - left=2.6cm
  - right=2.6cm
  - bindingoffset=0.4cm
fontsize: 11pt
linestretch: 1.12

# --- Typographie (XeLaTeX) -------------------------------------------------------
mainfont: "Latin Modern Roman"
sansfont: "Latin Modern Sans"
monofont: "DejaVu Sans Mono"
monofontoptions: "Scale=0.88"

# --- Couleurs et liens ------------------------------------------------------------
colorlinks: true
linkcolor: BookBlue
citecolor: BookBlue
urlcolor: BookBlue
toccolor: BookInk

# --- Code -------------------------------------------------------------------------
highlight-style: tango

# NOTE : le préambule (couleurs, blocs pédagogiques, styles de titres) est
# chargé directement par template.tex via \input{preamble.tex} : pas besoin
# de le répéter ici. La page de couverture et la page de copyright sont
# également intégrées dans template.tex, pour bénéficier de la substitution
# des variables ($title$, $author$, $version$...).

PANDOC_ASSET_EOF

cat > "$TEMPLATE_FILE" << 'PANDOC_ASSET_EOF'
% Options for packages loaded elsewhere
\PassOptionsToPackage{unicode$for(hyperrefoptions)$,$hyperrefoptions$$endfor$}{hyperref}
\PassOptionsToPackage{hyphens}{url}
$if(colorlinks)$
\PassOptionsToPackage{dvipsnames,svgnames,x11names}{xcolor}
$endif$
$if(CJKmainfont)$
\PassOptionsToPackage{space}{xeCJK}
$endif$
%
\documentclass[
$if(fontsize)$
  $fontsize$,
$endif$
$if(papersize)$
  $papersize$paper,
$endif$
$if(beamer)$
  ignorenonframetext,
$if(handout)$
  handout,
$endif$
$if(aspectratio)$
  aspectratio=$aspectratio$,
$endif$
$endif$
$for(classoption)$
  $classoption$$sep$,
$endfor$
]{$documentclass$}
$if(beamer)$
$if(background-image)$
\usebackgroundtemplate{%
  \includegraphics[width=\paperwidth]{$background-image$}%
}
% In beamer background-image does not work well when other images are used, so this is the workaround
\pgfdeclareimage[width=\paperwidth,height=\paperheight]{background}{$background-image$}
\usebackgroundtemplate{\pgfuseimage{background}}
$endif$
\usepackage{pgfpages}
\setbeamertemplate{caption}[numbered]
\setbeamertemplate{caption label separator}{: }
\setbeamercolor{caption name}{fg=normal text.fg}
\beamertemplatenavigationsymbols$if(navigation)$$navigation$$else$empty$endif$
$for(beameroption)$
\setbeameroption{$beameroption$}
$endfor$
% Prevent slide breaks in the middle of a paragraph
\widowpenalties 1 10000
\raggedbottom
$if(section-titles)$
\setbeamertemplate{part page}{
  \centering
  \begin{beamercolorbox}[sep=16pt,center]{part title}
    \usebeamerfont{part title}\insertpart\par
  \end{beamercolorbox}
}
\setbeamertemplate{section page}{
  \centering
  \begin{beamercolorbox}[sep=12pt,center]{part title}
    \usebeamerfont{section title}\insertsection\par
  \end{beamercolorbox}
}
\setbeamertemplate{subsection page}{
  \centering
  \begin{beamercolorbox}[sep=8pt,center]{part title}
    \usebeamerfont{subsection title}\insertsubsection\par
  \end{beamercolorbox}
}
\AtBeginPart{
  \frame{\partpage}
}
\AtBeginSection{
  \ifbibliography
  \else
    \frame{\sectionpage}
  \fi
}
\AtBeginSubsection{
  \frame{\subsectionpage}
}
$endif$
$endif$
$if(beamerarticle)$
\usepackage{beamerarticle} % needs to be loaded first
$endif$
\usepackage{amsmath,amssymb}
$if(linestretch)$
\usepackage{setspace}
$endif$
\usepackage{iftex}
\ifPDFTeX
  \usepackage[$if(fontenc)$$fontenc$$else$T1$endif$]{fontenc}
  \usepackage[utf8]{inputenc}
  \usepackage{textcomp} % provide euro and other symbols
\else % if luatex or xetex
$if(mathspec)$
  \ifXeTeX
    \usepackage{mathspec} % this also loads fontspec
  \else
    \usepackage{unicode-math} % this also loads fontspec
  \fi
$else$
  \usepackage{unicode-math} % this also loads fontspec
$endif$
  \defaultfontfeatures{Scale=MatchLowercase}$-- must come before Beamer theme
  \defaultfontfeatures[\rmfamily]{Ligatures=TeX,Scale=1}
\fi
$if(fontfamily)$
$else$
$-- Set default font before Beamer theme so the theme can override it
\ifPDFTeX
  \usepackage{lmodern}
\fi
$endif$
$-- Set Beamer theme before user font settings so they can override theme
$if(beamer)$
$if(theme)$
\usetheme[$for(themeoptions)$$themeoptions$$sep$,$endfor$]{$theme$}
$endif$
$if(colortheme)$
\usecolortheme{$colortheme$}
$endif$
$if(fonttheme)$
\usefonttheme{$fonttheme$}
$endif$
$if(mainfont)$
\usefonttheme{serif} % use mainfont rather than sansfont for slide text
$endif$
$if(innertheme)$
\useinnertheme{$innertheme$}
$endif$
$if(outertheme)$
\useoutertheme{$outertheme$}
$endif$
$endif$
$-- User font settings (must come after default font and Beamer theme)
$if(fontfamily)$
\usepackage[$for(fontfamilyoptions)$$fontfamilyoptions$$sep$,$endfor$]{$fontfamily$}
$endif$
\ifPDFTeX\else
  % xetex/luatex font selection
$if(mainfont)$
  \setmainfont[$for(mainfontoptions)$$mainfontoptions$$sep$,$endfor$]{$mainfont$}
$endif$
$if(sansfont)$
  \setsansfont[$for(sansfontoptions)$$sansfontoptions$$sep$,$endfor$]{$sansfont$}
$endif$
$if(monofont)$
  \setmonofont[$for(monofontoptions)$$monofontoptions$$sep$,$endfor$]{$monofont$}
$endif$
$for(fontfamilies)$
  \newfontfamily{$fontfamilies.name$}[$for(fontfamilies.options)$$fontfamilies.options$$sep$,$endfor$]{$fontfamilies.font$}
$endfor$
$if(mathfont)$
$if(mathspec)$
  \ifXeTeX
    \setmathfont(Digits,Latin,Greek)[$for(mathfontoptions)$$mathfontoptions$$sep$,$endfor$]{$mathfont$}
  \else
    \setmathfont[$for(mathfontoptions)$$mathfontoptions$$sep$,$endfor$]{$mathfont$}
  \fi
$else$
  \setmathfont[$for(mathfontoptions)$$mathfontoptions$$sep$,$endfor$]{$mathfont$}
$endif$
$endif$
$if(CJKmainfont)$
  \ifXeTeX
    \usepackage{xeCJK}
    \setCJKmainfont[$for(CJKoptions)$$CJKoptions$$sep$,$endfor$]{$CJKmainfont$}
    $if(CJKsansfont)$
      \setCJKsansfont[$for(CJKoptions)$$CJKoptions$$sep$,$endfor$]{$CJKsansfont$}
    $endif$
    $if(CJKmonofont)$
      \setCJKmonofont[$for(CJKoptions)$$CJKoptions$$sep$,$endfor$]{$CJKmonofont$}
    $endif$
  \fi
$endif$
$if(luatexjapresetoptions)$
  \ifLuaTeX
    \usepackage[$for(luatexjapresetoptions)$$luatexjapresetoptions$$sep$,$endfor$]{luatexja-preset}
  \fi
$endif$
$if(CJKmainfont)$
  \ifLuaTeX
    \usepackage[$for(luatexjafontspecoptions)$$luatexjafontspecoptions$$sep$,$endfor$]{luatexja-fontspec}
    \setmainjfont[$for(CJKoptions)$$CJKoptions$$sep$,$endfor$]{$CJKmainfont$}
  \fi
$endif$
\fi
$if(zero-width-non-joiner)$
%% Support for zero-width non-joiner characters.
\makeatletter
\def\zerowidthnonjoiner{%
  % Prevent ligatures and adjust kerning, but still support hyphenating.
  \texorpdfstring{%
    \TextOrMath{\nobreak\discretionary{-}{}{\kern.03em}%
      \ifvmode\else\nobreak\hskip\z@skip\fi}{}%
  }{}%
}
\makeatother
\ifPDFTeX
  \DeclareUnicodeCharacter{200C}{\zerowidthnonjoiner}
\else
  \catcode`^^^^200c=\active
  \protected\def ^^^^200c{\zerowidthnonjoiner}
\fi
%% End of ZWNJ support
$endif$
% Use upquote if available, for straight quotes in verbatim environments
\IfFileExists{upquote.sty}{\usepackage{upquote}}{}
\IfFileExists{microtype.sty}{% use microtype if available
  \usepackage[$for(microtypeoptions)$$microtypeoptions$$sep$,$endfor$]{microtype}
  \UseMicrotypeSet[protrusion]{basicmath} % disable protrusion for tt fonts
}{}
$if(indent)$
$else$
\makeatletter
\@ifundefined{KOMAClassName}{% if non-KOMA class
  \IfFileExists{parskip.sty}{%
    \usepackage{parskip}
  }{% else
    \setlength{\parindent}{0pt}
    \setlength{\parskip}{6pt plus 2pt minus 1pt}}
}{% if KOMA class
  \KOMAoptions{parskip=half}}
\makeatother
$endif$
$if(verbatim-in-note)$
\usepackage{fancyvrb}
$endif$
\usepackage{xcolor}
$if(geometry)$
$if(beamer)$
\geometry{$for(geometry)$$geometry$$sep$,$endfor$}
$else$
\usepackage[$for(geometry)$$geometry$$sep$,$endfor$]{geometry}
$endif$
$endif$
$if(beamer)$
\newif\ifbibliography
$endif$
$if(listings)$
\usepackage{listings}
\newcommand{\passthrough}[1]{#1}
\lstset{defaultdialect=[5.3]Lua}
\lstset{defaultdialect=[x86masm]Assembler}
$endif$
$if(lhs)$
\lstnewenvironment{code}{\lstset{language=Haskell,basicstyle=\small\ttfamily}}{}
$endif$
$if(highlighting-macros)$
$highlighting-macros$
$endif$
$if(tables)$
\usepackage{longtable,booktabs,array}
$if(multirow)$
\usepackage{multirow}
$endif$
\usepackage{calc} % for calculating minipage widths
$if(beamer)$
\usepackage{caption}
% Make caption package work with longtable
\makeatletter
\def\fnum@table{\tablename~\thetable}
\makeatother
$else$
% Correct order of tables after \paragraph or \subparagraph
\usepackage{etoolbox}
\makeatletter
\patchcmd\longtable{\par}{\if@noskipsec\mbox{}\fi\par}{}{}
\makeatother
% Allow footnotes in longtable head/foot
\IfFileExists{footnotehyper.sty}{\usepackage{footnotehyper}}{\usepackage{footnote}}
\makesavenoteenv{longtable}
$endif$
$endif$
$if(graphics)$
\usepackage{graphicx}
\makeatletter
\def\maxwidth{\ifdim\Gin@nat@width>\linewidth\linewidth\else\Gin@nat@width\fi}
\def\maxheight{\ifdim\Gin@nat@height>\textheight\textheight\else\Gin@nat@height\fi}
\makeatother
% Scale images if necessary, so that they will not overflow the page
% margins by default, and it is still possible to overwrite the defaults
% using explicit options in \includegraphics[width, height, ...]{}
\setkeys{Gin}{width=\maxwidth,height=\maxheight,keepaspectratio}
% Set default figure placement to htbp
\makeatletter
\def\fps@figure{htbp}
\makeatother
$endif$
$if(svg)$
\usepackage{svg}
$endif$
$if(strikeout)$
$-- also used for underline
\ifLuaTeX
  \usepackage{luacolor}
  \usepackage[soul]{lua-ul}
\else
  \usepackage{soul}
\fi
$endif$
\setlength{\emergencystretch}{3em} % prevent overfull lines
\providecommand{\tightlist}{%
  \setlength{\itemsep}{0pt}\setlength{\parskip}{0pt}}
$if(numbersections)$
\setcounter{secnumdepth}{$if(secnumdepth)$$secnumdepth$$else$5$endif$}
$else$
\setcounter{secnumdepth}{-\maxdimen} % remove section numbering
$endif$
$if(subfigure)$
\usepackage{subcaption}
$endif$
$if(beamer)$
$else$
$if(block-headings)$
% Make \paragraph and \subparagraph free-standing
\ifx\paragraph\undefined\else
  \let\oldparagraph\paragraph
  \renewcommand{\paragraph}[1]{\oldparagraph{#1}\mbox{}}
\fi
\ifx\subparagraph\undefined\else
  \let\oldsubparagraph\subparagraph
  \renewcommand{\subparagraph}[1]{\oldsubparagraph{#1}\mbox{}}
\fi
$endif$
$endif$
$if(pagestyle)$
\pagestyle{$pagestyle$}
$endif$
$if(csl-refs)$
\newlength{\cslhangindent}
\setlength{\cslhangindent}{1.5em}
\newlength{\csllabelwidth}
\setlength{\csllabelwidth}{3em}
\newlength{\cslentryspacingunit} % times entry-spacing
\setlength{\cslentryspacingunit}{\parskip}
\newenvironment{CSLReferences}[2] % #1 hanging-ident, #2 entry spacing
 {% don't indent paragraphs
  \setlength{\parindent}{0pt}
  % turn on hanging indent if param 1 is 1
  \ifodd #1
  \let\oldpar\par
  \def\par{\hangindent=\cslhangindent\oldpar}
  \fi
  % set entry spacing
  \setlength{\parskip}{#2\cslentryspacingunit}
 }%
 {}
\usepackage{calc}
\newcommand{\CSLBlock}[1]{#1\hfill\break}
\newcommand{\CSLLeftMargin}[1]{\parbox[t]{\csllabelwidth}{#1}}
\newcommand{\CSLRightInline}[1]{\parbox[t]{\linewidth - \csllabelwidth}{#1}\break}
\newcommand{\CSLIndent}[1]{\hspace{\cslhangindent}#1}
$endif$
$if(lang)$
\ifLuaTeX
\usepackage[bidi=basic]{babel}
\else
\usepackage[bidi=default]{babel}
\fi
$if(babel-lang)$
\babelprovide[main,import]{$babel-lang$}
$if(mainfont)$
\ifPDFTeX
\else
\babelfont{rm}[$for(mainfontoptions)$$mainfontoptions$$sep$,$endfor$]{$mainfont$}
\fi
$endif$
$endif$
$for(babel-otherlangs)$
\babelprovide[import]{$babel-otherlangs$}
$endfor$
$for(babelfonts/pairs)$
\babelfont[$babelfonts.key$]{rm}{$babelfonts.value$}
$endfor$
% get rid of language-specific shorthands (see #6817):
\let\LanguageShortHands\languageshorthands
\def\languageshorthands#1{}
$endif$
$for(header-includes)$
$header-includes$
$endfor$
\input{preamble.tex}
\ifLuaTeX
  \usepackage{selnolig}  % disable illegal ligatures
\fi
$if(dir)$
\ifPDFTeX
  \TeXXeTstate=1
  \newcommand{\RL}[1]{\beginR #1\endR}
  \newcommand{\LR}[1]{\beginL #1\endL}
  \newenvironment{RTL}{\beginR}{\endR}
  \newenvironment{LTR}{\beginL}{\endL}
\fi
$endif$
$if(natbib)$
\usepackage[$natbiboptions$]{natbib}
\bibliographystyle{$if(biblio-style)$$biblio-style$$else$plainnat$endif$}
$endif$
$if(biblatex)$
\usepackage[$if(biblio-style)$style=$biblio-style$,$endif$$for(biblatexoptions)$$biblatexoptions$$sep$,$endfor$]{biblatex}
$for(bibliography)$
\addbibresource{$bibliography$}
$endfor$
$endif$
$if(nocite-ids)$
\nocite{$for(nocite-ids)$$it$$sep$, $endfor$}
$endif$
$if(csquotes)$
\usepackage{csquotes}
$endif$
\IfFileExists{bookmark.sty}{\usepackage{bookmark}}{\usepackage{hyperref}}
\IfFileExists{xurl.sty}{\usepackage{xurl}}{} % add URL line breaks if available
\urlstyle{$if(urlstyle)$$urlstyle$$else$same$endif$}
$if(links-as-notes)$
% Make links footnotes instead of hotlinks:
\DeclareRobustCommand{\href}[2]{#2\footnote{\url{#1}}}
$endif$
$if(verbatim-in-note)$
\VerbatimFootnotes % allow verbatim text in footnotes
$endif$
\hypersetup{
$if(title-meta)$
  pdftitle={$title-meta$},
$endif$
$if(author-meta)$
  pdfauthor={$author-meta$},
$endif$
$if(lang)$
  pdflang={$lang$},
$endif$
$if(subject)$
  pdfsubject={$subject$},
$endif$
$if(keywords)$
  pdfkeywords={$for(keywords)$$keywords$$sep$, $endfor$},
$endif$
$if(colorlinks)$
  colorlinks=true,
  linkcolor={$if(linkcolor)$$linkcolor$$else$Maroon$endif$},
  filecolor={$if(filecolor)$$filecolor$$else$Maroon$endif$},
  citecolor={$if(citecolor)$$citecolor$$else$Blue$endif$},
  urlcolor={$if(urlcolor)$$urlcolor$$else$Blue$endif$},
$else$
$if(boxlinks)$
$else$
  hidelinks,
$endif$
$endif$
  pdfcreator={LaTeX via pandoc}}

\author{$for(author)$$author$$sep$ \and $endfor$}
\date{$date$}

\begin{document}
$if(has-frontmatter)$
\frontmatter
$endif$

% ===========================================================================
% Page de couverture
% ===========================================================================
\begingroup
\thispagestyle{empty}
\newgeometry{margin=2.2cm}
\begin{center}
\vspace*{0.06\textheight}

{\color{BookBlue}\rule{0.32\textwidth}{1.1pt}}

\vspace{1.6cm}
{\sffamily\bfseries\fontsize{42}{46}\selectfont\color{BookBlue} $title$\par}

\vspace{0.7cm}
$if(subtitle)$
{\sffamily\Large\color{BookGray} $subtitle$\par}
\vspace{1.4cm}
$endif$

{\color{BookBlue}\rule{0.32\textwidth}{1.1pt}}

\vfill

$if(tagline)$
{\sffamily\normalsize\itshape\color{BookInk}
\begin{minipage}{0.62\textwidth}
\centering
$tagline$
\end{minipage}\par}
\vfill
$endif$

{\sffamily\Large\bfseries\color{BookInk} $for(author)$$author$$sep$ \and $endfor$\par}

\vspace{0.35cm}
{\sffamily\small\color{BookGray}
$if(version)$Version $version$$endif$$if(date)$ \textbullet\ $date$$endif$\par}

\vspace*{0.08\textheight}
\end{center}
\restoregeometry
\endgroup
\clearpage

% ===========================================================================
% Page de copyright
% ===========================================================================
\begingroup
\thispagestyle{empty}
\vspace*{0.72\textheight}
\begin{center}
\begin{minipage}{0.78\textwidth}
{\sffamily\footnotesize\color{BookInk}
© $if(copyright-year)$$copyright-year$$else$$date$$endif$\ $if(copyright-holder)$$copyright-holder$$else$$for(author)$$author$$endfor$$endif$. Tous droits réservés.

\vspace{0.4cm}
Le contenu de ce livre est destiné à l'apprentissage et à l'éducation. Toute reproduction à des fins commerciales sans autorisation préalable de l'auteur est interdite. Les noms de marques, langages et outils cités (Dart, Flutter, VS Code, et autres) appartiennent à leurs détenteurs respectifs et sont mentionnés à titre purement descriptif.

\vspace{0.4cm}
$if(version)$Version $version$$endif$$if(date)$ : $date$$endif$.
}
\end{minipage}
\end{center}
\endgroup
\clearpage

$for(include-before)$
$include-before$

$endfor$
$if(toc)$
$if(toc-title)$
\renewcommand*\contentsname{$toc-title$}
$endif$
$if(beamer)$
\begin{frame}[allowframebreaks]
$if(toc-title)$
  \frametitle{$toc-title$}
$endif$
  \tableofcontents[hideallsubsections]
\end{frame}
$else$
{
$if(colorlinks)$
\hypersetup{linkcolor=$if(toccolor)$$toccolor$$else$$endif$}
$endif$
\setcounter{tocdepth}{$toc-depth$}
\tableofcontents
}
$endif$
$endif$
$if(lof)$
\listoffigures
$endif$
$if(lot)$
\listoftables
$endif$
$if(linestretch)$
\setstretch{$linestretch$}
$endif$
$if(has-frontmatter)$
\mainmatter
$endif$
$body$

$if(has-frontmatter)$
\backmatter
$endif$
$if(natbib)$
$if(bibliography)$
$if(biblio-title)$
$if(has-chapters)$
\renewcommand\bibname{$biblio-title$}
$else$
\renewcommand\refname{$biblio-title$}
$endif$
$endif$
$if(beamer)$
\begin{frame}[allowframebreaks]{$biblio-title$}
  \bibliographytrue
$endif$
  \bibliography{$for(bibliography)$$bibliography$$sep$,$endfor$}
$if(beamer)$
\end{frame}
$endif$

$endif$
$endif$
$if(biblatex)$
$if(beamer)$
\begin{frame}[allowframebreaks]{$biblio-title$}
  \bibliographytrue
  \printbibliography[heading=none]
\end{frame}
$else$
\printbibliography$if(biblio-title)$[title=$biblio-title$]$endif$
$endif$

$endif$
$for(include-after)$
$include-after$

$endfor$
\end{document}

PANDOC_ASSET_EOF

cat > "$PREAMBLE_FILE" << 'PANDOC_ASSET_EOF'
% =============================================================================
% preamble.tex : mise en forme du livre « Apprendre Dart »
% Chargé via header-includes (metadata.yaml), donc avant \begin{document}.
% =============================================================================

% --- Packages ----------------------------------------------------------------
\usepackage{xcolor}
\usepackage[most]{tcolorbox}
\usepackage{titlesec}
\usepackage{titletoc}
\usepackage{fancyhdr}
\usepackage{enumitem}
\usepackage{needspace}

% --- Palette professionnelle sobre --------------------------------------------
\definecolor{BookBlue}{HTML}{1F3864}
\definecolor{BookBlueLight}{HTML}{4472C4}
\definecolor{BookInk}{HTML}{2B2B2B}
\definecolor{BookGray}{HTML}{6E6E6E}
\definecolor{BookGrayLight}{HTML}{E8EAF0}
\definecolor{BookAmber}{HTML}{9A6400}
\definecolor{BookAmberBg}{HTML}{FBF3E3}
\definecolor{BookRed}{HTML}{8C2F2F}
\definecolor{BookRedBg}{HTML}{FAEDEC}
\definecolor{BookGreen}{HTML}{2E5E4E}
\definecolor{BookGreenBg}{HTML}{EAF3EF}
\definecolor{BookPurple}{HTML}{4B3A66}
\definecolor{BookPurpleBg}{HTML}{F1EEF6}
\definecolor{BookBlueBg}{HTML}{EAF0F9}

\color{BookInk}

% =============================================================================
% Blocs pédagogiques (fenced divs Pandoc -> environnements tcolorbox)
% Convertis par filters/div-environments.lua : ::: {.classe} ... :::
%   -> \begin{classe} ... \end{classe}
% =============================================================================

\newtcolorbox{souslecapot}{
  enhanced, breakable, arc=0pt, outer arc=0pt,
  colback=BookBlueBg, colframe=BookBlue,
  boxrule=0pt, leftrule=2.6pt,
  left=10pt, right=10pt, top=7pt, bottom=7pt,
  before skip=11pt, after skip=11pt,
  fonttitle=\sffamily\bfseries\small,
  coltitle=BookBlue,
  title={\textsc{Sous le capot}},
  attach title to upper={\quad},
  titlerule=0pt,
}

\newtcolorbox{erreur}{
  enhanced, breakable, arc=0pt, outer arc=0pt,
  colback=BookAmberBg, colframe=BookAmber,
  boxrule=0pt, leftrule=2.6pt,
  left=10pt, right=10pt, top=7pt, bottom=7pt,
  before skip=11pt, after skip=11pt,
  fonttitle=\sffamily\bfseries\small,
  coltitle=BookAmber,
  title={\textsc{Erreur fréquente}},
  attach title to upper={\quad},
  titlerule=0pt,
}

\newtcolorbox{attention}{
  enhanced, breakable, arc=0pt, outer arc=0pt,
  colback=BookRedBg, colframe=BookRed,
  boxrule=0pt, leftrule=2.6pt,
  left=10pt, right=10pt, top=7pt, bottom=7pt,
  before skip=11pt, after skip=11pt,
  fonttitle=\sffamily\bfseries\small,
  coltitle=BookRed,
  title={\textsc{Mauvaise pratique}},
  attach title to upper={\quad},
  titlerule=0pt,
}

\newtcolorbox{important}{
  enhanced, breakable, arc=0pt, outer arc=0pt,
  colback=BookGrayLight, colframe=BookBlue,
  boxrule=0pt, leftrule=2.6pt,
  left=10pt, right=10pt, top=7pt, bottom=7pt,
  before skip=11pt, after skip=11pt,
  fonttitle=\sffamily\bfseries\small,
  coltitle=BookBlue,
  title={\textsc{Important}},
  attach title to upper={\quad},
  titlerule=0pt,
}

\newtcolorbox{resume}{
  enhanced, breakable, arc=0pt, outer arc=0pt,
  colback=BookGreenBg, colframe=BookGreen,
  boxrule=0pt, leftrule=2.6pt,
  left=10pt, right=10pt, top=7pt, bottom=7pt,
  before skip=11pt, after skip=11pt,
  fonttitle=\sffamily\bfseries\small,
  coltitle=BookGreen,
  title={\textsc{À retenir}},
  attach title to upper={\quad},
  titlerule=0pt,
}

\newtcolorbox{projet}{
  enhanced, breakable, arc=0pt, outer arc=0pt,
  colback=BookPurpleBg, colframe=BookPurple,
  boxrule=0pt, leftrule=2.6pt,
  left=10pt, right=10pt, top=7pt, bottom=7pt,
  before skip=13pt, after skip=13pt,
  fonttitle=\sffamily\bfseries\small,
  coltitle=BookPurple,
  title={\textsc{Projet}},
  attach title to upper={\quad},
  titlerule=0pt,
}

% =============================================================================
% Titres : Partie / Chapitre / Section / Sous-section
% =============================================================================

\titleformat{\part}[display]
  {\sffamily\centering}
  {\color{BookGray}\Large\textsc{Partie \thepart}}
  {8pt}
  {\color{BookBlue}\Huge\bfseries}
\titlespacing*{\part}{0pt}{0pt}{40pt}

\titleformat{\chapter}[display]
  {\sffamily}
  {\color{BookGray}\large\textsc{Chapitre \thechapter}}
  {4pt}
  {\color{BookBlue}\huge\bfseries}
\titlespacing*{\chapter}{0pt}{10pt}{28pt}

\titleformat{\section}
  {\sffamily\bfseries\Large\color{BookBlue}}
  {\thesection}
  {8pt}
  {}
\titlespacing*{\section}{0pt}{22pt}{10pt}

\titleformat{\subsection}
  {\sffamily\bfseries\large\color{BookInk}}
  {\thesubsection}
  {7pt}
  {}
\titlespacing*{\subsection}{0pt}{16pt}{7pt}

\titleformat{\subsubsection}
  {\sffamily\bfseries\normalsize\color{BookInk}}
  {}
  {0pt}
  {}
\titlespacing*{\subsubsection}{0pt}{13pt}{5pt}

% --- Sommaire : polices sans-serif, chapitres en gras -------------------------
\titlecontents{part}[0em]
  {\vspace{6pt}\sffamily\bfseries\color{BookBlue}}
  {\thecontentslabel\ }{}{}
\titlecontents{chapter}[1.4em]
  {\sffamily\bfseries}
  {\thecontentslabel\ \ }{}{\ \dotfill\ \thecontentspage}
\titlecontents{section}[3.2em]
  {\sffamily\small}
  {\thecontentslabel\ \ }{}{\ \dotfill\ \thecontentspage}

% =============================================================================
% En-têtes et pieds de page
% =============================================================================
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}

\fancyhead[LE]{\sffamily\small\color{BookGray}\leftmark}
\fancyhead[RO]{\sffamily\small\color{BookGray}\rightmark}
\fancyfoot[C]{\sffamily\small\color{BookGray}\thepage}

\fancypagestyle{plain}{
  \fancyhf{}
  \fancyfoot[C]{\sffamily\small\color{BookGray}\thepage}
  \renewcommand{\headrulewidth}{0pt}
}

\renewcommand{\chaptermark}[1]{\markboth{\textsc{#1}}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\ \ #1}}

% =============================================================================
% Code : mise en valeur des blocs "Shaded" produits par Pandoc
% =============================================================================
\definecolor{shadecolor}{HTML}{F5F6F8}
\renewenvironment{Shaded}{%
  \begin{tcolorbox}[
    enhanced, breakable, arc=0pt, outer arc=0pt,
    colback=shadecolor, colframe=BookGray,
    boxrule=0pt, leftrule=2pt,
    left=8pt, right=8pt, top=5pt, bottom=5pt,
    before skip=10pt, after skip=10pt,
  ]
}{%
  \end{tcolorbox}
}

% Empêche les identifiants de code trop longs de déborder dans la marge
\emergencystretch=2em
\sloppy

% Numérotation : parties en chiffres romains
\renewcommand{\thepart}{\Roman{part}}

PANDOC_ASSET_EOF

cat > "$FILTER_FILE" << 'PANDOC_ASSET_EOF'
-- div-environments.lua
--
-- Convertit les fenced divs Pandoc :
--   ::: {.souslecapot}
--   ...
--   :::
-- en environnements LaTeX correspondants (définis dans preamble.tex) :
--   \begin{souslecapot}
--   ...
--   \end{souslecapot}
--
-- N'agit que pour une sortie LaTeX/PDF ; laisse les divs intacts pour
-- les autres formats (html, docx...).

local CLASSES = {
  "souslecapot",
  "erreur",
  "attention",
  "important",
  "resume",
  "projet",
}

local function in_list(list, value)
  for _, v in ipairs(list) do
    if v == value then return true end
  end
  return false
end

function Div(el)
  if not FORMAT:match("latex") then
    return el
  end

  for _, cls in ipairs(CLASSES) do
    if el.classes:includes(cls) then
      local blocks = {}
      table.insert(blocks, pandoc.RawBlock("latex", "\\begin{" .. cls .. "}"))
      for _, b in ipairs(el.content) do
        table.insert(blocks, b)
      end
      table.insert(blocks, pandoc.RawBlock("latex", "\\end{" .. cls .. "}"))
      return blocks
    end
  end

  return el
end

PANDOC_ASSET_EOF

ok "metadata.yaml, template.tex, preamble.tex et le filtre Lua ont été écrits."

# =============================================================================
# 3. Génération du PDF
# =============================================================================
step "Génération du PDF (deux passes LaTeX pour la table des matières, patiente un instant)"

if pandoc "$MD_FILE" \
    --metadata-file="$META_FILE" \
    --template="$TEMPLATE_FILE" \
    --lua-filter="$FILTER_FILE" \
    --pdf-engine=xelatex \
    --pdf-engine-opt=-interaction=nonstopmode \
    --pdf-engine-opt=-halt-on-error \
    -o "$OUTPUT" 2> "_pandoc_error.log"; then
  rm -f "_pandoc_error.log"
else
  fail "La génération du PDF a échoué. Détail de l'erreur :"
  cat "_pandoc_error.log"
  echo ""
  echo "    Ce message vient généralement d'un paquet LaTeX manquant : relis"
  echo "    l'erreur ci-dessus, installe le paquet correspondant, puis relance ce script."
  exit 1
fi

step "PDF généré avec succès"
ls -lh "$OUTPUT"
ok "Fichier final : $SCRIPT_DIR/$OUTPUT"

# --- Ouverture automatique, si un outil est disponible -----------------------
if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "$OUTPUT" >/dev/null 2>&1 &
elif command -v open >/dev/null 2>&1; then
  open "$OUTPUT" >/dev/null 2>&1 &
fi

printf "\n${c_bold}${c_green}Terminé.${c_reset} Ouvre %s pour consulter le livre.\n" "$OUTPUT"
printf "Pour régénérer le PDF après avoir modifié %s, relance simplement ce script.\n" "$MD_FILE"
