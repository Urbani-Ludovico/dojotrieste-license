\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{licensecover}[2026/12/01 Latex class for Dojo Trieste license cover]

\RequirePackage{core}


% ========================================%
% OPTIONS                                 %
% ========================================%

\RequirePackage{kvoptions}

\SetupKeyvalOptions{
    family=options,
    prefix=option@
}

\DeclareStringOption{Age}

\ProcessKeyvalOptions*


% ========================================%
% CLASS EXTENSION                         %
% ========================================%

\LoadClass[
    oneside
]{minimal}

% ========================================%
% PAPER SETTINGS                          %
% ========================================%

\RequirePackage[
    a5paper,
    landscape,
    margin = 5mm
]{geometry}

\PageSetting{}

\Colors{}
\pagecolor{blue}
\color{orange}


% ========================================%
% CONTENT                                 %
% ========================================%

\RequirePackage{graphicx}
\graphicspath{{images/}}

\RequirePackage{tikz}
\RequirePackage{tikzpagenodes}
\usetikzlibrary{calc}

% Padding between the box border and its content
\newlength{\CoverPadding}
\setlength{\CoverPadding}{5mm}

\AtBeginDocument{%
    \begin{tikzpicture}[remember picture, overlay]%
        \coordinate (BL) at ([xshift=5mm, yshift=5mm] current page.south);%
        \coordinate (TR) at ([xshift=-5mm, yshift=-5mm] current page.north east);%
        \path let \p1 = ($(TR)-(BL)$) in
            node[
                draw = orange,
                text = orange,
                line width = 1mm,
                rounded corners = 5mm,
                inner sep = 0pt,
                minimum width = \x1,
                minimum height = \y1,
                anchor = south west
            ] at (BL) {%
                \parbox[c][\dimexpr\y1-2\CoverPadding\relax][t]{\dimexpr\x1-2\CoverPadding\relax}{%
                    \centering\bfseries%
                    \includegraphics[height=3cm]{logo-white.pdf}\par%
                    \vspace{5mm}%
                    {\fontsize{18pt}{21.6pt}\selectfont A.S.D. DOJO Trieste\par}%
                    \vfill%
                    {\fontsize{12pt}{14.4pt}\selectfont Libretto personale del\par}%
                    \vspace{5mm}%
                    {\fontsize{26pt}{31.2pt}\selectfont SOCIO\par}%
                    \ifx\option@Age\@empty\else%
                        \vspace{5mm}%
                        {\fontsize{12pt}{14.4pt}\selectfont \option@Age\par}%
                    \fi%
                    \vfill\vfill%
                    \includegraphics[height=1cm]{fijlkam-white.pdf}\par%
                    {\mdseries Associazione sportiva affiliata\\%
                    alla FIJLKAM e al CONI\par}%
                }%
            };%
    \end{tikzpicture}%
}
