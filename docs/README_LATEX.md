# LaTeX Project Structure

This directory contains the LaTeX source files for **The Art of Linear Transformations** (Project D) technical report.

## Directory Structure

```
project-d/
├── project_d_report.md          # Markdown/LaTeX hybrid draft (reference)
├── project_d_report.tex         # Main LaTeX source file
├── Makefile                     # Build automation
├── .gitignore                   # Git ignore patterns
├── images/                      # Figures directory
│   ├── README.md               # Instructions for generating figures
│   ├── rotation_pi6.png        # (Generated from MATLAB)
│   ├── rotation_pi4.png        # (Generated from MATLAB)
│   ├── rotation_pi12.png       # (Generated from MATLAB)
│   ├── shear.png               # (Generated from MATLAB)
│   ├── scale.png               # (Generated from MATLAB)
│   ├── swap.png                # (Generated from MATLAB)
│   ├── nilpotent.png           # (Generated from MATLAB)
│   └── artistic_spiral.png     # (Generated from MATLAB)
└── README_LATEX.md             # This file
```

## Building the Document

### Option 1: Using Make (Recommended)

```bash
# Compile the PDF
make

# Clean auxiliary files
make clean

# Clean everything including PDF
make cleanall

# View the PDF (platform-dependent)
make view
```

### Option 2: Manual Compilation

```bash
# Compile (run twice for table of contents)
pdflatex project_d_report.tex
pdflatex project_d_report.tex
```

### Option 3: Using LaTeX IDE

Open `project_d_report.tex` in your favorite LaTeX editor:
- **Overleaf** (web-based)
- **TeXstudio**
- **TeXworks**
- **VS Code** with LaTeX Workshop extension

## Required LaTeX Packages

The document uses the following packages (usually included in standard distributions):

- `geometry` - Page layout
- `amsmath, amssymb, amsthm` - Mathematics
- `graphicx` - Images
- `float` - Figure positioning
- `listings` - Code formatting
- `xcolor` - Colors
- `hyperref` - Hyperlinks
- `tocloft` - Table of contents formatting
- `fancyhdr` - Headers and footers

## Workflow

### Current Status: STARTER TEMPLATE

The `project_d_report.tex` file currently contains:
- ✅ Complete preamble with all package imports
- ✅ Title page
- ✅ Abstract
- ✅ Table of contents
- ✅ Motivation section
- ✅ One example subsection (Rotation by π/6)
- ✅ Nomenclature table
- ✅ References section
- ✅ Appendix structure
- ⚠️  **TODO:** Complete remaining mathematical discussion sections
- ⚠️  **TODO:** Complete discussion and conclusions
- ⚠️  **TODO:** Add all MATLAB code to appendix

### Next Steps

1. **Generate Figures**
   - Run the MATLAB code from `project_d_report.md` Appendix
   - Save each figure to the `images/` directory
   - Follow naming conventions in `images/README.md`

2. **Complete LaTeX Conversion**
   - Copy content from `project_d_report.md` 
   - Convert markdown math `$...$` to LaTeX `\(...\)`
   - Convert display math `$$...$$` to `\[...\]`
   - Add remaining subsections (3.2-3.6)
   - Complete Discussion and Conclusions section
   - Add full MATLAB code to Appendix

3. **Format and Polish**
   - Adjust figure sizes and placement
   - Check all cross-references
   - Proofread text
   - Verify all equations render correctly

4. **Final Compilation**
   ```bash
   make clean
   make
   ```

## Tips

- **Incremental Building:** Compile frequently to catch errors early
- **Figure Placement:** Use `[H]` for precise positioning, `[htbp]` for flexible
- **Math Mode:** Inline math uses `\(...\)`, display uses `\[...\]` or `equation` environment
- **Code Listings:** MATLAB code is auto-formatted with syntax highlighting
- **Page Breaks:** Use `\newpage` or `\clearpage` to force new pages

## Troubleshooting

### "File not found" errors for images
- Ensure images are saved in the `images/` directory
- Check filenames match exactly (case-sensitive on Unix systems)
- Verify image format is supported (.png, .jpg, .pdf)

### Table of contents not updating
- Run `pdflatex` twice (first run generates TOC data, second inserts it)

### Math symbols not rendering
- Ensure `amsmath` package is loaded in preamble
- Check for missing `$` or `\)` delimiters

## Resources

- [LaTeX Wikibook](https://en.wikibooks.org/wiki/LaTeX)
- [Overleaf Documentation](https://www.overleaf.com/learn)
- [CTAN Package Archive](https://www.ctan.org/)

