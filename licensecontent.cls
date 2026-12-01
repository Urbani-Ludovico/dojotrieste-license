\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{licensecontent}[2026/12/01 Dojo Trieste license content]

% Inner pages of the license booklet (A6).
%
%   \begin{document}
%       \memberships        one page
%       \competitions[5]    five pages, numbering continues
%       ...
%   \end{document}
%
% The member data page is added at the beginning, the index at the end.
% Every element starts on a new page and adds itself to the index.
% NOTE pages are added before the index to reach a multiple of 4 pages.


%========================================%
% CLASS                                  %
%========================================%

\LoadClass[twoside]{book}

% Pages are filled by tables and frames, not by stretching the text
\raggedbottom

\RequirePackage[
    a6paper,
    margin = 0.5cm,
    bottom = 0.8cm,
    footskip = 0.45cm
]{geometry}

% tocloft must be loaded before parskip (in core), otherwise it bails out
\RequirePackage{tocloft}
\RequirePackage{core}
\RequirePackage{tabularray}
\RequirePackage{fancyhdr}

% Clickable index and PDF metadata (loaded last, as hyperref requires)
\AtEndPreamble{%
    \RequirePackage{hyperref}%
    \hypersetup{
        hidelinks,
        pdftitle = {Libretto personale del socio},
        pdfauthor = {A.S.D. Dojo Trieste}
    }%
}


%========================================%
% FONT SIZES                             %
%========================================%

\newcommand{\NameFont}{\Large\bfseries\Spaced}       % 14pt: association name
\newcommand{\TitleFont}{\large\bfseries\Spaced}       % 12pt: titles
\newcommand{\HeaderFont}{\small\bfseries}             %  9pt: headers, labels
\newcommand{\TextFont}{\small}                        %  9pt: running text
\newcommand{\CellFont}{\footnotesize\bfseries}        %  8pt: pre-filled cells
\newcommand{\NoteFont}{\footnotesize}                 %  8pt: notes, footer


%========================================%
% LENGTHS                                %
%========================================%

\newlength{\TitleRowHeight}       % blue title band
\setlength{\TitleRowHeight}{1.1cm}
\newlength{\HeaderRowHeight}      % light blue column headers
\setlength{\HeaderRowHeight}{0.8cm}
\newlength{\NoteLineSkip}         % distance between the lines of NOTE pages
\setlength{\NoteLineSkip}{7mm}
\newlength{\FooterRuleWidth}      % rules beside the page number
\setlength{\FooterRuleWidth}{4mm}
\newlength{\FooterRuleThickness}
\setlength{\FooterRuleThickness}{0.6pt}


%========================================%
% PAGE STYLE                             %
%========================================%

% Rule centered on the height of the digits
\newcommand{\FooterRule}{%
    \rule[\dimexpr0.5\fontcharht\font`0-0.5\FooterRuleThickness\relax]%
        {\FooterRuleWidth}{\FooterRuleThickness}%
}

% Page number between two short rules
\fancypagestyle{std}{%
    \fancyhf{}%
    \renewcommand{\headrulewidth}{0pt}%
    \fancyfoot[C]{\NoteFont\bfseries\FooterRule\enspace\thepage\enspace\FooterRule}%
}
\pagestyle{std}


%========================================%
% PAGE ELEMENTS                          %
%========================================%

% \LicenseSection{TITLE}: new page + entry in the index.
% Tables add their own entry: use it only for custom pages.
\NewDocumentCommand{\LicenseSection}{m}{%
    \clearpage
    \phantomsection
    \addcontentsline{toc}{chapter}{#1}%
}

% \PageTitle{TITLE}: blue title band + frame around the text area,
% same look as the tables
\newcommand{\PageTitle}[1]{%
    \begin{tikzpicture}[remember picture, overlay]%
        \fill[main]
            (current page text area.north west)
            rectangle ([yshift=-\TitleRowHeight] current page text area.north east);%
        \node[text=white, font=\TitleFont]
            at ([yshift=-0.5\TitleRowHeight] current page text area.north) {#1};%
        \draw[main, line width=\arrayrulewidth]
            (current page text area.south west)
            rectangle (current page text area.north east);%
    \end{tikzpicture}%
    \par\vspace*{0.5\TitleRowHeight}%
}

% Belt colors
\definecolor{beltwhite}{RGB}{255, 255, 255}
\definecolor{beltyellow}{RGB}{250, 205, 0}
\definecolor{beltorange}{RGB}{255, 140, 0}
\definecolor{beltgreen}{RGB}{0, 150, 70}
\definecolor{beltblue}{RGB}{0, 90, 200}
\definecolor{beltbrown}{RGB}{120, 70, 30}
\definecolor{beltblack}{RGB}{20, 20, 20}
\definecolor{beltred}{RGB}{200, 30, 30}

% \Belt{COLOR} or \Belt[LEFT COLOR]{RIGHT COLOR} for half belts
\NewDocumentCommand{\Belt}{O{#2} m}{%
    \begin{tikzpicture}[baseline=-0.6ex]%
        \fill[#1] (0,0) rectangle (5mm,2.5mm);%
        \fill[#2] (5mm,0) rectangle (10mm,2.5mm);%
        \draw[main, line width=0.4pt] (0,0) rectangle (10mm,2.5mm);%
    \end{tikzpicture}%
}

% \BeltCell[LEFT COLOR]{COLOR}{NAME}: belt above its name, for table cells
\NewDocumentCommand{\BeltCell}{o m m}{%
    {\IfNoValueTF{#1}{\Belt{#2}}{\Belt[#1]{#2}}\\\mbox{#3}}%
}


%========================================%
% TABLES                                 %
%========================================%

% Height of each content row so that #1 rows fill the whole text area
\newcommand{\StretchNRows}[1]{\dimexpr(
    \textheight
    - \TitleRowHeight
    - \HeaderRowHeight
    - \arrayrulewidth * (#1 + 3) % Horizontal lines
    - 2pt * (#1 + 2)             % Vertical space between rows
)/#1\relax}

% Base style of every table
%   row 1   : title, white on blue
%   row 2   : column headers, light blue
%   row 3-Z : content (height set by \__license_table:nnnnn)
\NewTblrEnviron{logtable}
\SetTblrInner[logtable]{
    width = {\textwidth},
    rowsep = 0pt,
    colsep = 1mm,
    rows = {
        valign = m,
        abovesep = 2pt
    },
    hlines = {main},
    vlines = {main},
    row{1} = {
        ht = \TitleRowHeight,
        bg = main,
        fg = white,
        font = {\TitleFont}
    },
    row{2} = {
        ht = \HeaderRowHeight,
        bg = main!10,
        font = {\HeaderFont}
    }
}

% Row number, starting from #1 + 1
\newcommand{\RowNumber}[1]{\inteval{\value{rownum}-2+#1}}

\ExplSyntaxOn
\tl_new:N \l__license_body_tl
\int_new:N \l__license_cols_int
\int_new:N \l__license_rows_int
\int_new:N \l__license_fill_int
\seq_new:N \l__license_split_seq

% One table filling the whole page:
%   #1 title, #2 colspec, #3 header, #4 body, #5 extra tabularray keys
% The number of columns (for the title) and of content rows (for their
% height) are computed from the header and the body.
\cs_new_protected:Npn \__license_table:nnnnn #1#2#3#4#5
  {
    \seq_set_split:Nnn \l__license_split_seq { & } {#3}
    \int_set:Nn \l__license_cols_int { \seq_count:N \l__license_split_seq }
    % Rows are separated by \\ ; a final \\ only closes the last row
    \seq_set_split:Nnn \l__license_split_seq { \\ } {#4}
    \int_set:Nn \l__license_rows_int { \seq_count:N \l__license_split_seq }
    \tl_if_blank:eT { \seq_item:Nn \l__license_split_seq { -1 } }
      { \int_decr:N \l__license_rows_int }
    \tl_set:Nn \l__license_body_tl { #1 \\ #3 \\ #4 }
    \begin{logtable}[expand = \l__license_body_tl]{
        colspec = {#2},
        cell{1}{1} = { c = \int_use:N \l__license_cols_int }{c},
        row{3-Z} = { ht = \StretchNRows{ \int_use:N \l__license_rows_int } },
        #5
      }
      \l__license_body_tl
    \end{logtable}
  }
\cs_generate_variant:Nn \__license_table:nnnnn { nnnee }

% \FixedTable{TITLE}{COLSPEC}{HEADER}{BODY}[EXTRA KEYS]
%   Table with pre-filled rows, on its own page
\NewDocumentCommand{\FixedTable}{ m m m +m O{} }
  {
    \LicenseSection{#1}
    \__license_table:nnnnn {#1} {#2} {#3} {#4} {#5}
  }

% \LogTable{TITLE}{COLSPEC}{HEADER}[ROWS][PAGES]
%   Numbered table with empty rows, on one or more pages
%   COLSPEC : tabularray colspec, the first column holds the row number
%   HEADER  : header row, cells separated by &
%   ROWS    : empty rows per page (default 10)
%   PAGES   : number of pages (default 1), numbering continues across pages
\NewDocumentCommand{\LogTable}{ m m m O{10} O{1} }
  {
    \LicenseSection{#1}
    \int_step_inline:nnn { 0 } { #5 - 1 }
      {
        \int_compare:nNnT {##1} > { 0 } { \newpage }
        \__license_table:nnnee {#1} {#2} {#3}
          { \prg_replicate:nn {#4} { \exp_not:N \\ } }
          {
            cell{3-Z}{1} = {
                font = \exp_not:N \HeaderFont,
                cmd = \exp_not:N \RowNumber { \int_eval:n { ##1 * #4 } }
              }
          }
      }
  }

% \notes[PAGES]: lined pages for free notes
\NewDocumentCommand{\notes}{ O{1} }
  {
    \LicenseSection{NOTE}
    \int_step_inline:nn {#1}
      {
        \int_compare:nNnT {##1} > { 1 } { \newpage }
        \PageTitle{NOTE}
        \begin{tikzpicture}[remember~picture, overlay]
          \pgfmathtruncatemacro \NoteLines
            { (\textheight - \TitleRowHeight) / \NoteLineSkip - 1 }
          \foreach \i in { 1, ..., \NoteLines }
            {
              \draw [main, line~width = 0.4pt]
                ([xshift = 3mm, yshift = -\TitleRowHeight - \i \NoteLineSkip]
                  current~page~text~area.north~west)
                -- ([xshift = -3mm, yshift = -\TitleRowHeight - \i \NoteLineSkip]
                  current~page~text~area.north~east);
            }
        \end{tikzpicture}
      }
  }

% Adds NOTE pages so that the booklet, index included, has a multiple of 4
% pages, as needed to print it folded
\cs_new_protected:Npn \__license_fill_pages:
  {
    \int_set:Nn \l__license_fill_int
      { \int_mod:nn { 4 - \int_mod:nn { \value{page} } { 4 } } { 4 } }
    \int_compare:nNnT { \l__license_fill_int } > { 0 }
      {
        \ClassInfo{licensecontent}
          { Adding~\int_use:N \l__license_fill_int \space NOTE~page(s) }
        \notes[\int_use:N \l__license_fill_int]
        \clearpage
      }
  }
\NewDocumentCommand{\FillPages}{}{ \__license_fill_pages: }
\ExplSyntaxOff


%========================================%
% FIRST PAGE: MEMBER DATA                %
%========================================%

\newcommand{\PersonData}{%
    \phantomsection
    \addcontentsline{toc}{chapter}{DATI SOCIO}%
    \PageTitle{DATI SOCIO}%
    % Logo and name, photo and data table separated by equal spaces
    \vfill
    {\centering
        \begin{tabular}{@{}c@{\hspace{4mm}}l@{}}%
            \raisebox{-0.5\height}{\includegraphics[height=2.2cm]{logo.pdf}} &
            \begin{tabular}{@{}l@{}}%
                {\NoteFont\itshape Associazione Sportiva Dilettantistica}\\[1mm]
                {\NameFont DOJO TRIESTE}
            \end{tabular}%
        \end{tabular}\par}%
    \vfill
    {\centering
        \begin{tikzpicture}%
            \draw[main, line width=0.6pt] (0,0) rectangle (35mm,45mm)
                node[midway, align=center, text=main, font=\HeaderFont]
                    {FOTO\\[1mm]\NoteFont 35 $\times$ 45 mm};%
        \end{tikzpicture}\par}%
    \vfill
    \begin{tblr}{
        width = {\textwidth},
        colspec = {Q[l, font=\HeaderFont] X},
        colsep = 1mm,
        rowsep = 0pt,
        hline{1-Y} = {main},
        rows = {
            ht = 0.6cm,
            valign = m
        }
    }
        COGNOME & \\
        NOME \\
        DATA DI NASCITA \\
        LUOGO DI NASCITA \\
        CODICE FISCALE \\
        RESIDENZA \\
        DATA DI EMISSIONE
    \end{tblr}%
    \vspace{1mm}%
}

\AtBeginDocument{\PersonData}


%========================================%
% LAST PAGE: INDEX                       %
%========================================%

\renewcommand{\contentsname}{}
\renewcommand{\cfttoctitlefont}{}
\renewcommand{\cftaftertoctitle}{}
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{0pt}
\setlength{\cftbeforechapskip}{2.5mm}
\renewcommand{\cftchapfont}{\HeaderFont}
\renewcommand{\cftchappagefont}{\HeaderFont}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}

% Width of the index and of the final note
\newlength{\IndexWidth}
\AtBeginDocument{\setlength{\IndexWidth}{\dimexpr\textwidth-6mm\relax}}

\AtEndDocument{%
    \clearpage
    \FillPages
    \PageTitle{INDICE}%
    \vspace{2mm}%
    {\centering
        \begin{minipage}[t]{\IndexWidth}%
            \tableofcontents
        \end{minipage}\par}%
    % After \tableofcontents, which sets its own page style
    \thispagestyle{empty}%
    \vfill
    {\centering
        \begin{tblr}{
            width = {\IndexWidth},
            colspec = {X[j]},
            vline{1} = {wd = 2pt, fg = orange},
            leftsep = 2mm,
            rightsep = 2mm,
            abovesep = 1.5mm,
            belowsep = 1.5mm,
            cells = {bg = main!6, font = \NoteFont}
        }
            Il presente libretto ha validità decennale dalla data di rilascio, deve essere conservato con cura dal socio e presentato su richiesta per la compilazione. \\
            In caso di smarrimento o spazio insufficiente, il socio è tenuto a richiedere una nuova copia.
        \end{tblr}\par}%
    \vspace{3mm}%
}


%========================================%
% ELEMENTS                               %
%========================================%

% Log tables: optional number of pages, e.g. \competitions[2]

\NewDocumentCommand{\memberships}{O{1}}{%
    \LogTable{ASSOCIAZIONI}
        {c X[c] X[2, c]}
        {N. & {ANNO\\SOCIALE} & TIMBRO E FIRMA}[10][#1]%
}

\NewDocumentCommand{\athlete}{O{1}}{%
    \LogTable{STORICO ATLETA}
        {c X[c] X[c] X[2, c]}
        {N. & {ANNO\\SPORTIVO} & SETTORE & TIMBRO E FIRMA}[10][#1]%
}

\NewDocumentCommand{\criterium}{O{1}}{%
    \LogTable{CRITERIUM}
        {c X[c] X[c] c X[c]}
        {N. & DATA & TAPPA & RES\@. & LOGO\@.}[5][#1]%
}

\NewDocumentCommand{\competitions}{O{1}}{%
    \LogTable{GARE}
        {c X[c] X[2, c] Q[c, wd=10mm]}
        {N. & {DATA E\\LUOGO} & COMPETIZIONE & RES\@.}[10][#1]%
}

\NewDocumentCommand{\training}{O{1}}{%
    \LogTable{STAGE E ALLENAMENTI}
        {c X[c] X[2, c]}
        {N. & {DATA E\\LUOGO} & EVENTO}[10][#1]%
}

\NewDocumentCommand{\activity}{O{1}}{%
    \LogTable{ALTRE ATTIVITÀ}
        {c X[c] X[2, c]}
        {N. & {DATA E\\LUOGO} & EVENTO}[10][#1]%
}

% Fixed tables

% Kyu grades, with half belts
\newcommand{\belts}{%
    \FixedTable{GRADUAZIONI}
        {Q[c, wd=25mm] X[2, c] X[3, c]}
        {CINTURA & DATA & FIRMA}
        {
            \BeltCell{beltwhite}{BIANCA} \\
            \BeltCell[beltwhite]{beltyellow}{BIANCA-GIALLA} \\
            \BeltCell{beltyellow}{GIALLA} \\
            \BeltCell[beltyellow]{beltorange}{GIALLA-ARANCIO} \\
            \BeltCell{beltorange}{ARANCIONE} \\
            \BeltCell[beltorange]{beltgreen}{ARANCIO-VERDE} \\
            \BeltCell{beltgreen}{VERDE} \\
            \BeltCell[beltgreen]{beltblue}{VERDE-BLU} \\
            \BeltCell{beltblue}{BLU} \\
            \BeltCell{beltbrown}{MARRONE}
        }[cell{3-Z}{1} = {font = \CellFont}]%
}

% Dan grades: black belt, red-white from the 6th, red from the 9th
\newcommand{\dans}{%
    \FixedTable{DAN}
        {Q[c, wd=25mm] X[2, c] X[3, c]}
        {DAN & DATA & LUOGO}
        {
            \BeltCell{beltblack}{1\textdegree\ SHODAN} \\
            \BeltCell{beltblack}{2\textdegree\ NIDAN} \\
            \BeltCell{beltblack}{3\textdegree\ SANDAN} \\
            \BeltCell{beltblack}{4\textdegree\ YONDAN} \\
            \BeltCell{beltblack}{5\textdegree\ GODAN} \\
            \BeltCell[beltred]{beltwhite}{6\textdegree\ ROKUDAN} \\
            \BeltCell[beltred]{beltwhite}{7\textdegree\ SHICHIDAN} \\
            \BeltCell[beltred]{beltwhite}{8\textdegree\ HACHIDAN} \\
            \BeltCell{beltred}{9\textdegree\ KUDAN} \\
            \BeltCell{beltred}{10\textdegree\ JUDAN}
        }[cell{3-Z}{1} = {font = \CellFont}]%
}

% Technical and refereeing titles: one page each, two empty rows at the end
\newcommand{\titles}{%
    \FixedTable{TITOLI TECNICI}
        {Q[c, wd=15mm] Q[c, wd=22mm] X[c] X[c]}
        {SETTORE & TITOLO & DATA & LUOGO}
        {
            JUDO & {ALLENATORE\\BASE} \\
            JUDO & ALLENATORE \\
            JUDO & ISTRUTTORE \\
            JUDO & MAESTRO \\
            MGA & {ALLENATORE\\BASE} \\
            MGA & ALLENATORE \\
            MGA & ISTRUTTORE \\
            MGA & MAESTRO \\ \\ \\
        }[cell{3-Z}{1-2} = {font = \CellFont}]%
    \FixedTable{TITOLI ARBITRALI}
        {Q[c, wd=15mm] Q[c, wd=22mm] X[c] X[c]}
        {SETTORE & TITOLO & DATA & LUOGO}
        {
            JUDO & {ARBITRO\\REGIONALE} \\
            JUDO & {ARBITRO\\NAZIONALE} \\
            JUDO & {ARBITRO\\INTERNAZ.} \\
            JUDO & {GIUDICE KATA\\NAZIONALE} \\
            JUDO & {GIUDICE KATA\\INTERNAZ.} \\
            JUDO & {PRESIDENTE DI\\GIURIA REG.} \\
            JUDO & {PRESIDENTE DI\\GIURIA NAZ.} \\
            JUDO & {PRESIDENTE DI\\GIURIA INT.} \\ \\ \\
        }[cell{3-Z}{1-2} = {font = \CellFont}]%
}

% Moral code of judo
\newcommand{\moralcode}{%
    \FixedTable{CODICE MORALE}
        {Q[l, wd=24mm] X[l]}
        {VALORE & SIGNIFICATO}
        {
            CORTESIA & È il rispetto degli altri \\
            CORAGGIO & È fare ciò che è giusto \\
            SINCERITÀ & È esprimersi senza nascondere il proprio pensiero \\
            ONORE & È essere fedeli alla parola data \\
            MODESTIA & È parlare di sé stessi senza orgoglio \\
            RISPETTO & Senza rispetto non può nascere la fiducia \\
            {CONTROLLO\\DI SÉ} & È saper tacere quando sale la collera \\
            AMICIZIA & È il più puro dei sentimenti umani
        }[
            column{1} = {leftsep = 2mm},
            cell{3-Z}{1} = {font = \HeaderFont},
            cell{3-Z}{2} = {font = \TextFont}
        ]%
}
