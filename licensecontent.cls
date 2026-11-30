\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{licensecontent}[2026/12/01 Latex class for Dojo Trieste license content]

\RequirePackage{core}


% ========================================%
% CLASS EXTENSION                         %
% ========================================%

\LoadClass[
    twoside
]{book}


% ========================================%
% PAPER SETTINGS                          %
% ========================================%

\RequirePackage[
    a6paper,
    margin = 0.5cm,
    bottom = 0.8cm,
    footskip = 0.4cm
]{geometry}

% tocloft must be loaded before parskip (in \PageSetting), otherwise it bails out
\RequirePackage{tocloft}

\PageSetting{}

\Colors{}

% Other packages
\RequirePackage{tabularray}
\RequirePackage{textcomp}


% ========================================%
% FANCY STYLE                             %
% ========================================%

\RequirePackage{fancyhdr}

\fancypagestyle{std}{
    \fancyhf{}
    \renewcommand{\headrulewidth}{0pt}
    \fancyfoot[C]{-- \thepage\ --}
}


%========================================%
% TABLES                                 %
%========================================%

\newcommand{\StretchNRows}[1]{\dimexpr(
    \textheight 
    - 1.5cm % Title
    - 0.8cm % Header
    - \arrayrulewidth * (#1 + 3) % Horizontal lines
    - 2pt * (#1 + 2) % Vertical space between rows
)/#1\relax}

\NewTblrEnviron{logtable}
\SetTblrInner[logtable]{
    width = {\textwidth},
    rowsep = 0pt,
    rows = {
        valign = m,
        abovesep = 2pt
    },
    row{1} = {
        ht = 1.5cm,
        font = {\large\bfseries}
    },
    row{2} = {
        ht = 0.8cm
    },
    row{3-Z} = {
        ht = \StretchNRows{10}
    },
    hlines, vlines
}

\newcommand{\RowNumber}[1]{\inteval{\value{rownum}-2+#1}}


%========================================%
% TOC                                    %
%========================================%

\renewcommand{\contentsname}{}
\renewcommand{\cfttoctitlefont}{}
\renewcommand{\cftaftertoctitle}{}
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{0pt}


%========================================%
% DOCUMENT BEGIN                         %
%========================================%

\RequirePackage{tikz}
\RequirePackage{tikzpagenodes}

\AtBeginDocument{%
    \pagestyle{std}%

    \addcontentsline{toc}{chapter}{DATI SOCIO}%

    \tikz[remember picture, overlay]%
        \draw (current page text area.south west) rectangle (current page text area.north east);%

    \begin{center}%
        \textit{Associazione Sportiva Dilettantistica}\par%
        \vspace{2mm}%
        \textbf{\LARGE DOJO TRIESTE}%
    \end{center}%
    \vfill%
    \begin{center}%
        \begin{tikzpicture}%
            \draw (0,0) rectangle (35mm,45mm) node[midway, text opacity = 0.6] {FOTO};%
        \end{tikzpicture}%
    \end{center}%
    \vfill\vfill%
    \begin{tblr}{
        width = {\textwidth},
        colspec = {l X},
        hline{2-Y} = {solid},
        rows = {
            ht = 0.5cm,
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


%========================================%
% DOCUMENT END                           %
%========================================%

\RequirePackage{nextpage}


\AtEndDocument{
    \clearpage
    \tableofcontents
    \vfill
    \begin{center}
        \footnotesize
        Il presente libretto ha validità decennale dalla data di rilascio, deve essere conservato con cura dal socio e presentato su richiesta per la compilazione. \par
        In caso di smarrimento o spazio insufficiente, il socio è tenuto a richiedere una nuova copia.
    \end{center}
    \thispagestyle{empty}
}


%========================================%
% ELEMENTS                               %
%========================================%

\newcommand{\memberships}[1]{%
    \begin{logtable}{
        colspec = {c X[c] X[2, c]},
        column{1} = {
            leftsep = 1.5mm,
            rightsep = 1.5mm
        },
        cell{1}{1} = {c=3}{c},
        cell{3-Z}{1} = {cmd=\RowNumber{#1}}
    }
        ASSOCIAZIONI \\
        N. & {ANNO\\SOCIALE} & TIMBRO E FIRMA \\ \\ \\ \\ \\ \\ \\ \\ \\ \\ \\
    \end{logtable}%
}

\newcommand{\athlete}[1]{%
    \begin{logtable}{
        colspec = {c X[c] X[c] X[2, c]},
        column{1} = {
            leftsep = 1.5mm,
            rightsep = 1.5mm
        },
        cell{1}{1} = {c=4}{c},
        cell{3-Z}{1} = {cmd=\RowNumber{#1}}
    }
        STORICO ATLETA \\
        N. & {ANNO\\SPORTIVO} & SETTORE & TIMBRO E FIRMA \\ \\ \\ \\ \\ \\ \\ \\ \\ \\ \\
    \end{logtable}%
}

\newcommand{\belts}{%
    \begin{logtable}{
        colspec = {c X[2, c] X[3, c]},
        cell{1}{1} = {c=3}{c}
    }
        GRADUAZIONI \\
        CINTURA & DATA & FIRMA \\
        BIANCA \\
        {BIANCA\\GIALLA} \\
        GIALLA \\
        {GIALLA\\ARANCIONE} \\
        ARANCIONE \\
        {ARANCIONE\\VERDE} \\
        VERDE \\
        {VERDE\\BLU} \\
        BLU \\
        MARRONE
    \end{logtable}%
}

\newcommand{\criterium}[1]{%
    \begin{logtable}{
        colspec = {c X[c] X[c] c X[c]},
        column{1} = {
            leftsep = 1.5mm,
            rightsep = 1.5mm
        },
        row{3-Z} = {
            ht = \StretchNRows{5}
        },
        cell{1}{1} = {c=5}{c},
        cell{3-Z}{1} = {cmd=\RowNumber{#1}}
    }
        CRITERIUM \\
        N. & DATA & TAPPA & RES & LOGO\@. \\ \\ \\ \\ \\ \\
    \end{logtable}%
}

\newcommand{\competitions}[1]{%
    \begin{logtable}{
        colspec = {c X[c] X[2, c] c},
        column{1} = {
            leftsep = 1.5mm,
            rightsep = 1.5mm
        },
        cell{1}{1} = {c=4}{c},
        cell{3-Z}{1} = {cmd=\RowNumber{#1}}
    }
        GARE \\
        N. & {DATA E\\LUOGO} & COMPETIZIONE & RES\@. \\ \\ \\ \\ \\ \\ \\ \\ \\ \\ \\
    \end{logtable}%
}

\newcommand{\activity}[1]{%
    \begin{logtable}{
        colspec = {c X[c] X[2, c]},
        column{1} = {
            leftsep = 1.5mm,
            rightsep = 1.5mm
        },
        cell{1}{1} = {c=3}{c},
        cell{3-Z}{1} = {cmd=\RowNumber{#1}}
    }
        ATTIVITÀ \\
        N. & {DATA E\\LUOGO} & EVENTO \\ \\ \\ \\ \\ \\ \\ \\ \\ \\ \\
    \end{logtable}%
}
