The card is very academic :)

## What's it?
It's a QSL layout template using LaTeX.
<img width="2058" height="1320" alt="image" src="https://github.com/user-attachments/assets/4db1e495-b6af-4661-a5e3-cfd992ff2dee" />

## How to use it?
Download hamqsl.cls file, copy to your .tex path, then add these code in your .tex file:

```latex
\documentclass{hamqsl}   % class supplied by the template
\usepackage[UTF8]{ctex}  % 如果用中文，请取消掉这一行的注释
\begin{document}
	
	% Your station info
	\mycall{MY\zero CALL}% your callsign
	% To use slashed zero, use command "\zero"
	\mycqzone{24}% your CQ zone
	\myituzone{44}% your ITU zone
	\myaddress{Type Some Address here.}% your address, QSL mailing address is better.
	
	
	\tocall{SAM1PLE}
	
	% By default, the card is a QSL, phrase "Confirming our QSL(s)" is shown on the top-right. if you want to confirm a SWL card, please add command "\swl", then the phrase "Confirming our QSL(s)" will change to "Confirming your SWL(s)"
	%\swl
	
	\makeqsltitle
	
	% Add QSO(s) between \begin{qsllist} and \end{qsllist} with Date, UTC, Frequency, Mode, RST and Note, separated with &. If either is not used, just leave it blank, but symbol & should not be deleted.
	\begin{qsllist}
		202612\zero5 & 1145 & 14.27\zero & SSB & 59+1\zero &\\
		202612\zero5 & 115\zero & 14.\zero23 & CW & 579 &\\
		202612\zero5 & 1314 & ISS & FM & 59 & Grid ON8\zero\\
	\end{qsllist}
	
	% By default, phrase "TNX" is shown below the QSO table. If you need the other one to reply your card, please add command "\pse", then the phrase "TNX" will change to "PSE UR QSL".
	%\pse
	
	% You can add some remarks here, then the remarks will show downwards. If no remarks wanted, just comment it.
	\remarks{八百标兵奔北坡，北坡炮兵并排跑。炮兵怕把标兵碰，标兵怕碰炮兵炮$$\nabla\cdot\bm D=\rho,\,\nabla\times\bm E=-\frac{\partial\bm B}{\partial t},\,\nabla\cdot\bm B=0,\,\nabla\times\bm H=\bm J+\frac{\partial\bm D}{\partial t}$$}
	
	\makeqslend
	
\end{document}
```
Or, more conveniently, just download QSLTest.tex, modify it and build it in your latex.

## Note
To use slashed zero, you can use the command ```\zero``` in LaTeX.
