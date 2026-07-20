\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2015/05/25 An elegant Résumé class]

% ---------------------------------------------------------------------------
% Font scheme options:
%   kai  (default) - STKaiti for everything (CJK + Latin), matches the
%                    reference layout; bold/slant are faked.
%   song           - Song (AdobeSongStd) body with real Hei bold for CJK,
%                    Times New Roman for Latin; classic conservative look.
% Usage: \documentclass[kai]{resume}  or  \documentclass[song]{resume}
% ---------------------------------------------------------------------------
\newif\ifresume@kai
\resume@kaitrue
\DeclareOption{kai}{\resume@kaitrue}
\DeclareOption{song}{\resume@kaifalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{extarticle}}
\ProcessOptions\relax

\LoadClass[10pt]{extarticle}

% disable indent globally
\setlength{\parindent}{0pt}
% some general improvements, defines the XeTeX logo
\RequirePackage{xltxtra}
% use xifthen
\RequirePackage{xifthen}
% use fontawesome
\RequirePackage{fontawesome}
% use xcolor for customizing color
\RequirePackage[dvipsnames]{xcolor}
% loading fonts
\RequirePackage{fontspec}
% Main document font, chosen by the kai/song class option.
% \resume@cjkfamily switches the CJK family used across the class; the CJK
% fonts themselves are configured in zh_CN-Adobefonts_*.sty.
\ifresume@kai
  % Latin glyphs also use STKaiti so that numbers/English blend with the
  % Chinese Kai body font (same font family as the reference layout).
  \setmainfont{STKaiti}[AutoFakeBold=2.0, AutoFakeSlant=0.2]
  \setsansfont{STKaiti}[AutoFakeBold=2.0, AutoFakeSlant=0.2]
  \setmonofont{STKaiti}[AutoFakeBold=2.0]
  \newcommand{\resume@cjkfamily}{\kaishu}
\else
  \setmainfont{Times New Roman}
  \setsansfont{Times New Roman}
  \setmonofont{Times New Roman}
  % CJK main font (Song, with real Hei bold) is already the default family.
  \newcommand{\resume@cjkfamily}{}
\fi

% Reference layout measured: 10.5pt glyphs, 10.5pt pitch inside a paragraph
% (solid leading), ~12.7pt between items. 11pt leading + itemsep reproduces it.
\newcommand{\resume@bodyfont}{\fontsize{10.5pt}{11pt}\selectfont}
\newcommand{\resume@sectionfont}{\fontsize{12pt}{14pt}\selectfont}
\newcommand{\resume@namefont}{\fontsize{16pt}{18pt}\selectfont}

\AtBeginDocument{\resume@bodyfont\resume@cjkfamily}

% Give TeX a bit more room to avoid overfull boxes after switching to 14pt.
\setlength{\emergencystretch}{2em}

\RequirePackage[
	a4paper,
	left=0.5in,
	right=0.5in,
	top=0.4in,
	bottom=0.4in,
	nohead
]{geometry}

\RequirePackage{titlesec}
\RequirePackage{enumitem}
\setlist{noitemsep} % removes spacing from items but leaves space around the whole list
%\setlist{nosep} % removes all vertical spacing within and around the list
% hanging indent: wrapped lines align after the bullet instead of the margin
\setlist[itemize]{topsep=1.7pt, itemsep=1.7pt, parsep=0pt, partopsep=0pt, leftmargin=1.4em, labelsep=0.5em}
\setlist[enumerate]{topsep=1.7pt, itemsep=1.7pt, parsep=0pt, partopsep=0pt, leftmargin=1.5pc}
\RequirePackage[super]{nth}
\RequirePackage{needspace}

\titleformat{\section}         % Customise the \section command 
  {\resume@cjkfamily\bfseries\resume@sectionfont\raggedright} % bold, left aligned
  {}{0em}                      % Can be used to give a prefix to all sections, like 'Section ...'
  {}                           % Can be used to insert code before the heading
  [\titlerule]                 % Inserts a horizontal line after the heading
\titlespacing*{\section}{0cm}{7pt}{4pt}

\titleformat{\subsection}
  {\resume@cjkfamily\resume@bodyfont\raggedright}
  {}{0em}
  {}
\titlespacing*{\subsection}{0cm}{*1}{*0.5}

\newcommand{\datedsection}[2]{%
  \section[#1]{#1 \hfill #2}%
}
\newcommand{\datedsubsection}[2]{%
  % keep the heading together with at least the first lines of its entry
  \Needspace*{5\baselineskip}%
  \vspace{1.7pt}\par\noindent{\resume@cjkfamily\resume@bodyfont #1 \hfill #2}\par\vspace{1.7pt}%
}
\newcommand{\datedline}[2]{%
  {\par #1 \hfill #2 \par}%
}

\newcommand{\name}[1]{
  \centerline{\resume@cjkfamily\bfseries\resume@namefont{#1}}
  \vspace{0.8ex}
}

\newcommand{\contactInfo}[4]{
  \centerline{\resume@bodyfont{\ {#1} \textbar\ \ {#2}}
    \ifthenelse{\isempty{#3}}%
      { } % if {#3} is empty
      {\textbar\ \ {#3} } % homepage, no space before \text...
    \ifthenelse{\isempty{#4}}%
      { } % if {#3} is empty
      {\textbar\ \ {#4} }
  }
  \vspace{0.5ex}
}

\newcommand{\role}[2]{
  {\par \textit{#1} ~ #2 \par}
  \vspace{0.5ex}
}
