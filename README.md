# @Raihan PK's Resume

A modular LaTeX resume template with three variants: Software Engineer, AI Engineer, and Full CV. Built with a clean, ATS friendly design using only open source packages.

## What is this

Three targeted CV layouts built from the same modular source files. Each variant emphasizes different skills and projects while keeping the same core experiences. The template uses A4 paper with tight margins to fit dense content on a single page where needed.

## Structure

```
.
├── resume-swe.tex      # Software Engineer (1 page)
├── resume-ai.tex       # AI Engineer (1 page)
├── resume-full.tex     # Full CV (2 pages)
├── custom-commands.tex # Shared LaTeX macros
├── Makefile            # Build automation
├── src/
│   ├── heading.tex     # Name, contact, about me
│   ├── swe/            # SWE variant sections
│   ├── ai/             # AI variant sections
│   └── full/           # Full variant sections
├── resume/             # Compiled PDF output
├── .gitignore
├── LICENSE
└── README.md
```

Each variant under `src/` contains five section files: `education.tex`, `work-experience.tex`, `projects-leadership.tex`, `achievements.tex`, and `skills.tex`. The heading is shared across all variants.

## Compile

You need a TeX distribution and `latexmk`.

### Quick start (recommended)

```
make all      # compile all three CVs to resume/
make swe      # SWE only
make ai       # AI only
make full     # Full only
make clean    # remove all output
```

The Makefile handles compilation, garbage cleanup, and outputs clean PDFs to `resume/` with no leftover build artifacts.

### Manual compile

#### macOS

Install BasicTeX then the required packages:

```
brew install basictex
sudo tlmgr install fontawesome5 enumitem titlesec marvosym
```

Compile any variant (output goes to `resume/`):

```
latexmk -pdf -outdir=resume -jobname=resume-swe resume-swe.tex
latexmk -pdf -outdir=resume -jobname=resume-ai resume-ai.tex
latexmk -pdf -outdir=resume -jobname=resume-full resume-full.tex
```

#### Linux

Install TeX Live:

```
sudo apt install texlive-latex-recommended texlive-latex-extra latexmk
```

Then run the same `latexmk` commands as macOS.

#### Windows

Install MiKTeX from [miktex.org](https://miktex.org). Missing packages install automatically on first compile. Run:

```
latexmk -pdf -outdir=resume -jobname=resume-swe resume-swe.tex
```

## Customize

1. Edit the section files under `src/[variant]/` to change content.
2. Edit `src/heading.tex` to update your name and contact details.
3. Edit `custom-commands.tex` if you need different formatting macros.

Each variant shares the same underlying commands, so any layout change applies to all three.

## AI Agent Skills

This repo includes a `resume-optimizer` skill for AI coding agents (OpenCode, Claude Code, Codex CLI). It provides four tools: ATS diagnostic scan, live job market gap analysis, XYZ bullet rewriting, and mock interview practice. The skill auto-loads when you mention "resume", "ATS scan", or "mock interview". See `.agents/skills/resume-optimizer/`.

## Credits

Template by [Raihan Putra Kirana](https://github.com/raihanpka). Free to use and modify under the MIT License. If you find this useful, a star or attribution is appreciated but not required.