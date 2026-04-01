\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{exam}[2026/03/24 UNI GOD FIXED]

\LoadClass[12pt]{article}

% ------------------------
% 📦 PAQUETES
% ------------------------
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\RequirePackage{geometry}
\RequirePackage{amsmath, amssymb, amsfonts}
\RequirePackage{mathtools}
\RequirePackage{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{tcolorbox}
\RequirePackage{enumitem}
\RequirePackage{hyperref}
\RequirePackage{cancel}
\RequirePackage{tikz}
\RequirePackage[spanish, es-noshorthands]{babel}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\tcbuselibrary{theorems}


\geometry{margin=2cm}
\usetikzlibrary{angles, quotes, calc, intersections}
\DeclareMathOperator{\seno}{seno}
\DeclareMathOperator{\coseno}{coseno}
\DeclareMathOperator{\arcoseno}{arcoseno}

% ------------------------
% 🎛️ MODOS
% ------------------------
\newif\ifsolutions
\solutionsfalse % EXAMEN por defecto

\newcommand{\solucionario}{\solutionstrue}
\renewcommand{\CancelColor}{\color{solcolor}}

% ------------------------
% 🎨 COLORES
% ------------------------
\definecolor{main}{HTML}{1976D2}      % Azul medio
\definecolor{accent}{HTML}{D32F2F}    % Rojo oscuro
\definecolor{solcolor}{HTML}{388E3C}  % Verde bosque
\definecolor{boxbg}{HTML}{F5F5F5}     % Gris claro
% Forzar matemáticas grandes en soluciones
\newcommand{\mathbig}{\everymath{\displaystyle}}

% ------------------------
% 📄 HEADER / FOOTER
% ------------------------
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\@universidad}
\fancyhead[C]{\@curso}
\fancyhead[R]{\@date}
\fancyfoot[C]{\thepage}

% 🔧 FIX fancyhdr warning
\setlength{\headheight}{15pt}

% ------------------------
% 🧠 DATOS
% ------------------------
\newcommand{\curso}[1]{\def\@curso{#1}}
\newcommand{\universidad}[1]{\def\@universidad{#1}}
\newcommand{\tiempo}[1]{\def\@tiempo{#1}}
\newcommand{\puntaje}[1]{\def\@puntaje{#1}}

\def\@curso{}
\def\@universidad{}
\def\@tiempo{}
\def\@puntaje{}

% ------------------------
% 🏷️ TÍTULO
% ------------------------
\renewcommand{\maketitle}{
    \begin{center}
        {\Large \textbf{\@universidad}}\\[4pt]
        {\large \@curso}\\[6pt]
        {\LARGE \textbf{\@title}}\\[6pt]
        \ifsolutions
        {\color{solcolor}\textbf{SOLUCIONARIO}}\\[4pt]
        \fi
        \@date
    \end{center}

    %\vspace{6pt}
    %\hrule
    %\vspace{6pt}

    \noindent
    % \textbf{Tiempo:} \@tiempo \hfill
    %\textbf{Puntaje:} \@puntaje

    %\vspace{6pt}
    %\hrule
    %\vspace{10pt}
}

% ------------------------
% 🔢 PREGUNTAS
% ------------------------
\newcounter{pregunta}

\newcommand{\pregunta}{
    \stepcounter{pregunta}
    \vspace{10pt}
    \noindent
    \textbf{\color{main}Problema \thepregunta. }
}

% ------------------------
% 🔘 ALTERNATIVAS (ESTABLE)
% ------------------------
\newenvironment{alternativas}{
    \begin{enumerate}
    \renewcommand{\labelenumi}{\textbf{\Alph{enumi}.}}
    \setlength{\itemsep}{6pt}
    \everymath{\displaystyle}
}{
    \end{enumerate}
}
% ------------------------
% 🟩 SOLUCIONES (FIX REAL)
% ------------------------

\newenvironment{sol}{
    \ifsolutions
    \vspace{10pt}
    \noindent\textbf{\color{solcolor}Solución:}
    \par
    \mathbig
}{
    \vspace{10pt}
    \fi
}

% ------------------------
% 🧠 DESARROLLO PASO A PASO
% ------------------------
\newenvironment{desarrollo}{
    \mathbig
    \begin{enumerate}[
        label=\color{main}\textbf{Paso \arabic*:},
        leftmargin=*,
        itemsep=10pt,        % espacio entre pasos
        topsep=8pt          % espacio arriba/abajo
    ]
}{
    \end{enumerate}
}

% ------------------------
% 🧮 EXTRA
% ------------------------
\newcommand{\R}{\mathbb{R}}
\newenvironment{pasosgrafica}{
    \begin{enumerate}[label=\textbf{Paso \arabic*:}, leftmargin=*]
}{
    \end{enumerate}
}

\newtcbtheorem[number within=section]{mybox}{Fórmula}{%
    colback=blue!5,
    colframe=blue!50,
    fonttitle=\bfseries,
}{box}
