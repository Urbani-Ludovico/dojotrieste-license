\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{licensecover}[2026/12/01 Dojo Trieste license cover]

% Cover of the license booklet: A5 landscape, back cover on the left half
% and front cover on the right half, folded in the middle.
%
%   \documentclass[Age = {Fino a 12 anni}]{licensecover}
%   \begin{document}\end{document}


%========================================%
% OPTIONS                                %
%========================================%

\RequirePackage{kvoptions}

\SetupKeyvalOptions{
    family=options,
    prefix=option@
}

% Age group shown in a badge on the front cover (empty: no badge)
\DeclareStringOption{Age}

\ProcessKeyvalOptions*


%========================================%
% CLASS                                  %
%========================================%

\LoadClass[oneside]{minimal}

%========================================%
% PAPER SETTINGS                         %
%========================================%

\RequirePackage[
    a5paper,
    landscape,
    margin = 5mm
]{geometry}

\RequirePackage{core}

\AtEndPreamble{%
    \RequirePackage{hyperref}%
    \hypersetup{
        pdftitle = {Libretto personale del socio - Copertina},
        pdfauthor = {A.S.D. Dojo Trieste}
    }%
}

\pagecolor{blue}
\color{orange}


%========================================%
% FONT SIZES                             %
%========================================%

\newcommand{\CoverHuge}{\fontsize{26pt}{31.2pt}\selectfont}    % SOCIO
\newcommand{\CoverLarge}{\fontsize{18pt}{21.6pt}\selectfont}   % association name
\newcommand{\CoverMedium}{\fontsize{14pt}{16.8pt}\selectfont}  % judo principles
\newcommand{\CoverNormal}{\fontsize{12pt}{14.4pt}\selectfont}  % subtitle, badge
\newcommand{\CoverSmall}{\fontsize{9pt}{10.8pt}\selectfont}    % quote, notes


%========================================%
% LENGTHS                                %
%========================================%

\newlength{\CoverMargin}     % distance of the boxes from border and fold
\setlength{\CoverMargin}{5mm}
\newlength{\CoverPadding}    % distance between box border and content
\setlength{\CoverPadding}{5mm}


%========================================%
% ELEMENTS                               %
%========================================%

% \CoverBox{BOTTOM LEFT}{TOP RIGHT}{CONTENT}
% Rounded orange box between two coordinates. The content is in a \parbox
% of the same size, so \vfill can be used inside.
\newcommand{\CoverBox}[3]{%
    \path let \p1 = ($(#2)-(#1)$) in
        node[
            draw = orange,
            text = orange,
            line width = 1mm,
            rounded corners = 5mm,
            inner sep = 0pt,
            minimum width = \x1,
            minimum height = \y1,
            anchor = south west
        ] at (#1) {%
            \parbox[c][\dimexpr\y1-2\CoverPadding\relax][t]{\dimexpr\x1-2\CoverPadding\relax}{%
                \centering\bfseries
                #3%
            }%
        };%
}

% Short orange separator line
\newcommand{\CoverSeparator}{%
    {\color{orange}\rule{15mm}{0.6pt}}\par
}

% Orange rounded badge with blue text. It is built in a box before the main
% picture: a tikzpicture nested inside a node would inherit its options.
\newsavebox{\CoverBadgeBox}
\newcommand{\MakeCoverBadge}[1]{%
    \sbox{\CoverBadgeBox}{%
        \tikz\node[
            fill = orange,
            text = blue,
            rounded corners = 2mm,
            inner xsep = 4mm,
            inner ysep = 1.5mm,
            font = \CoverNormal\bfseries
        ] {#1};%
    }%
}
\newcommand{\CoverBadge}{\usebox{\CoverBadgeBox}\par}


%========================================%
% CONTENT                                %
%========================================%

\newcommand{\BackCover}{%
    \vfill
    {\CoverSmall\mdseries
        Il judo è la via\\più efficace per utilizzare\\la forza fisica e mentale.\par
        \vspace{3mm}%
        \itshape Jigoro Kano\par}%
    \vspace{6mm}%
    \CoverSeparator
    \vspace{6mm}%
    {\CoverMedium SEIRYOKU ZENYO\par}%
    \vspace{2mm}%
    {\CoverSmall\mdseries Il miglior impiego dell'energia\par}%
    \vspace{4mm}%
    {\CoverMedium JITA KYOEI\par}%
    \vspace{2mm}%
    {\CoverSmall\mdseries Tutti insieme per progredire\par}%
    \vfill
}

\newcommand{\FrontCover}{%
    \includegraphics[height=3cm]{logo-white.pdf}\par
    \vspace{4mm}%
    {\CoverLarge A.S.D. DOJO Trieste\par}%
    \vfill
    {\CoverNormal Libretto personale del\par}%
    \vspace{2mm}%
    {\CoverHuge SOCIO\par}%
    \ifx\option@Age\@empty\else
        \vspace{4mm}%
        \CoverBadge
    \fi
    \vfill\vfill
    \includegraphics[height=1cm]{fijlkam-white.pdf}\par
    \vspace{1mm}%
    {\CoverSmall\mdseries Associazione sportiva affiliata\\alla FIJLKAM e al CONI\par}%
}

\AtBeginDocument{%
    \MakeCoverBadge{\option@Age}%
    \begin{tikzpicture}[remember picture, overlay]%
        % Back cover: left half
        \coordinate (BackBL) at ([xshift=\CoverMargin, yshift=\CoverMargin] current page.south west);%
        \coordinate (BackTR) at ([xshift=-\CoverMargin, yshift=-\CoverMargin] current page.north);%
        \CoverBox{BackBL}{BackTR}{\BackCover}%
        % Front cover: right half
        \coordinate (FrontBL) at ([xshift=\CoverMargin, yshift=\CoverMargin] current page.south);%
        \coordinate (FrontTR) at ([xshift=-\CoverMargin, yshift=-\CoverMargin] current page.north east);%
        \CoverBox{FrontBL}{FrontTR}{\FrontCover}%
    \end{tikzpicture}%
}
