# Author: Pei-Yao Chen
# Affiliation: University of Electronic Science and Technology of China
# Date: 2026-11-28 15:05:33
# LastEditTime: 2026-11-28 15:05:33
# Description: Configure incremental XeLaTeX and Biber builds for the response letter.

@default_files = ('response_letter.tex');
$pdf_mode = 5;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error %O %S';

# latexmk detects biblatex's BCF file and invokes Biber when required.
