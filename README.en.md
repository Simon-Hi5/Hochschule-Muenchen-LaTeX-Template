[![Deutsch](https://img.shields.io/badge/DE-Deutsch-lightgrey?style=for-the-badge&logo=google-translate&logoColor=lightgrey)](README.md)&emsp;
[![English](https://img.shields.io/badge/EN-English-0A84FF?style=for-the-badge&logo=google-translate&logoColor=0A84FF)](README.en.md)

# LaTeX Template for Theses at HM Hochschule München University of Applied Sciences

An easy-to-use, modular LaTeX template for seminar papers, bachelor and master theses in English or German, tailored to conventions commonly used at Hochschule München. This repository contains a complete example project, ready to open on Overleaf or compile locally.

[![PDF](https://img.shields.io/badge/PDF-English-red?style=for-the-badge&logo=readdotcv&logoColor=red)](Thesis-Template-EN.pdf)&emsp;
[![PDF](https://img.shields.io/badge/PDF-Deutsch-red?style=for-the-badge&logo=readdotcv&logoColor=red)](Thesis-Template.pdf)

## Highlights

- English or German: All template strings (title page, lists, captions, declaration) switch with a single setting.
- Central configuration: title, author, examiners, thesis type, and all options in one file (`config/metadata.tex`).
- Optional parts via switches: confidentiality clause, acknowledgments, second abstract, lists, declaration on the use of AI tools, appendix, draft notes, two-sided printing, 1.5 line spacing, and PDF/A.
- Examples for figures, subfigures, tables (including multi-page tables), equations, algorithms, code listings, graphs (Python and pgfplots), TikZ figures, abbreviations, symbols, research questions, citations, footnotes, numbers and units, and included PDF documents.
- Bibliography support with BibLaTeX and Biber as well as automatic references with `\cref`.
- Build with `latexmk` (identical locally, on Overleaf, and in VS Code) and a Makefile.
- VS Code configuration for building the PDF, formatting, linting, and spell checking, a dev container, and a GitHub Actions workflow.
- Support for AI agents (GitHub Copilot, Claude Code, Codex, ...) with project instructions in `AGENTS.md`.

## Quick Start

Open the project in [Overleaf](https://www.overleaf.com/project/68fe26d2f875c97169809863/share#e8f66fcfe1978849d845a53c1674388620860d4b9d09f582). Make sure to log in or create a free Overleaf account first, as you won't be able to copy the project otherwise. Click on `File → Make a copy` in the top left to create your own copy of the project. Set the language to English in `config/metadata.tex` (see [Configuration](#configuration)). You can then start working right away. No local setup required. Depending on the size of the project, the free Overleaf version may not be sufficient.

[![Overleaf](https://img.shields.io/badge/Open_in-Overleaf-47A141?style=for-the-badge&logo=overleaf)](https://www.overleaf.com/project/68fe26d2f875c97169809863/share#e8f66fcfe1978849d845a53c1674388620860d4b9d09f582)

Or build locally, which is recommended for offline work. See [local setup](#local-setup) below.

## Configuration

All information about the thesis is set in `config/metadata.tex`:

- **Language:** `\providecommand{\ThesisLanguage}{english}` or `{german}`.
- **Thesis type:** `bachelor`, `master`, `seminar`, or any custom text (e.g., `Project Thesis`).
- **Signature:** Replace `figures/logos/signature.png` with an image of your signature or leave `\ThesisSignature` empty to sign by hand.
- **Metadata:** title, subtitle, author, student ID, program of study, faculty, examiners, supervisor, submission date, place, and company (confidentiality clause). This information is used on the title page, in the declaration, and as PDF metadata. If the second examiner or supervisor is left empty, the line is hidden on the title page.
- **Options:** Each option is enabled with `...true` and disabled with `...false`:

| Option | Description |
| --- | --- |
| `\ShowConfidentiality` | Confidentiality clause |
| `\ShowAcknowledgments` | Acknowledgments |
| `\ShowSecondAbstract` | Additional abstract in the other language (Kurzfassung) |
| `\ShowListOfFigures`, `\ShowListOfTables`, `\ShowListOfAlgorithms`, `\ShowListOfListings` | Lists of figures, tables, algorithms, and listings |
| `\ShowAbbreviations`, `\ShowSymbols` | Lists of abbreviations and symbols |
| `\ShowAIDeclaration` | Declaration on the use of AI tools |
| `\ShowAppendix` | Appendix |
| `\Draft` | Shows notes (`\todo{...}`) and a to-do list |
| `\TwoSided` | Two-sided layout for printing (chapters start on a right-hand page) |
| `\OneHalfSpacing` | 1.5 line spacing |
| `\PdfA` | Creates a PDF/A-2b file for long-term archiving |

### Requirements of Hochschule München

- **Declaration:** The German text corresponds to the declaration required for theses by the [Faculty of Computer Science and Mathematics (FK07)](https://cs.hm.edu/studierende/abschlussarbeiten.de.html) (§ 16 (10) APO). The English text corresponds to the [English declaration of HM Business School (FK10)](https://mediapool.hm.edu/media/fk10/fk10_lokal/relaunch_3/studierende_7/masterarbeit_2/Masters_thesis_declaration.pdf).
- **Confidentiality clause:** The text corresponds to the current templates of HM Business School ([German](https://mediapool.hm.edu/media/fk10/fk10_lokal/relaunch_3/studierende_7/bachelorarbeit_4/Sperrvermerk_Abschlussarbeit_2026_HMBS.pdf), [English](https://mediapool.hm.edu/media/fk10/fk10_lokal/relaunch_3/studierende_7/masterarbeit_2/Masters_thesis_Confidential_clause.docx)). A confidentiality clause should be agreed with the examiner and the company before starting the thesis. A publication in the HM library is only possible with the consent of the company.
- **AI tools:** The declaration is based on the [template of the Faculty MUC.HEALTH](https://mediapool.hm.edu/media/muchealth/dokumente_fuer_ba_arbeit/Eigenstaendigkeitserklaerung_fuer_Abschlussarbeiten.pdf) (German only, translated). AI tools used are listed with version, provider, type of use, and affected parts in a table, and relevant prompts are documented in the appendix. At FK07, the [use of AI must be clarified beforehand and openly declared](https://cs.hm.edu/aktuelles/newsdetail/news_detailseite_523904.de.html). Confidential information must not be uploaded to public AI services.

The requirements differ depending on the faculty, the examination regulations, and the examiner. Therefore, check which requirements apply to your thesis.

## Language Blocks

The example content is included in each file in German and English. Only the block of the selected language is printed:

```latex
\begin{german}
\chapter{Einleitung}
...
\end{german}

\begin{english}
\chapter{Introduction}
...
\end{english}
```

When writing your thesis, simply delete the block of the language you don't need (or remove only the `\begin{...}` and `\end{...}` lines). `\begin{...}` and `\end{...}` of a language block must each be on a separate line. For short texts, use the command `\langswitch{<German>}{<English>}`.

## Project Structure

```
├── Thesis-Template.tex      # Main entry file (includes config and content)
├── latexmkrc                # Build configuration for latexmk and Overleaf
├── makefile                 # Convenience wrapper for build steps
├── latexindent.yaml         # Formatting settings for latexindent
├── AGENTS.md                # Instructions for AI agents (Copilot, Claude Code, Codex, ...)
│
├── config/                  # Configuration files
│   ├── metadata.tex         # Language, options, and thesis information
│   ├── language.tex         # Translations of the template strings
│   ├── packages.tex         # Package imports
│   ├── settings.tex         # Settings and styling
│   ├── abbreviations.tex    # Abbreviations
│   ├── symbols.tex          # Symbols
│   └── literature.bib       # BibLaTeX bibliography file
│
├── frontmatter/             # Front matter
│   ├── titlepage.tex
│   ├── confidentiality.tex
│   ├── abstract-de.tex
│   ├── abstract-en.tex
│   └── acknowledgments.tex
│
├── chapters/                # Main content chapters
│   ├── 01_introduction.tex
│   ├── 02_related-work.tex
│   ├── ...
│   └── 06_conclusion.tex
│
├── backmatter/              # Back matter
│   ├── declaration.tex
│   └── appendix.tex
│
├── figures/                 # Figures (draw.io, Jupyter Notebook, CSV data) and logos
│
├── .devcontainer/           # Dev container with all required packages
├── .github/workflows/       # GitHub Actions workflow for building the PDFs
└── .vscode/                 # VS Code configuration
    ├── extensions.json      # Recommended extensions
    ├── settings.json        # Editor settings (build, formatting, linting)
    └── ltex.dictionary.*.txt # Dictionaries for spell checking
```

When adding new TeX files, include them in `Thesis-Template.tex` using `\input{path/to/file.tex}`.

## Usage Examples

| Topic | Example |
| --- | --- |
| Structure, research questions, references (`\cref`), footnotes, notes (`\todo`) | `chapters/01_introduction.tex` |
| Tables, citations (`\autocite`, `\textcite`, direct quotations with page numbers) | `chapters/02_related-work.tex` |
| Abbreviations, figures, subfigures, figures with TikZ | `chapters/03_methodology.tex` |
| Equations, symbols, numbers and units (`siunitx`), algorithms, lists, code listings | `chapters/04_implementation.tex` |
| Graphs with Python and with `pgfplots` | `chapters/05_results.tex` |
| Gantt chart with draw.io | `chapters/06_conclusion.tex` |
| Multi-page tables, included PDF documents | `backmatter/appendix.tex` |

- Define bibliographic entries in `config/literature.bib`.
- Define abbreviations in `config/abbreviations.tex` and use them with `\gls{...}`.
- Define symbols in `config/symbols.tex` and use them with `\gls{...}`.
- Include figures as PDF (vector graphics) or draw them directly in LaTeX with TikZ or pgfplots. The draw.io files in `figures/` can be edited with [draw.io](https://www.drawio.com/) and exported as PDF. The Jupyter Notebook `figures/diagrams.ipynb` creates the Python graphs (dependencies: `pip install -r figures/requirements.txt`).

## Local Setup

### Requirements

A recent TeX distribution (TeX Live 2023 or newer recommended) with `latexmk`, Biber, and Perl (for `latexmk` and `makeglossaries`) is required.

**Linux (Debian/Ubuntu):** You can install all necessary packages with:

```
sudo apt-get install -y make latexmk texlive texlive-latex-extra texlive-extra-utils texlive-science texlive-lang-german biber chktex
```

This command installs:

- TeX Live: LaTeX distribution
- latexmk: Runs pdflatex, Biber, and makeglossaries as often as needed
- Biber: Bibliography handling with BibLaTeX
- make: Automates the build process
- latexindent: Formats LaTeX source code nicely
- chktex: Checks for typographic and other LaTeX issues

**macOS:** Install [MacTeX](https://www.tug.org/mactex/) (e.g., with `brew install --cask mactex-no-gui`). MacTeX includes all required programs. `make` is part of the Xcode Command Line Tools (`xcode-select --install`).

**Windows:** Install [TeX Live](https://www.tug.org/texlive/windows.html) (recommended, includes Perl) or [MiKTeX](https://miktex.org/) together with [Strawberry Perl](https://strawberryperl.com/). Since `make` is usually not available on Windows, the PDF can be built directly with `latexmk` (see below).

**Dev container:** Alternatively, the project can be opened without a local TeX installation in a [dev container](https://code.visualstudio.com/docs/devcontainers/containers) (VS Code with Docker) or in GitHub Codespaces. All packages and extensions are installed automatically.

### Visual Studio Code

[Visual Studio Code (VS Code)](https://code.visualstudio.com/) is recommended as the editor, as all necessary extensions and settings for formatting, linting, and spell checking are already configured in the `.vscode` folder. This includes the configuration for the [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) extension and spell checking with [LTeX+](https://marketplace.visualstudio.com/items?itemName=ltex-plus.vscode-ltex-plus). The settings define a complete build process with `latexmk` and automate formatting as well as linting. The language of the spell checker is set via `ltex.language` in `.vscode/settings.json` (e.g., `en-US`). The language blocks in the example files are automatically checked in the correct language via `% LTeX: language=...` comments.

### Build PDF

First, download or clone the repository. Then run the following command in the root directory of the project to build the PDF:

```
make
```

This runs `latexmk -pdf -synctex=1 -interaction=nonstopmode -file-line-error Thesis-Template.tex`. latexmk automatically runs pdflatex, Biber, and makeglossaries as often as needed. Afterwards, the auxiliary files are removed. Further commands:

| Command | Description |
| --- | --- |
| `make` | Build the PDF and remove auxiliary files |
| `make pdf` | Build the PDF and keep auxiliary files (faster subsequent builds) |
| `make watch` | Rebuild the PDF automatically on every change |
| `make english` | Build the English version `Thesis-Template-EN.pdf` (independent of `config/metadata.tex`) |
| `make lint` | Check all TeX files with chktex |
| `make clean` | Remove auxiliary files |
| `make distclean` | Remove auxiliary files, the PDF, and the SyncTeX file |

Without `make` (e.g., on Windows), the PDF can be built directly with `latexmk -pdf Thesis-Template.tex`.

### GitHub Actions

The workflow `.github/workflows/build.yml` builds the German and English versions on every push and pull request and provides the PDFs as artifacts. When a tag (e.g., `v1.0`) is pushed, the PDFs are also attached to a GitHub release.

## AI Agents

The file [`AGENTS.md`](AGENTS.md) describes the project structure, the build process, the conventions of the template, and rules for academic work (e.g., no invented sources and declaring the use of AI) to AI agents such as GitHub Copilot, Claude Code, Codex, Cursor, or Gemini CLI. The agents read the file automatically. When using AI tools, the requirements of your faculty and examiners apply. The usage can be stated in the declaration (`\ShowAIDeclaration`).

## Contributing

This repository is a personal template. Contributions (bug reports, small fixes, suggestions) are welcome via issues or pull requests.

## Disclaimer

This LaTeX template is a private development and not an official template of HM Hochschule München University of Applied Sciences. It is published under the MIT License. The HM Hochschule München University of Applied Sciences logo included in this repository is protected by copyright and is the property of the university. It is not covered by the MIT License of this project. All rights to the logo (including copyright, trademark, and usage rights) remain exclusively with HM Hochschule München University of Applied Sciences. Use of the logo in academic work (e.g., theses) is generally permitted, but users themselves are responsible for ensuring lawful usage.
