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
	\mycall{MY0CALL}% your callsign
	\mycqzone{24}% your CQ zone
	\myituzone{44}% your ITU zone
	\myaddress{Type Some Address here.}% your address, QSL mailing address is better.
	
	
	\tocall{SAM1PLE}
	
	% By default, the card is a QSL, phrase "Confirming our QSL(s)" is shown on the top-right. if you want to confirm a SWL card, please add command "\swl", then the phrase "Confirming our QSL(s)" will change to "Confirming your SWL(s)"
	%\swl
	
	\makeqsltitle
	
	% Add QSO(s) between \begin{qsllist} and \end{qsllist} with Date, UTC, Frequency, Mode, RST and Note, separated with &. If either is not used, just leave it blank, but symbol & should not be deleted.
	\begin{qsllist}
		20261205 & 1145 & 14.270 & SSB & 59+10 &\\
		20261205 & 1150 & 14.023 & CW & 579 &\\
		20261205 & 1314 & ISS & FM & 59 & Grid ON80\\
	\end{qsllist}
	
	% By default, phrase "TNX" is shown below the QSO table. If you need the other one to reply your card, please add command "\pse", then the phrase "TNX" will change to "PSE UR QSL".
	%\pse
	
	% You can add some remarks here, then the remarks will show downwards. If no remarks wanted, just comment it.
	\remarks{芝士一个测试}
	
	\makeqslend
	
\end{document}
```
Or, more conveniently, just download QSLTest.tex, modify it and build it in your latex.
