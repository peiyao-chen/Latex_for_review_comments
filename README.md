English | [中文](chinese_doc.md)

# ReplyTeX: A Simplified Response Letter Template

This is a simplified fork of [NeuroDong/Latex_for_review_comments](https://github.com/NeuroDong/Latex_for_review_comments), which builds on [Journal-Response-Letter-Template-Latex](https://github.com/shellywhen/Journal-Response-Letter-Template-Latex). Thanks to the upstream authors for the original template and its subsequent improvements.

This fork keeps the comment boxes, response environments, manuscript-change excerpts, and per-reviewer references, while simplifying the letter layout.

## Changes in this fork

- Put the letter heading, manuscript number, paper title, and opening letter on the same page; remove the separate title page and table of contents.
- Align manuscript metadata in a borderless two-column table, including continuation lines of long titles.
- Use `#2050D0` for the opening letter, author responses, and links; keep `Response:` flush left.
- Style response headings at 14 pt with bold small capitals and an underline, while allowing arbitrary heading text.
- Use the open-source TeX Gyre Heros Bold (Helvetica/Arial-like) for the main `Response Letter` title.
- Support three font presets: `termes` (default), `cm` (Computer Modern/Latin Modern), and `xits`; each selects a matching Unicode math font. Code uses Latin Modern Mono.
- Use 11 pt IEEE-like captions inside `changes`: left-aligned figure captions and centered table captions in small capitals.
- Allow arbitrary manuscript figure/table numbers without changing automatic counters, with support for cross-references.
- Set listings and algorithmic pseudocode to 11 pt monospaced text; remove the example listing's unnecessary leading indentation and use a compact algorithmic indent.

## Files

- `reviewresponse.sty`: fonts, colors, letter heading, response headings, comment/response environments, and manuscript-change captions.
- `review_response.tex`: main document, page layout, bibliography setup, and code/pseudocode settings.
- `cover_letter.tex`: opening letter.
- `Reviewers/`: editor and reviewer comments and responses.
- [Compiled preview](output/pdf/review_response.pdf).

## Compile

Use **XeLaTeX or LuaLaTeX**. The default `font=termes` uses TeX Gyre Termes and TeX Gyre Termes Math; TeX Live includes these files. Latin Modern Mono is used for code. Run LaTeX, Biber, then LaTeX twice, for example:

```sh
xelatex review_response.tex
biber review_response
xelatex review_response.tex
xelatex review_response.tex
```

The style loads `fontspec` and `unicode-math`. Remove legacy `fourier`, `fontenc`, and `bm` imports when adapting an older document; use `\symbf{...}` for bold mathematical symbols.

## Customize the letter and headings

Set the paper number with the `manuscript` package option and the paper title with `\title{...}`. Author details are stored by `\author` but omitted from the compact heading.

The heading command applies formatting to any text:

```latex
\responseheading{Response to Associate Editor and Track Editor}
```

Existing shortcuts remain available:

```latex
\editor
\AssociateEditor
\AssociateEditor[Response to Associate Editor and Track Editor]
\reviewer
```

`\AssociateEditor` also resets its comment counter; `\reviewer` advances the reviewer counter and resets that reviewer's comment counter. `\responseheading` only creates a styled section. Keep the wording of comment box titles consistent with any custom editor roles, using the existing box options if needed:

```latex
\begin{revcommentToAssociateAuthor}[title={Comment 1 of Associate Editor and Track Editor}]
Comment text.
\end{revcommentToAssociateAuthor}
```

## Quote manuscript changes

Use `changes` for excerpts from the revised manuscript. Ordinary `\caption` and `\captionof` keep automatic numbering, with Roman table numbers inside `changes`. To reproduce a manuscript number independently of those counters:

```latex
\begin{changes}
% Place the image here, followed by its caption.
\changefigurecaption{7}{Figure caption.}\label{fig:quoted}

% Place the table caption above the table.
\changetablecaption{IV}{Table caption.}\label{tab:quoted}
% Place the tabular environment here.
\end{changes}

See Fig.~\ref{fig:quoted} and Table~\ref{tab:quoted}.
```

Manual numbers may also be strings such as `S2` or `IV-B`. These captions do not advance figure/table counters or create list entries. Both automatic and manual figure/table captions inside `changes` use 11 pt text.

## Code and pseudocode

`review_response.tex` configures `listings` and `algorithmic` to use 11 pt Latin Modern Mono. Start listing lines at the intended code indentation: leading tabs and spaces inside `lstlisting` are preserved. The example uses a left-aligned outer block and four spaces for the loop body. The `algorithmic` nesting indent is `1em`; its keywords retain their usual bold styling.

## Color themes

Choose a box theme in the package options (the default is `green`):

```latex
\usepackage[theme=blue,manuscript={YOUR-PAPER-ID}]{reviewresponse}
```

Available themes: `green`, `red`, `blue`, `purple`, and `gray`. Each pairs a dark comment header with a pale manuscript-change border; comment bodies retain their light gray background. Response text stays `#2050D0` in every theme. Figure/table captions in `revresponse` and `revmeta` use the same blue for both the label/number and caption text. Inside `changes`, text and figure/table captions are black. Images retain their original colors.

Select a font preset with `\usepackage[font=cm]{reviewresponse}` (or `font=xits`). Termes provides real bold small capitals for response headings; Latin Modern and XITS use bold uppercase. No simulated bold is used.
