# The Art of Linear Transformations 
 

A technical report exploring geometric interpretations of linear transformations through visualization and analysis of 2×2 matrices.

---

## 📖 Project Overview

This project investigates how various classes of matrices transform a unit square in the Euclidean plane, revealing fundamental connections between algebraic properties (determinant, eigenvalues, rank) and geometric effects (rotation, shearing, scaling, reflection, dimension collapse).

### Transformations Studied
- **Rotation** (π/6, π/4, π/12) – Periodic behavior and mandala patterns
- **Shear** – Unbounded growth with area preservation
- **Scaling** – Geometric convergence
- **Reflection** – Involution property (A² = I)
- **Nilpotent** – Dimension reduction (A² = 0)
- **Artistic Composition** – Combined transformations creating spiral patterns

---

## 📁 Project Structure

```
linear-transformations-report/
├── report.tex              # Main LaTeX source (1,129 lines)
├── README.md               # Project documentation
├── Makefile                # Build automation
├── .gitignore              # Git ignore rules
├── build/                  # Compilation outputs
│   ├── report.pdf         # Final PDF (30+ pages)
│   └── *.aux, *.log       # LaTeX auxiliary files
├── figures/                # Generated visualizations (8 PNG files)
│   ├── rotation_pi6.png   # 30° rotation pattern
│   ├── rotation_pi4.png   # 45° rotation cycle
│   ├── rotation_pi12.png  # 15° rotation pattern
│   ├── shear.png          # Progressive shearing
│   ├── scale.png          # Geometric scaling
│   ├── swap.png           # Reflection transformation
│   ├── nilpotent.png      # Dimensional collapse
│   ├── artistic_spiral.png # Creative composition
│   └── README.md          # Figure generation guide
├── scripts/                # MATLAB code
│   └── generate_figures.m # Automated figure generation
└── docs/                   # Documentation
    └── COMPILE_GUIDE.md   # Build instructions & troubleshooting
```

This structure follows **LaTeX best practices**:
- ✅ Clean root directory with main source file
- ✅ Separate `build/` for compilation artifacts
- ✅ `figures/` for all generated images
- ✅ `scripts/` for computational code
- ✅ Minimal, essential documentation

---

## 🚀 Quick Start

### 1. Generate Figures

```bash
cd scripts
matlab -batch generate_figures
# or open MATLAB and run: generate_figures
```

This creates **8 PNG files** in `figures/` directory:
- 3 rotation patterns (π/6, π/4, π/12)
- Shear, scaling, swap/reflection, nilpotent transformations
- 1 artistic spiral composition

### 2. Compile PDF

```bash
make
# Output: build/report.pdf
```

Or manually:
```bash
pdflatex -output-directory=build report.tex
pdflatex -output-directory=build report.tex  # Run twice for TOC
```

### 3. View PDF

```bash
make view
# or open: build/report.pdf
```

---

## 📊 Document Features

The report includes **textbook-quality formatting**:

### Visual Enhancements
- ✨ **Color-coded sections** (deep blue headers, professional palette)
- ✨ **Custom theorem environments** (definition, observation, key properties, important notes)
- ✨ **Framed figures** with professional captions
- ✨ **Syntax-highlighted MATLAB code** (blue keywords, green comments)
- ✨ **Boxed matrices** in purple color
- ✨ **Professional headers/footers** with color accents

### Content Structure
- **Title Page** with colored abstract
- **Table of Contents** (auto-generated, hyperlinked)
- **Motivation** – Real-world applications and project objectives
- **Mathematical Discussion** – Five transformation types + artistic composition
  - Rotation (3 angles: π/6, π/4, π/12)
  - Shear transformation
  - Scaling transformation
  - Reflection/swap transformation
  - Nilpotent transformation (rank-1, dimension collapse)
  - Artistic composition (spiral pattern)
- **Discussion & Conclusions** – Algebraic-geometric connections
- **Nomenclature** – Symbol definitions in colored table
- **References** – Six academic sources
- **Appendix** – Complete MATLAB code (8 figures)

**Total:** 30+ pages of publication-quality technical writing

---

## 🛠️ Requirements

### For Compilation
- **LaTeX Distribution:**
  - TeX Live 2024+ (recommended)
  - MiKTeX
  - Or use [Overleaf](https://www.overleaf.com) (online)

- **Required LaTeX Packages:**
  - `tcolorbox` (colored boxes)
  - `titlesec` (section formatting)
  - `listings` (code highlighting)
  - `xcolor` (colors)
  - Standard packages: `amsmath`, `graphicx`, `hyperref`, etc.

### For Figure Generation
- **MATLAB** R2020b or newer (or GNU Octave)
- Image Processing Toolbox (for `saveas`)

---

## 📝 Build Commands

### Using Makefile (Recommended)

```bash
make          # Compile PDF
make clean    # Remove auxiliary files (keep PDF)
make cleanall # Remove all build outputs
make view     # Open PDF in default viewer
make help     # Show all commands
```

### Manual Compilation

```bash
# Compile
pdflatex -output-directory=build report.tex
pdflatex -output-directory=build report.tex

# Clean
rm -f build/*.aux build/*.log build/*.out build/*.toc

# Clean all
rm -f build/*
```

---

## 🎨 Customization

### Change Colors
Edit `report.tex` lines 18-24:
```latex
\definecolor{sectioncolor}{RGB}{0,51,102}        % Section headers
\definecolor{theoremcolor}{RGB}{230,240,250}     % Definition boxes
```

### Update Author Info
Edit `report.tex` line 84:
```latex
Instructor: [Instructor Name]\\
```

### Modify Margins
Edit `report.tex` line 6:
```latex
\usepackage[margin=1in,headheight=14pt]{geometry}
```

---

## 📚 Documentation

- **[COMPILE_GUIDE.md](docs/COMPILE_GUIDE.md)** – Detailed compilation instructions, troubleshooting, and platform-specific setup
- **[figures/README.md](figures/README.md)** – Figure generation guide and MATLAB instructions

---

## 🎓 Academic Integrity

This project template follows standard LaTeX best practices for academic reports. The mathematical content, analysis, and MATLAB implementations are original work.

### Rubric Coverage (100 points)
- **Content** (50 pts): All transformations analyzed with complete solutions
- **Background** (15 pts): Citations and external sources included
- **Format** (10 pts): Follows engineering report structure
- **Technology** (10 pts): Complete MATLAB implementation
- **Writing** (15 pts): Professional presentation with illustrations

---

## 📄 License

This project demonstrates technical writing and scientific computing skills.

---

## 🤝 Contributing

This is an individual academic project. Collaboration follows course policies.

---

## 📧 Contact

**Author**  
Technical Report Project

---

## 🎯 Quick Reference

| Task | Command |
|------|---------|
| Generate figures | `cd scripts && matlab -batch generate_figures` |
| Compile PDF | `make` |
| View PDF | `make view` or `open build/report.pdf` |
| Clean build | `make clean` |
| Fresh compile | `make cleanall && make` |

---

## ✨ Highlights

- 🎨 **Textbook-style formatting** with custom colors and professional boxes
- 📐 **8 high-quality visualizations** showing geometric effects of transformations
- 💻 **Complete MATLAB implementation** with automated figure generation
- 📝 **30+ page technical report** following engineering documentation standards
- 🔗 **Hyperlinked navigation** throughout the document (TOC, figures, references)
- ✅ **Professional structure** following LaTeX best practices
- 🧹 **Clean repository** with only essential files for portfolio showcase
- 📊 **1,129 lines** of production LaTeX code
- 🎓 **Portfolio-ready** with anonymized content

---

## 🎯 Skills Demonstrated

This project showcases:
- **Technical Writing** – Engineering-style report with clear explanations
- **LaTeX Typesetting** – Advanced document preparation with custom environments
- **MATLAB Programming** – Computational visualization and automation
- **Mathematical Analysis** – Linear algebra and geometric interpretations
- **Project Organization** – Clean structure, version control, reproducible workflow

---

**Built with LaTeX, MATLAB, and attention to detail.** 🚀

