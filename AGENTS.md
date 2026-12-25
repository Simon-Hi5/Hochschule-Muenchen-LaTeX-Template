# AGENTS.md

Instructions for AI coding agents (e.g., GitHub Copilot, Claude Code, OpenAI Codex, Cursor, Gemini CLI) working in this repository. Human contributors may find this useful as well; the user documentation is in [README.md](README.md) (German) and [README.en.md](README.en.md) (English).

## Project Overview

- LaTeX template for seminar papers, bachelor and master theses at Hochschule München (HM).
- One code base for German and English theses; the language is selected via `\ThesisLanguage` in `config/metadata.tex`.
- Toolchain: pdfLaTeX, BibLaTeX with Biber, glossaries-extra with makeglossaries, all orchestrated by `latexmk` (configured in `latexmkrc`, also used by Overleaf).
- The repository is used in two ways. Find out which one applies before making changes:
  1. **Template maintenance:** improving the template itself, keeping German and English in sync.
  2. **Thesis writing:** a student has copied the template and writes their own thesis. The example content is replaced step by step; the configuration stays.

## Repository Layout

| Path | Purpose |
| --- | --- |
| `Thesis-Template.tex` | Main file: loads the configuration, front matter, chapters, and back matter |
| `config/metadata.tex` | Language, options (`\newif` switches), thesis metadata (title, author, examiners, ...) |
| `config/language.tex` | Language detection (`\ifgerman`), `\langswitch`, and all translated template strings |
| `config/packages.tex` | Package imports (order matters, see below) |
| `config/settings.tex` | Layout, language blocks, listings style, research questions, glossary styles |
| `config/abbreviations.tex`, `config/symbols.tex` | Abbreviations and symbols for the lists |
| `config/literature.bib` | Bibliography (BibLaTeX) |
| `frontmatter/`, `chapters/`, `backmatter/` | Content files |
| `figures/` | Figures as PDF plus their sources (`.drawio`, `diagrams.ipynb`, `.csv`) and logos |
| `Thesis-Template.pdf`, `Thesis-Template-EN.pdf` | Committed preview PDFs of the template |
| `makefile`, `latexmkrc`, `latexindent.yaml` | Build, formatting, and linting configuration |
| `.vscode/`, `.devcontainer/`, `.github/workflows/build.yml` | Editor setup, dev container, CI build of both languages |

## Build and Verify

Requirements: TeX Live 2023 or newer with `latexmk`, Biber, Perl, and `chktex` (see README for installation).

| Command | Purpose |
| --- | --- |
| `make pdf` | Build the PDF and keep auxiliary files (use this to inspect `Thesis-Template.log`) |
| `make` | Build the PDF and remove auxiliary files |
| `make english` | Build `Thesis-Template-EN.pdf` independent of `config/metadata.tex` |
| `make lint` | Run chktex on all TeX files |
| `make clean` / `make distclean` | Remove auxiliary files / also the PDF |

Without `make`: `latexmk -pdf -interaction=nonstopmode -file-line-error Thesis-Template.tex`.

After every change:

1. Build the document and make sure the build succeeds.
2. Check the log for problems, e.g., `grep -E "LaTeX Warning|Overfull|Underfull|undefined|^!" Thesis-Template.log` after `make pdf`. latexmk prints a "Summary of warnings" at the end if warnings remain. The template builds without warnings; keep it that way.
3. Run `make lint`.
4. For template changes, build **both** languages (`make pdf` and `make english`). Content in the inactive language block is not compiled, so errors there only show up in the other language.
5. Do not commit build artifacts (`*.aux`, `*.log`, `*.synctex.gz`, ...). Only update the preview PDFs when the maintainer asks for it.

## Language System

- `\ifgerman ... \else ... \fi` and `\langswitch{<German>}{<English>}` select text depending on the language.
- When adding a template string (heading, label, caption name, ...), add a command with both translations to `config/language.tex` instead of hard-coding text.
- Example content is wrapped in language blocks; only the block of the active language is typeset:

  ```latex
  % LTeX: language=de-DE
  \begin{german}
  ...
  \end{german}

  % LTeX: language=en-US
  \begin{english}
  ...
  \end{english}
  ```

- `\begin{german}`, `\end{german}`, `\begin{english}`, and `\end{english}` must each be on a separate line. Nothing else may follow them on that line.
- In template maintenance, keep both blocks in sync: same structure, same labels, same examples, translated text.
- The `% LTeX: language=...` comments switch the spell checker (LTeX+) to the correct language for each block.
- In thesis writing, the student usually keeps only one language. Removing the block of the other language (or only the `\begin`/`\end` lines) is fine.

## LaTeX Conventions

- **Labels:** use prefixes `chap:`, `sec:`, `fig:`, `table:`, `algo:`, `lst:`, `eq:`, `rq:` (research questions), and `sym:` (symbols). Place `\label` directly after `\chapter`/`\section` or after `\caption`.
- **References:** use `\cref{...}`, and `\Cref{...}` at the beginning of a sentence. Never hard-code names such as `Abbildung~\ref{...}`.
- **Citations:** `\autocite{key}` (in parentheses) and `\textcite{key}` (in the text). Page numbers go into the postnote: `\autocite[42]{key}`. Add entries to `config/literature.bib`.
- **Quotations:** `\enquote{...}`; quotations in another language with `\foreignquote{english}{...}`.
- **Abbreviations:** define with `\newacronym` in `config/abbreviations.tex`, use with `\gls{...}` (never write the long form manually).
- **Symbols:** define with `\glsxtrnewsymbol` in `config/symbols.tex`, use with `\gls{...}`.
- **Numbers and units:** `\num{...}`, `\qty{...}{...}` from siunitx; the decimal separator follows the language.
- **Math:** amsmath environments (`equation`, `align`); multi-letter variables with `\mathit{...}`.
- **Figures:** include vector graphics (PDF) with `\includegraphics`. Keep the editable source (draw.io file, notebook, CSV) next to the PDF in `figures/`. Language-specific figures use the suffixes `-de` and `-en`. Simple diagrams can be drawn with TikZ (`tikzpicture`, libraries are loaded in `config/settings.tex`) and plots with pgfplots.
- **Code:** `lstlisting` with `caption` and `label`; set the language per listing with `language=...`. listings does not support UTF-8: add missing characters to the `literate` option in `config/settings.tex`.
- **Research questions:** `\begin{researchquestion}\label{rq:...} ... \end{researchquestion}`.
- **New chapters:** create `chapters/NN_name.tex` and add `\input{chapters/NN_name.tex}` to `Thesis-Template.tex`.
- **Options:** new optional parts get a `\newif` switch in `config/metadata.tex`, used in `Thesis-Template.tex`, and documented in both READMEs.
- **Packages:** add to `config/packages.tex` with a short comment. Never put conditionals (`\ifgerman`, `\ifDraft`, ...) into package or class option lists; recent versions (e.g., babel) read the options unexpanded. Use `\PassOptionsToPackage` inside the conditional instead. Keep the order: `tocloft` before `parskip`; `hyperref`, `bookmark`, `cleveref`, and `glossaries-extra` at the end in this order.
- **Colors:** define colors in RGB (`\definecolor{name}{RGB}{...}` or `HTML`). CMYK colors break PDF/A compliance (`\PdfAtrue`).
- **Formatting:** 4 spaces indentation as produced by `latexindent -l=latexindent.yaml`. chktex warnings 1 and 24 are disabled; fix all other warnings or suppress a false positive with a `% chktex <number>` comment at the end of the line.
- **Documentation:** update `README.md` and `README.en.md` together when user-facing behavior changes.

## Writing a Thesis with AI Assistance

When helping a student write their thesis, academic integrity comes first:

- **Never invent** sources, citations, quotations, page numbers, DOIs, data, measurements, or results. Only cite works that exist in `config/literature.bib` and that the author has actually used. If a statement needs a source that is missing, insert `\todo{Quelle ergänzen}` (or `\todo{Add source}`) instead of guessing.
- Verify bibliographic data (authors, title, year, venue, DOI) against the original source before adding entries; mark unverified entries for the author.
- Keep the author's own argumentation, voice, and language (`\ThesisLanguage`). Prefer suggestions and explanations over replacing large parts of the text.
- Mark open issues with `\todo{...}` and remind the author to enable draft mode (`\Drafttrue`) to see them and to disable it before submission.
- AI usage has to be declared: keep the table in `backmatter/declaration.tex` (`\ShowAIDeclarationtrue`) up to date with the AI tool (version, provider), the type of use, the affected parts, and remarks. The rules of the faculty, examination regulations, and examiners take precedence.
- Do not change personal data in `config/metadata.tex` (name, student ID, examiners, dates) unless asked.
- The use of AI must be clarified with the examiner beforehand and openly declared (FK07 guidance: https://cs.hm.edu/aktuelles/newsdetail/news_detailseite_523904.de.html). Document relevant prompts with tool, version, provider, and date in the appendix (`sec:appendix-ai`).
- Confidential information and copyrighted material must not be uploaded to public AI services (FK07 guidance). Theses with a confidentiality clause (`\ShowConfidentialitytrue`) contain confidential company information: only work with such content if the author confirms that the AI service in use is permitted.
- The wording of the declaration, the confidentiality clause, and the AI declaration is based on official HM templates (sources in the comments of `backmatter/declaration.tex` and `frontmatter/confidentiality.tex`). Do not rephrase it unless asked.
- Before submission, check: no `??` in the PDF, no undefined citations, no remaining `\todo`, draft mode disabled, declaration complete and signed.

## Boundaries

- Do not edit the HM logo (`figures/logos/hm-logo.png`); it is not covered by the MIT license (see disclaimer in the README).
- Do not remove the language system or the options without being asked; other users rely on them.
- Do not commit generated or personal files (build artifacts, `indent.log`, local editor settings).
