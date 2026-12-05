\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hamqsl}[20261205]
\LoadClass{article}   % inherit from article

% ---- custom settings ----
\RequirePackage{geometry}
\RequirePackage[absolute,overlay]{textpos}
\RequirePackage{calc}
\RequirePackage{bm}

\RequirePackage{amsmath}
\RequirePackage{slashed}

\def\leftSpace{0.5cm}

\geometry{
	paperwidth=140mm, 
	paperheight=90mm,
	left=\leftSpace, 
	right=\leftSpace,
	top=\leftSpace,
	bottom=0cm
}

% textbox
\setlength{\TPHorizModule}{\textwidth}
\setlength{\TPVertModule}{\textheight}

\setlength{\parindent}{0cm}

\pagestyle{empty}

% ---- user‑level commands ----
\newcommand\mycall[1]{\def\mycallInst{#1}}
\newcommand\mycqzone[1]{\def\mycqInst{#1}}
\newcommand\myituzone[1]{\def\myituInst{#1}}
\newcommand\tocall[1]{\def\tocallInst{#1}}
\newcommand\remarks[1]{Remarks: {#1}}
\newcommand\myaddress[1]{\def\myAddr{#1}}

\newcommand\zero{$\slashed{0}$}

\newif\ifswl
\newif\ifpse

\newcommand\swl{\swltrue}
\newcommand\pse{\psetrue}

\newenvironment{qsllist}
{
	\begin{tabular}{p{2cm}p{1cm}p{2cm}p{1cm}p{1cm}p{\paperwidth-10.5cm}}
		\hline
		Date & UTC & Freq./Sat. & Mode & RST & Note\\
		\hline
}
{
		\hline
	\end{tabular}
	\vspace{1mm}
	
	\ifpse
		PSE UR QSL
	\else
		TNX
	\fi
	\hfill VY 73 OP\underline{\hspace{3cm}}
}

\newcommand\makeqsltitle{
	{\Huge\mycallInst}
	\begin{textblock*}{5cm}(\paperwidth-5cm-\leftSpace,0.5cm)
		\hfill CQ Zone \mycqInst
		
		\hfill ITU Zone \myituInst
	\end{textblock*}
	
		\rule{\textwidth}{1pt}
	
		To: {\Large\tocallInst}\hfill Confirming
		\ifswl
			your SWL(s)
		\else
			our QSL(s)
		\fi
}

\newcommand\makeqslend{

	\vfill
	\rule{\textwidth}{1pt}
	Address: \myAddr
	
}
\endinput