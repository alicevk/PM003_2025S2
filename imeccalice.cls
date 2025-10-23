% imeccarticle.cls
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{imeccalice}[2025/05/25 edited by Alice Kageyama]

\LoadClassWithOptions{book}

\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx}
\RequirePackage{unicamplogo}
\RequirePackage{imecclogo}
\RequirePackage{amsthm}
\RequirePackage{xcolor}
\RequirePackage{lmodern}
\RequirePackage{titlesec}


% Chapter and section formatting

\titleformat{\chapter}[display]
  {\normalfont\huge\bfseries} % Formatação do texto (ex: negrito, tamanho huge)
  {}                         % Nenhum texto antes do título (como "Capítulo")
  {0pt}                      % Espaço entre o prefixo e o título (irrelevante aqui)
  {\Huge}                    % Código aplicado diretamente ao nome do capítulo

\titlespacing*{\chapter}
  {0pt}                      % Espaço à esquerda
  {0pt}                     % Espaço ANTES do título
  {15pt}                     % Espaço DEPOIS do título

\newcounter{aulacounter}

\newcommand{\aula}[1]{%
  \refstepcounter{aulacounter}
  \chapter*{Aula \theaulacounter\ (#1)}% Cria o capítulo sem número
  \addcontentsline{toc}{chapter}{Aula \theaulacounter\ (#1)}% Adiciona ao sumário
}

\newcommand{\topico}[1]{%
  \section*{#1}% Cria a seção sem número
  \addcontentsline{toc}{section}{#1}% Adiciona ao sumário
}

% Appendix chapter(s)
\newcommand{\appendixChap}[1]{%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{#1}%
}

% Theorem environments specifics
\newtheoremstyle{myplain}
  {10pt} % Space above
  {10pt} % Space below 
  {\itshape} % Body font (normal, not italic)
  {} % Indent amount
  {\bfseries} % Theorem head font
  {:} % Punctuation after theorem head
  {5pt plus 1pt minus 1pt} % Space after theorem head
  {} % Theorem head spec

\newtheoremstyle{mydem}
  {10pt} % Space above
  {10pt} % Space below 
  {\normalfont} % Body font (normal, not italic)
  {} % Indent amount
  {\itshape \bfseries} % Theorem head font
  {:} % Punctuation after theorem head
  {5pt plus 1pt minus 1pt} % Space after theorem head
  {} % Theorem head spec

\theoremstyle{myplain} % Apply this style by default

\newtheorem{teo}{Teorema}[aulacounter]
\newtheorem{prop}[teo]{Proposição}
\newtheorem{lema}[teo]{Lema}
\newtheorem{coro}[teo]{Corolário}
\newtheorem{ex}[teo]{Exemplo}
\newtheorem{defi}[teo]{Definição}

\newenvironment{exercicio}[1]{\par\addvspace{\topsep}\noindent\textbf{Exercício #1: }}{\par\addvspace{2\topsep}}

% Indented dem environment
\theoremstyle{mydem}
\newtheorem*{dem}{$\cdot$Demonstração}
\usepackage{etoolbox}
\AtBeginEnvironment{dem}{\list{}{\leftmargin=2cm}\item\relax}
\AtEndEnvironment{dem}{\endlist}

% Red commenting
\newcommand{\red}[1]{\textcolor{red}{#1}}

% Page geometry (matches imeccletter.cls)
\geometry{
  left=2.5cm,
  right=2.5cm,
  top=1.5cm,
  bottom=2cm,
  includehead=true,
  headheight=50pt,
  headsep=30pt
}

% Font definitions (matches original)
\DeclareFixedFont{\headerfonti}{T1}{\sfdefault}{bx}{n}{12}
\DeclareFixedFont{\headerfontii}{T1}{\sfdefault}{bx}{n}{12}

% Header setup
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}

% Exact header replication
\fancyhead[L]{
  \begin{tabular}{@{}l@{\hspace{1ex}}l@{\hspace{1em}}l@{}}
    \unicamplogol[small] & \imecclogo &
    \begin{tabular}[b]{@{}l@{}}
      \headerfonti \MakeUppercase{Universidade Estadual de Campinas} \\
      \headerfontii Instituto de Matemática, Estatística e \\
      \headerfontii Computação Científica
    \end{tabular}
  \end{tabular}
}

% Add page numbers
\fancyfoot[C]{\thepage}

% Redefine maketitle to work with this style
\renewcommand{\maketitle}{
  \begin{center}
    {\LARGE\bfseries \@title \par}
    \vskip 1em
    {\large \@author \par}
    \vskip 1em
    {\large \@date}
  \end{center}
  \par\vskip 1.5em
}
\endinput