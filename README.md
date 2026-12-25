[![Deutsch](https://img.shields.io/badge/DE-Deutsch-0A84FF?style=for-the-badge&logo=google-translate&logoColor=0A84FF)](README.md)&emsp;
[![English](https://img.shields.io/badge/EN-English-lightgrey?style=for-the-badge&logo=google-translate&logoColor=lightgrey)](README.en.md)

# LaTeX-Vorlage für Abschlussarbeiten an der Hochschule München

Eine einfach zu verwendende, modulare LaTeX-Vorlage für Seminar-, Bachelor- und Masterarbeiten auf Deutsch oder Englisch, die sich an den üblichen Konventionen der Hochschule München orientiert. Dieses Repository enthält ein komplettes Beispielprojekt, das direkt in Overleaf geöffnet oder lokal kompiliert werden kann.

[![PDF](https://img.shields.io/badge/PDF-Deutsch-red?style=for-the-badge&logo=readdotcv&logoColor=red)](Thesis-Template.pdf)&emsp;
[![PDF](https://img.shields.io/badge/PDF-English-red?style=for-the-badge&logo=readdotcv&logoColor=red)](Thesis-Template-EN.pdf)

## Highlights

- Deutsch oder Englisch: Alle Bezeichnungen (Titelseite, Verzeichnisse, Beschriftungen, Erklärung) wechseln mit einer einzigen Einstellung.
- Zentrale Konfiguration: Titel, Autor:in, Prüfer:innen, Art der Arbeit und alle Optionen in einer Datei (`config/metadata.tex`).
- Optionale Bestandteile per Schalter: Sperrvermerk, Danksagung, zweite Kurzfassung, Verzeichnisse, Erklärung zur Verwendung von KI-Werkzeugen, Anhang, Entwurfsnotizen, zweiseitiger Druck, 1,5-facher Zeilenabstand und PDF/A.
- Beispiele für Abbildungen, Teilabbildungen, Tabellen (auch mehrseitig), Formeln, Algorithmen, Quellcode, Diagramme (Python und pgfplots), TikZ-Abbildungen, Abkürzungen, Symbole, Forschungsfragen, Zitate, Fußnoten, Zahlen und Einheiten sowie eingebundene PDF-Dokumente.
- Literaturverwaltung mit BibLaTeX und Biber sowie automatische Verweise mit `\cref`.
- Build mit `latexmk` (lokal, in Overleaf und in VS Code identisch) und ein Makefile.
- VS Code-Konfiguration für PDF-Erstellung, Formatierung, Linting und Rechtschreibprüfung, ein Dev Container und ein GitHub Actions-Workflow.
- Unterstützung für KI-Agenten (GitHub Copilot, Claude Code, Codex, ...) mit Projektanweisungen in `AGENTS.md`.

## Schnellstart

Öffne das Projekt in [Overleaf](https://www.overleaf.com/project/68fe26d2f875c97169809863/share#e8f66fcfe1978849d845a53c1674388620860d4b9d09f582). Stelle sicher, dass du eingeloggt bist oder ein kostenloses Overleaf-Konto erstellt hast, da du das Projekt sonst nicht kopieren kannst. Klicke oben links auf `File → Make a copy`, um eine eigene Kopie des Projekts zu erstellen. Danach kannst du sofort loslegen. Es ist keine lokale Einrichtung erforderlich. Je nach Projektgröße reicht die kostenlose Overleaf-Version eventuell nicht aus.

[![Overleaf](https://img.shields.io/badge/Open_in-Overleaf-47A141?style=for-the-badge&logo=overleaf)](https://www.overleaf.com/project/68fe26d2f875c97169809863/share#e8f66fcfe1978849d845a53c1674388620860d4b9d09f582)

Alternativ kann das Projekt lokal erstellt werden, was für das Offline-Arbeiten empfohlen wird. Siehe Abschnitt [Lokale Einrichtung](#lokale-einrichtung).

## Konfiguration

Alle Angaben zur Arbeit werden in `config/metadata.tex` festgelegt:

- **Sprache:** `\providecommand{\ThesisLanguage}{german}` oder `{english}`.
- **Art der Arbeit:** `bachelor`, `master`, `seminar` oder ein eigener Text (z. B. `Projektarbeit`).
- **Unterschrift:** Ersetze `figures/logos/signature.png` durch ein Bild deiner Unterschrift oder lasse `\ThesisSignature` leer, um von Hand zu unterschreiben.
- **Metadaten:** Titel, Untertitel, Autor:in, Matrikelnummer, Studiengang, Fakultät, Prüfer:innen, Betreuer:in, Abgabedatum, Ort und Firma (Sperrvermerk). Diese Angaben werden auf der Titelseite, in der Erklärung und als PDF-Metadaten verwendet. Leere Angaben für Zweitprüfer:in oder Betreuer:in werden auf der Titelseite ausgeblendet.
- **Optionen:** Jede Option wird mit `...true` aktiviert und mit `...false` deaktiviert:

| Option | Beschreibung |
| --- | --- |
| `\ShowConfidentiality` | Sperrvermerk |
| `\ShowAcknowledgments` | Danksagung |
| `\ShowSecondAbstract` | Zusätzliche Kurzfassung in der anderen Sprache (Abstract) |
| `\ShowListOfFigures`, `\ShowListOfTables`, `\ShowListOfAlgorithms`, `\ShowListOfListings` | Abbildungs-, Tabellen-, Algorithmen- und Quellcodeverzeichnis |
| `\ShowAbbreviations`, `\ShowSymbols` | Abkürzungs- und Symbolverzeichnis |
| `\ShowAIDeclaration` | Erklärung zur Verwendung von KI-Werkzeugen |
| `\ShowAppendix` | Anhang |
| `\Draft` | Zeigt Notizen (`\todo{...}`) und eine Liste offener Punkte an |
| `\TwoSided` | Zweiseitiges Layout für den Druck (Kapitel beginnen auf einer rechten Seite) |
| `\OneHalfSpacing` | 1,5-facher Zeilenabstand |
| `\PdfA` | Erzeugt eine PDF/A-2b-Datei für die Langzeitarchivierung |

### Vorgaben der Hochschule München

- **Erklärung:** Der deutsche Text entspricht der Erklärung, die die [Fakultät für Informatik und Mathematik (FK07)](https://cs.hm.edu/studierende/abschlussarbeiten.de.html) für Abschlussarbeiten vorgibt (§ 16 Abs. 10 APO). Der englische Text entspricht der [englischen Erklärung der HM Business School (FK10)](https://mediapool.hm.edu/media/fk10/fk10_lokal/relaunch_3/studierende_7/masterarbeit_2/Masters_thesis_declaration.pdf).
- **Sperrvermerk:** Der Text entspricht der aktuellen [Vorlage der HM Business School](https://mediapool.hm.edu/media/fk10/fk10_lokal/relaunch_3/studierende_7/bachelorarbeit_4/Sperrvermerk_Abschlussarbeit_2026_HMBS.pdf). Ein Sperrvermerk sollte vor Beginn der Arbeit mit Prüfer:in und Firma abgestimmt werden. Eine Veröffentlichung in der Bibliothek der HM ist nur mit Zustimmung der Firma möglich.
- **KI-Werkzeuge:** Die Erklärung basiert auf der [Vorlage der Fakultät MUC.HEALTH](https://mediapool.hm.edu/media/muchealth/dokumente_fuer_ba_arbeit/Eigenstaendigkeitserklaerung_fuer_Abschlussarbeiten.pdf). Verwendete KI-Werkzeuge werden mit Version, Anbieter, Einsatzform und betroffenen Teilen in einer Tabelle angegeben, relevante Prompts im Anhang dokumentiert. An der FK07 muss die [KI-Nutzung vorher geklärt und offen gekennzeichnet werden](https://cs.hm.edu/aktuelles/newsdetail/news_detailseite_523904.de.html). Vertrauliche Informationen dürfen nicht in öffentliche KI-Dienste hochgeladen werden.

Die Vorgaben unterscheiden sich je nach Fakultät, Prüfungsordnung und Prüfer:in. Prüfe daher, welche Vorgaben für deine Arbeit gelten.

## Sprachblöcke

Die Beispielinhalte sind in jeder Datei auf Deutsch und Englisch enthalten. Es wird nur der Block der eingestellten Sprache ausgegeben:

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

Lösche beim Schreiben deiner Arbeit einfach den Block der Sprache, die du nicht benötigst (oder entferne nur die Zeilen `\begin{...}` und `\end{...}`). `\begin{...}` und `\end{...}` eines Sprachblocks müssen jeweils in einer eigenen Zeile stehen. Für kurze Texte gibt es den Befehl `\langswitch{<Deutsch>}{<Englisch>}`.

## Projektstruktur

```
├── Thesis-Template.tex      # Haupteinstiegsdatei (lädt Konfiguration & Inhalte)
├── latexmkrc                # Build-Konfiguration für latexmk und Overleaf
├── makefile                 # Hilfsskript für den Build-Prozess
├── latexindent.yaml         # Formatierungseinstellungen für latexindent
├── AGENTS.md                # Anweisungen für KI-Agenten (Copilot, Claude Code, Codex, ...)
│
├── config/                  # Konfigurationsdateien
│   ├── metadata.tex         # Sprache, Optionen und Angaben zur Arbeit
│   ├── language.tex         # Übersetzungen der Bezeichnungen
│   ├── packages.tex         # Paketimporte
│   ├── settings.tex         # Einstellungen & Layout
│   ├── abbreviations.tex    # Abkürzungen
│   ├── symbols.tex          # Symbole
│   └── literature.bib       # BibLaTeX-Literaturdatenbank
│
├── frontmatter/             # Vorspann
│   ├── titlepage.tex
│   ├── confidentiality.tex
│   ├── abstract-de.tex
│   ├── abstract-en.tex
│   └── acknowledgments.tex
│
├── chapters/                # Kapitel (Hauptinhalt)
│   ├── 01_introduction.tex
│   ├── 02_related-work.tex
│   ├── ...
│   └── 06_conclusion.tex
│
├── backmatter/              # Schlussteil
│   ├── declaration.tex
│   └── appendix.tex
│
├── figures/                 # Abbildungen (draw.io, Jupyter Notebook, CSV-Daten) und Logos
│
├── .devcontainer/           # Dev Container mit allen benötigten Paketen
├── .github/workflows/       # GitHub Actions-Workflow zum Erstellen der PDFs
└── .vscode/                 # VS Code-Konfiguration
    ├── extensions.json      # Empfohlene Erweiterungen
    ├── settings.json        # Editor-Einstellungen (Build, Formatierung, Linting)
    └── ltex.dictionary.*.txt # Wörterbücher für die Rechtschreibprüfung
```

Neu hinzugefügte TeX-Dateien müssen in `Thesis-Template.tex` mit `\input{path/to/file.tex}` eingebunden werden.

## Anwendungsbeispiele

| Thema | Beispiel |
| --- | --- |
| Gliederung, Forschungsfragen, Verweise (`\cref`), Fußnoten, Notizen (`\todo`) | `chapters/01_introduction.tex` |
| Tabellen, Zitate (`\autocite`, `\textcite`, wörtliche Zitate mit Seitenangabe) | `chapters/02_related-work.tex` |
| Abkürzungen, Abbildungen, Teilabbildungen, Abbildungen mit TikZ | `chapters/03_methodology.tex` |
| Formeln, Symbole, Zahlen und Einheiten (`siunitx`), Algorithmen, Listen, Quellcode | `chapters/04_implementation.tex` |
| Diagramme mit Python und mit `pgfplots` | `chapters/05_results.tex` |
| Gantt-Diagramm mit draw.io | `chapters/06_conclusion.tex` |
| Mehrseitige Tabellen, eingebundene PDF-Dokumente | `backmatter/appendix.tex` |

- Literaturangaben werden in `config/literature.bib` definiert.
- Abkürzungen werden in `config/abbreviations.tex` definiert und mit `\gls{...}` verwendet.
- Symbole werden in `config/symbols.tex` definiert und mit `\gls{...}` verwendet.
- Abbildungen sollten als PDF (Vektorgrafik) eingebunden oder mit TikZ bzw. pgfplots direkt in LaTeX gezeichnet werden. Die draw.io-Dateien in `figures/` können mit [draw.io](https://www.drawio.com/) bearbeitet und als PDF exportiert werden. Das Jupyter Notebook `figures/diagrams.ipynb` erstellt die Python-Diagramme (Abhängigkeiten: `pip install -r figures/requirements.txt`).

## Lokale Einrichtung

### Voraussetzungen

Benötigt wird eine aktuelle TeX-Distribution (TeX Live 2023 oder neuer empfohlen) mit `latexmk`, Biber und Perl (für `latexmk` und `makeglossaries`).

**Linux (Debian/Ubuntu):** Alle benötigten Pakete können mit folgendem Befehl installiert werden:

```
sudo apt-get install -y make latexmk texlive texlive-latex-extra texlive-extra-utils texlive-science texlive-lang-german biber chktex
```

Dieser Befehl installiert:

- TeX Live: LaTeX-Distribution
- latexmk: Führt pdflatex, Biber und makeglossaries so oft wie nötig aus
- Biber: Literaturverwaltung mit BibLaTeX
- make: Automatisiert den Build-Prozess
- latexindent: Formatiert LaTeX-Quellcode ordentlich
- chktex: Überprüft auf typografische Fehler und sonstige LaTeX-Probleme

**macOS:** Installiere [MacTeX](https://www.tug.org/mactex/) (z. B. mit `brew install --cask mactex-no-gui`). MacTeX enthält alle benötigten Programme. `make` ist in den Xcode Command Line Tools enthalten (`xcode-select --install`).

**Windows:** Installiere [TeX Live](https://www.tug.org/texlive/windows.html) (empfohlen, enthält Perl) oder [MiKTeX](https://miktex.org/) zusammen mit [Strawberry Perl](https://strawberryperl.com/). Da `make` unter Windows meist nicht verfügbar ist, kann das PDF direkt mit `latexmk` erstellt werden (siehe unten).

**Dev Container:** Alternativ kann das Projekt ohne lokale TeX-Installation in einem [Dev Container](https://code.visualstudio.com/docs/devcontainers/containers) (VS Code mit Docker) oder in GitHub Codespaces geöffnet werden. Alle Pakete und Erweiterungen werden dabei automatisch installiert.

### Visual Studio Code

Als Editor wird [Visual Studio Code (VS Code)](https://code.visualstudio.com/) empfohlen, da alle notwendigen Erweiterungen und Einstellungen für Formatierung, Linting und Rechtschreibprüfung bereits im Ordner `.vscode` konfiguriert sind. Dies schließt die Konfiguration für die Erweiterung [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) und die Rechtschreibprüfung mit [LTeX+](https://marketplace.visualstudio.com/items?itemName=ltex-plus.vscode-ltex-plus) ein. Die Einstellungen definieren einen vollständigen Build-Prozess mit `latexmk` und automatisieren Formatierung sowie Linting. Die Sprache der Rechtschreibprüfung wird über `ltex.language` in `.vscode/settings.json` festgelegt. Die Sprachblöcke in den Beispieldateien werden über `% LTeX: language=...`-Kommentare automatisch in der richtigen Sprache geprüft.

### PDF erstellen

Zuerst muss das Repository heruntergeladen oder geklont werden. Führe anschließend den folgenden Befehl im Hauptverzeichnis des Projekts aus, um das PDF zu erstellen:

```
make
```

Dadurch wird `latexmk -pdf -synctex=1 -interaction=nonstopmode -file-line-error Thesis-Template.tex` ausgeführt. latexmk führt pdflatex, Biber und makeglossaries automatisch so oft wie nötig aus. Anschließend werden die Hilfsdateien gelöscht. Weitere Befehle:

| Befehl | Beschreibung |
| --- | --- |
| `make` | PDF erstellen und Hilfsdateien löschen |
| `make pdf` | PDF erstellen und Hilfsdateien behalten (schnellere weitere Builds) |
| `make watch` | PDF bei jeder Änderung automatisch neu erstellen |
| `make english` | Englische Version `Thesis-Template-EN.pdf` erstellen (unabhängig von `config/metadata.tex`) |
| `make lint` | Alle TeX-Dateien mit chktex prüfen |
| `make clean` | Hilfsdateien löschen |
| `make distclean` | Hilfsdateien, PDF und SyncTeX-Datei löschen |

Ohne `make` (z. B. unter Windows) kann das PDF direkt mit `latexmk -pdf Thesis-Template.tex` erstellt werden.

### GitHub Actions

Der Workflow `.github/workflows/build.yml` erstellt bei jedem Push und Pull Request die deutsche und die englische Version und stellt die PDFs als Artefakte bereit. Beim Push eines Tags (z. B. `v1.0`) werden die PDFs zusätzlich an ein GitHub-Release angehängt.

## KI-Agenten

Die Datei [`AGENTS.md`](AGENTS.md) beschreibt KI-Agenten wie GitHub Copilot, Claude Code, Codex, Cursor oder Gemini CLI den Aufbau des Projekts, den Build-Prozess, die Konventionen der Vorlage und Regeln für wissenschaftliches Arbeiten (z. B. keine erfundenen Quellen und die Kennzeichnung der KI-Nutzung). Die Agenten lesen die Datei automatisch. Bei der Verwendung von KI-Werkzeugen gelten die Vorgaben deiner Fakultät und deiner Prüfer:innen. Die Nutzung kann in der Erklärung angegeben werden (`\ShowAIDeclaration`).

## Contributing

Dieses Repository ist ein persönliches Template. Beiträge (Fehlerberichte, Korrekturen, Vorschläge) sind über Issues oder Pull Requests willkommen.

## Disclaimer

Dieses LaTeX-Template ist eine private Entwicklung und kein offizielles Template der Hochschule München. Es wird unter der MIT-Lizenz veröffentlicht. Das in diesem Repository enthaltene Logo der Hochschule München ist urheberrechtlich geschützt und Eigentum der Hochschule München. Es unterliegt nicht der MIT-Lizenz dieses Projekts. Alle Rechte am Logo (einschließlich Urheber-, Marken- und Nutzungsrechte) verbleiben ausschließlich bei der Hochschule München. Die Verwendung des Logos in wissenschaftlichen Arbeiten (z.B. Abschlussarbeiten) ist in der Regel gestattet, die Verantwortung für eine rechtmäßige Nutzung liegt jedoch bei den Anwender:innen selbst.
