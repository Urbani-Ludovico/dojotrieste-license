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
%
% Options:
%   Validity = triennale   validity written on the last page (default decennale)
%   Kids                   colorful layout for the youngest children


%========================================%
% OPTIONS                                %
%========================================%

\RequirePackage{kvoptions}
\SetupKeyvalOptions{
    family = license,
    prefix = license@
}
\DeclareStringOption[decennale]{Validity}
\DeclareBoolOption{Kids}
\ProcessKeyvalOptions*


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
\newcommand{\KnowFont}{\normalsize}                   % 10pt: "da sapere" pages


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
\newlength{\SharePageGap}       % space between two tables on the same page
\setlength{\SharePageGap}{4mm}
\newlength{\LicenseAvailHeight} % height a table fills (page or half page)
\AtBeginDocument{\setlength{\LicenseAvailHeight}{\textheight}}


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

% Color of title bands, table lines and frames: blue, or with the Kids
% option a different bright color for each section
\definecolor{kidred}{RGB}{215, 50, 50}
\definecolor{kidorange}{RGB}{235, 115, 0}
\definecolor{kidgreen}{RGB}{30, 145, 60}
\definecolor{kidblue}{RGB}{25, 105, 200}
\definecolor{kidpurple}{RGB}{125, 65, 175}
\newcommand{\BandColor}{main}

\ExplSyntaxOn
\clist_const:Nn \c__license_kid_colors_clist
  { kidred, kidorange, kidgreen, kidblue, kidpurple }
\int_new:N \g__license_band_int
\NewDocumentCommand{\NextBandColor}{}
  {
    \legacy_if:nT { license@Kids }
      {
        \int_gincr:N \g__license_band_int
        \tl_gset:Ne \BandColor
          {
            \clist_item:Nn \c__license_kid_colors_clist
              { \int_mod:nn { \g__license_band_int - 1 } { 5 } + 1 }
          }
      }
  }
\ExplSyntaxOff

% \LicenseSection{TITLE}: new page + entry in the index.
% Tables add their own entry: use it only for custom pages.
\newif\iflicense@shared
\newif\iflicense@know
\NewDocumentCommand{\LicenseSection}{m}{%
    \iflicense@shared\else\clearpage\fi
    \NextBandColor
    \phantomsection
    \addcontentsline{toc}{chapter}{#1}%
    \global\license@knowfalse
}

% \SharePage{FIRST TABLE}{SECOND TABLE}: two one-page tables on the same
% page, each filling half of it, e.g. \SharePage{\memberships[1][4]}{\athlete[1][4]}
\NewDocumentCommand{\SharePage}{m m}{%
    \clearpage
    \begingroup
        \license@sharedtrue
        \setlength{\LicenseAvailHeight}{\dimexpr(\textheight-\SharePageGap)/2\relax}%
        #1\par
        \vfill
        #2\par
    \endgroup
}

% \PageTitle{TITLE}: blue title band + frame around the text area,
% same look as the tables
\newcommand{\PageTitle}[1]{%
    \begin{tikzpicture}[remember picture, overlay]%
        \fill[fill=\BandColor]
            (current page text area.north west)
            rectangle ([yshift=-\TitleRowHeight] current page text area.north east);%
        \node[text=white, font=\TitleFont]
            at ([yshift=-0.5\TitleRowHeight] current page text area.north) {#1};%
        \draw[draw=\BandColor, line width=\arrayrulewidth]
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

% Height of each content row so that #1 rows fill the available height
\newcommand{\StretchNRows}[1]{\dimexpr(
    \LicenseAvailHeight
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
    hlines = {fg = \BandColor},
    vlines = {fg = \BandColor},
    row{1} = {
        ht = \TitleRowHeight,
        bg = \BandColor,
        fg = white,
        font = {\TitleFont}
    },
    row{2} = {
        ht = \HeaderRowHeight,
        bg = \BandColor!10,
        font = {\HeaderFont}
    }
}

% Row number, starting from #1 + 1, typeset by \RowNumberFormat
\newcommand{\RowNumberFormat}[1]{#1}
\newcommand{\RowNumber}[1]{\RowNumberFormat{\inteval{\value{rownum}-2+#1}}}

% Row number inside a star, to color in when the goal is reached
\usetikzlibrary{shapes.geometric}
\newcommand{\StarNumber}[1]{%
    \tikz[baseline=(star.base)]\node[
        star, star points = 5, star point ratio = 2.2,
        draw = \BandColor, line width = 0.8pt,
        minimum size = 10mm, inner sep = 0pt,
        font = \HeaderFont
    ] (star) {#1};%
}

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
% \LogTable* : same, without the row number column
\tl_new:N \l__license_extra_tl
\NewDocumentCommand{\LogTable}{ s m m m O{10} O{1} }
  {
    \LicenseSection{#2}
    \int_step_inline:nnn { 0 } { #6 - 1 }
      {
        \int_compare:nNnT {##1} > { 0 } { \newpage }
        \IfBooleanTF {#1}
          { \tl_clear:N \l__license_extra_tl }
          {
            \tl_set:Ne \l__license_extra_tl
              {
                cell{3-Z}{1} = {
                    font = \exp_not:N \HeaderFont,
                    cmd = \exp_not:N \RowNumber { \int_eval:n { ##1 * #5 } }
                  }
              }
          }
        \__license_table:nnnee {#2} {#3} {#4}
          { \prg_replicate:nn {#5} { \exp_not:N \\ } }
          { \exp_not:V \l__license_extra_tl }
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
    % Always in the main color, also with the Kids option
    \gdef\BandColor{main}%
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
            \draw[draw=\BandColor, line width=0.6pt] (0,0) rectangle (35mm,45mm)
                node[midway, align=center, text=main, font=\HeaderFont]
                    {FOTO\\[1mm]\NoteFont 35 $\times$ 45 mm};%
        \end{tikzpicture}\par}%
    \vfill
    \begin{tblr}{
        width = {\textwidth},
        colspec = {Q[l, font=\HeaderFont] X},
        colsep = 1mm,
        rowsep = 0pt,
        hline{1-Y} = {fg = \BandColor},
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
    \NextBandColor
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
            Il presente libretto ha validità \license@Validity\ dalla data di rilascio, deve essere conservato con cura dal socio e presentato su richiesta per la compilazione. \\
            In caso di smarrimento o spazio insufficiente, il socio è tenuto a richiedere una nuova copia.
        \end{tblr}\par}%
    \vspace{3mm}%
}


%========================================%
% ELEMENTS                               %
%========================================%

% Log tables: optional number of pages and of rows per page,
% e.g. \competitions[2] or \memberships[1][4]

\NewDocumentCommand{\memberships}{O{1} O{10}}{%
    \LogTable{ASSOCIAZIONI}
        {c X[c] X[2, c]}
        {N. & {ANNO\\SOCIALE} & TIMBRO E FIRMA}[#2][#1]%
}

\NewDocumentCommand{\athlete}{O{1} O{10}}{%
    \LogTable{STORICO ATLETA}
        {c X[c] X[c] X[2, c]}
        {N. & {ANNO\\SPORTIVO} & SETTORE & TIMBRO E FIRMA}[#2][#1]%
}

\NewDocumentCommand{\criterium}{O{1} O{5}}{%
    \LogTable{CRITERIUM}
        {c X[c] X[c] c X[c]}
        {N. & DATA & TAPPA & RES\@. & LOGO\@.}[#2][#1]%
}

% Milestones for the youngest: what was learned, when, and a photo.
% With the Kids option the row number is inside a star to color in.
\NewDocumentCommand{\milestones}{O{1} O{4}}{%
    \begingroup
    \iflicense@Kids\let\RowNumberFormat\StarNumber\fi
    \LogTable{OGGI HO IMPARATO…}
        {Q[c, wd=11mm] X[c] Q[c, wd=22mm] Q[c, wd=28mm]}
        {N. & TRAGUARDO & DATA & IMMAGINE}[#2][#1]%
    \endgroup
}

\NewDocumentCommand{\competitions}{O{1} O{10}}{%
    \LogTable{GARE}
        {c X[c] X[2, c] Q[c, wd=10mm]}
        {N. & {DATA E\\LUOGO} & COMPETIZIONE & RES\@.}[#2][#1]%
}

\NewDocumentCommand{\training}{O{1} O{10}}{%
    \LogTable{STAGE E ALLENAMENTI}
        {c X[c] X[2, c]}
        {N. & {DATA E\\LUOGO} & EVENTO}[#2][#1]%
}

\NewDocumentCommand{\activity}{O{1} O{10}}{%
    \LogTable{ALTRE ATTIVITÀ}
        {c X[c] X[2, c]}
        {N. & {DATA E\\LUOGO} & EVENTO}[#2][#1]%
}

% Fixed tables

% \belts[N]: kyu grades with half belts, only the first N (default all 10)
\ExplSyntaxOn
\seq_const_from_clist:Nn \c__license_belts_seq
  {
    { \BeltCell{beltwhite}{BIANCA} },
    { \BeltCell[beltwhite]{beltyellow}{BIANCA-GIALLA} },
    { \BeltCell{beltyellow}{GIALLA} },
    { \BeltCell[beltyellow]{beltorange}{GIALLA-ARANCIO} },
    { \BeltCell{beltorange}{ARANCIONE} },
    { \BeltCell[beltorange]{beltgreen}{ARANCIO-VERDE} },
    { \BeltCell{beltgreen}{VERDE} },
    { \BeltCell[beltgreen]{beltblue}{VERDE-BLU} },
    { \BeltCell{beltblue}{BLU} },
    { \BeltCell{beltbrown}{MARRONE} }
  }
\tl_new:N \l__license_belts_tl
\cs_generate_variant:Nn \__license_table:nnnnn { nnnVn }
\NewDocumentCommand{\belts}{ O{10} }
  {
    \tl_clear:N \l__license_belts_tl
    \int_step_inline:nn {#1}
      {
        \tl_put_right:Ne \l__license_belts_tl
          { \seq_item:Nn \c__license_belts_seq {##1} \exp_not:N \\ }
      }
    \LicenseSection{GRADUAZIONI}
    \__license_table:nnnVn {GRADUAZIONI}
      { Q[c, wd=25mm] X[2, c] X[3, c] }
      { CINTURA & DATA & FIRMA }
      \l__license_belts_tl
      { cell{3-Z}{1} = { font = \CellFont } }
  }
\ExplSyntaxOff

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


% "Da sapere" pages: title, picture and explanation, one topic per page

% Size of the picture frame
\newlength{\KnowPictureHeight}
\setlength{\KnowPictureHeight}{50mm}

% Style of the drawn pictures: simple judoka on a 8 x 4.6 cm canvas,
% tori in the section color, uke (the partner) lighter
% Cartoon judoka for children: limbs are white judogi sleeves with an outline,
% the torso carries a colored belt, the head has hair and a smiling face.
% Uke wears a light blue judogi.
\usetikzlibrary{decorations.markings}
\definecolor{skin}{RGB}{255, 214, 170}
\definecolor{hair}{RGB}{110, 65, 30}
\definecolor{cheek}{RGB}{255, 150, 140}
\newcommand{\KidFace}{%
    \begin{scope}[shift={(path picture bounding box.center)}]
        \fill[hair] (-0.4, 0.1) rectangle (0.4, 0.4);
        \fill[hair] (0, 0.1) circle (0.1) (-0.2, 0.1) circle (0.1) (0.2, 0.1) circle (0.1);
        \fill[main] (-0.1, -0.03) circle (0.035) (0.1, -0.03) circle (0.035);
        \fill[cheek] (-0.19, -0.12) circle (0.045) (0.19, -0.12) circle (0.045);
        \draw[main, line width=0.6pt, line cap=round] (-0.08, -0.14) arc (200:340:0.085);
    \end{scope}%
}
\tikzset{
    belt color/.store in = \KnowBeltColor,
    belt color = beltorange,
    judoka/.style = {draw = \BandColor, line width = 1.1pt, double = white,
        double distance = 4pt, line cap = round, line join = round},
    torso/.style = {judoka, double distance = 7pt,
        postaction = {decorate, decoration = {markings, mark = at position 0.22 with
            {\draw[draw = \KnowBeltColor, line width = 2.2pt] (0, -4.6pt) -- (0, 4.6pt);}}}},
    head/.style = {fill = skin, draw = \BandColor, line width = 1.1pt, path picture = {\KidFace}},
    uke/.style = {draw = \BandColor!70, double = \BandColor!18, belt color = beltyellow},
    ukehead/.style = {head, draw = \BandColor!70},
    mat/.style = {draw = \BandColor!35, line width = 4pt, line cap = round},
    motion/.style = {draw = orange, line width = 1.2pt, -{Stealth[length=2.5mm]}},
    impact/.style = {draw = orange, line width = 1pt, line cap = round}
}
\usetikzlibrary{arrows.meta}

% \KnowPage{TITLE}{SUBTITLE}{IMAGE FILE}{TIKZ PICTURE}{TEXT}
% The photo images/IMAGE FILE is used when it exists, otherwise the drawing.
\newcounter{knowstep}
\newsavebox{\KnowImageBox}
% Consecutive "da sapere" pages share a single index entry
\newcommand{\KnowIndexEntry}{COSA DEVO SAPERE}
\NewDocumentCommand{\KnowPage}{m m m m +m}{%
    \iflicense@know
        \clearpage
        \NextBandColor
    \else
        \LicenseSection{\KnowIndexEntry}%
    \fi
    \global\license@knowtrue
    \setcounter{knowstep}{0}%
    \PageTitle{#1}%
    \vfill
    {\centering
        \begin{tikzpicture}%
            \IfFileExists{images/#3}{%
                % The photo fills the whole frame (cropped, without distortion)
                \sbox{\KnowImageBox}{\includegraphics[width=\dimexpr\textwidth-6mm\relax]{#3}}%
                \ifdim\ht\KnowImageBox<\KnowPictureHeight
                    \sbox{\KnowImageBox}{\includegraphics[height=\KnowPictureHeight]{#3}}%
                \fi
                \begin{scope}
                    \clip[rounded corners=3mm] (0,0) rectangle (\textwidth-6mm, \KnowPictureHeight);
                    \node[inner sep=0pt] at (0.5\textwidth-3mm, 0.5\KnowPictureHeight)
                        {\usebox{\KnowImageBox}};%
                \end{scope}%
            }{%
                \begin{scope}[shift={({(\textwidth-6mm-8cm)/2}, 0.2cm)}]
                    \draw[mat] (0.2, 0.3) -- (7.8, 0.3);
                    #4
                \end{scope}%
            }%
            \draw[draw=\BandColor, line width=1pt, rounded corners=3mm]
                (0,0) rectangle (\textwidth-6mm, \KnowPictureHeight);%
        \end{tikzpicture}\par}%
    \vfill
    {\centering
        \begin{minipage}{\dimexpr\textwidth-8mm\relax}%
            \KnowFont
            {\HeaderFont\color{\BandColor}\MakeUppercase{#2}\par}%
            \vspace{3mm}%
            #5%
        \end{minipage}\par}%
    \vfill
}

% \KnowStep{TEXT}: numbered step in a colored circle
\newcommand{\KnowStep}[1]{%
    \stepcounter{knowstep}%
    \par\noindent
    \makebox[7mm][l]{%
        \tikz[baseline=(step.base)]\node[
            circle, fill = \BandColor, text = white,
            minimum size = 5.5mm, inner sep = 0pt,
            font = \HeaderFont
        ] (step) {\theknowstep};%
    }%
    \parbox[t]{\dimexpr\linewidth-7mm\relax}{\raggedright #1}\par
    \vspace{2mm}%
}

\newcommand{\beltknot}{%
    \KnowPage{IL NODO DELLA CINTURA}{Obi}{techniques/nodo.jpeg}{%
        % Belt across the picture, knot in the middle, two tails
        \draw[draw=\BandColor, line width=9pt] (0.6, 3.0) -- (7.4, 3.0);
        \draw[draw=\BandColor, line width=9pt, line cap=round] (4.0, 3.0) -- (2.9, 1.0);
        \draw[draw=\BandColor, line width=9pt, line cap=round] (4.0, 3.0) -- (5.1, 1.0);
        \fill[fill=\BandColor] (4.0, 3.0) circle (0.42);
        \draw[draw=white, line width=1pt] (3.7, 3.25) -- (4.3, 2.75);
    }{%
        \KnowStep{Appoggia il centro della cintura sulla pancia.}
        \KnowStep{Gira i due capi dietro la schiena e riportali davanti.}
        \KnowStep{Infila un capo sotto i due giri di cintura, dal basso verso l'alto.}
        \KnowStep{Fai il nodo e tira forte: le due code devono essere lunghe uguali!}
    }%
}

\newcommand{\bow}{%
    \KnowPage{IL SALUTO}{Rei}{techniques/saluto.jpeg}{%
        % Two judoka bowing to each other
        \draw[judoka] (1.85, 0.45) -- (2.0, 1.8) -- (2.15, 0.45);
        \draw[torso] (2.0, 1.8) -- (2.85, 2.55);
        \draw[judoka] (2.8, 2.5) -- (2.35, 1.5);
        \fill[head] (3.12, 2.8) circle (0.32);
            \draw[judoka, uke] (6.15, 0.45) -- (6.0, 1.8) -- (5.85, 0.45);
            \draw[torso, uke] (6.0, 1.8) -- (5.15, 2.55);
            \draw[judoka, uke] (5.2, 2.5) -- (5.65, 1.5);
            \fill[ukehead] (4.88, 2.8) circle (0.32);
    }{%
        Nel judo ci si saluta con un inchino: vuol dire \emph{grazie} e \emph{rispetto}.\par
        \vspace{3mm}%
        \KnowStep{Saluta quando sali e quando scendi dal tatami.}
        \KnowStep{Saluta il maestro all'inizio e alla fine della lezione.}
        \KnowStep{Saluta il compagno prima e dopo aver giocato insieme.}
    }%
}

\newcommand{\backfall}{%
    \KnowPage{USHIRO-UKEMI}{Caduta all'indietro}{techniques/ushiro-ukemi.jpeg}{%
        % Rolled on the back, chin on the chest, arms beating the mat
        \draw[torso] (4.6, 0.75) -- (3.4, 1.0);
        \fill[head] (3.1, 1.32) circle (0.32);
        \draw[judoka] (4.6, 0.75) -- (5.3, 1.9) -- (6.2, 2.1);
        \draw[judoka] (4.6, 0.75) -- (5.1, 2.0) -- (5.9, 2.6);
        \draw[judoka] (3.45, 1.0) -- (4.1, 0.42);
        \draw[impact] (4.35, 0.6) -- (4.65, 0.85);
        \draw[impact] (4.4, 0.45) -- (4.8, 0.5);
        \draw[motion] (5.6, 3.6) arc (60:150:1.4);
    }{%
        \KnowStep{Siediti con le gambe piegate e le braccia in avanti.}
        \KnowStep{Mento sul petto: guarda la cintura!}
        \KnowStep{Rotola indietro sulla schiena, rotondo come una palla.}
        \KnowStep{Batti forte le braccia sul tatami.}
    }%
}

\newcommand{\sidefall}{%
    \KnowPage{YOKO-UKEMI}{Caduta laterale}{techniques/yoko-ukemi.jpeg}{%
        % On the side, one arm beating the mat
        \draw[torso] (4.6, 0.8) -- (3.4, 1.0);
        \fill[head] (3.1, 1.32) circle (0.32);
        \draw[judoka] (3.4, 1.0) -- (2.35, 0.42);
        \draw[judoka] (4.6, 0.8) -- (5.6, 1.3) -- (6.5, 0.9);
        \draw[judoka] (4.6, 0.8) -- (5.7, 0.75) -- (6.6, 0.5);
        \draw[impact] (2.0, 0.7) -- (1.75, 0.95);
        \draw[impact] (2.2, 0.8) -- (2.15, 1.15);
        \draw[motion] (5.6, 3.6) arc (60:150:1.4);
    }{%
        \KnowStep{Alza il braccio davanti a te, dal lato in cui cadi.}
        \KnowStep{Mento sul petto e scivola giù sul fianco.}
        \KnowStep{Batti il braccio sul tatami, vicino al corpo.}
        \KnowStep{Le gambe restano un po' aperte, senza incrociarle.}
    }%
}

\newcommand{\roll}{%
    \KnowPage{LA CAPOVOLTA}{Rotolare in avanti}{techniques/capovolta.jpeg}{%
        % Crouching, rolling like a ball, standing up happy
        \draw[judoka] (1.55, 0.45) -- (1.85, 1.0) -- (1.3, 1.2);
        \draw[torso] (1.3, 1.2) -- (1.95, 1.7);
        \draw[judoka] (1.95, 1.7) -- (2.35, 0.45);
        \fill[head] (2.3, 1.95) circle (0.3);
        \draw[draw=\BandColor, line width=5pt] (4.0, 1.25) circle (0.7);
        \fill[head] (4.0, 1.25) circle (0.28);
        \draw[motion] (2.6, 2.4) to[bend left=50] (3.5, 2.5);
        \draw[motion] (4.5, 2.5) to[bend left=50] (5.4, 2.4);
        \draw[judoka] (6.4, 0.45) -- (6.6, 1.5) -- (6.8, 0.45);
        \draw[torso] (6.6, 1.5) -- (6.6, 2.55);
        \draw[judoka] (6.6, 2.5) -- (6.1, 3.3);
        \draw[judoka] (6.6, 2.5) -- (7.1, 3.3);
        \fill[head] (6.6, 2.92) circle (0.3);
    }{%
        \KnowStep{Accovacciati e appoggia le mani sul tatami.}
        \KnowStep{Mento sul petto: guarda la pancia!}
        \KnowStep{Spingi con i piedi e rotola sulla schiena.}
        \KnowStep{Alla fine alzati in piedi!}
    }%
}

\newcommand{\ukiotoshi}{%
    \KnowPage{UKI-OTOSHI}{Caduta fluttuante}{techniques/uki-otoshi.jpeg}{%
        % Tori stays standing and turns, uke rolls forward over the pull
        \draw[judoka] (4.7, 0.45) -- (5.0, 1.55) -- (5.35, 0.45);
        \draw[torso] (5.0, 1.55) -- (4.85, 2.55);
        \fill[head] (4.8, 2.92) circle (0.32);
        \draw[judoka] (4.85, 2.5) -- (4.1, 1.75);
        \draw[judoka] (4.85, 2.4) -- (3.95, 2.25);
        \draw[torso, uke] (3.55, 2.6) -- (2.75, 1.75);
        \fill[ukehead] (2.5, 1.48) circle (0.32);
        \draw[judoka, uke] (3.55, 2.6) -- (3.95, 3.45) -- (3.75, 4.2);
        \draw[judoka, uke] (3.55, 2.6) -- (3.3, 3.5) -- (2.95, 4.1);
        \draw[judoka, uke] (2.8, 1.8) -- (4.0, 1.8);
        \draw[motion] (4.4, 4.3) arc (80:190:1.7);
        \draw[motion] (5.7, 0.75) arc (-20:200:0.7 and 0.25);
    }{%
        \KnowStep{Prendi il judogi del compagno: manica e bavero.}
        \KnowStep{Resta in piedi e ruota il corpo, facendo un passo indietro.}
        \KnowStep{Tira le mani verso il basso, come se girassi un volante.}
        \KnowStep{Il compagno rotola in avanti e fa la sua caduta.}
    }%
}

\newcommand{\ogoshi}{%
    \KnowPage{O-GOSHI}{Grande proiezione d'anca}{techniques/o-goshi.jpeg}{%
        % Tori turns with bent knees, uke goes over the hip
        \draw[judoka] (3.4, 0.45) -- (3.7, 1.05) -- (4.0, 1.6);
        \draw[judoka] (4.6, 0.45) -- (4.3, 1.05) -- (4.0, 1.6);
        \draw[torso] (4.0, 1.6) -- (3.1, 2.15);
        \fill[head] (2.8, 2.38) circle (0.32);
            \draw[torso, uke] (4.6, 2.65) -- (3.4, 3.05);
            \fill[ukehead] (3.05, 3.2) circle (0.32);
            \draw[judoka, uke] (4.6, 2.65) -- (5.5, 3.3) -- (6.2, 3.8);
            \draw[judoka, uke] (4.6, 2.65) -- (5.6, 3.0) -- (6.4, 3.35);
        \draw[judoka] (3.15, 2.15) -- (4.45, 2.45);
        \draw[motion] (6.9, 3.2) arc (20:-70:1.0);
    }{%
        \KnowStep{Prendi la manica del compagno con una mano.}
        \KnowStep{Con l'altro braccio abbraccialo intorno alla vita.}
        \KnowStep{Gira e metti l'anca davanti a lui, con le ginocchia piegate.}
        \KnowStep{Alza l'anca e tira: il compagno fa la caduta!}
    }%
}
