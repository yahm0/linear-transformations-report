# Project Structure - Best Practices Documentation

## Overview

This project follows **LaTeX best practices** for academic reports as documented by:
- LaTeX Wikibooks (en.wikibooks.org/wiki/LaTeX/General_Guidelines)
- TeX StackExchange community standards
- Academic project organization conventions (2024-2025)

## Directory Structure

```
project-d/
├── report.tex              # Main LaTeX source (was: project_d_report.tex)
├── Makefile                # Build automation (outputs to build/)
├── .gitignore              # Ignores build/ directory and temp files
├── README.md               # Main project documentation
│
├── figures/                # All images (standard naming, not "images/")
│   ├── README.md
│   ├── rotation_pi6.png
│   ├── rotation_pi4.png
│   ├── rotation_pi12.png
│   ├── shear.png
│   ├── scale.png
│   ├── swap.png
│   ├── nilpotent.png
│   └── artistic_spiral.png
│
├── scripts/                # Computational code
│   └── generate_figures.m  # MATLAB script to create all figures
│
├── build/                  # Compilation outputs (clean separation)
│   ├── report.pdf          # Final PDF output
│   ├── report.aux
│   ├── report.log
│   ├── report.out
│   ├── report.toc
│   └── compile.log
│
└── docs/                   # Documentation
    ├── STRUCTURE.md        # This file
    ├── COMPILE_GUIDE.md    # Compilation instructions
    ├── PROJECT_SUMMARY.md  # Project summary and features
    ├── README_LATEX.md     # LaTeX documentation
    └── project_draft.md    # Original markdown draft
```

## Best Practices Implemented

### 1. **Separate Build Directory**
✅ All compilation artifacts go to `build/`
- Keeps root directory clean
- Easy to clean (`rm -rf build/`)
- Standard practice in LaTeX projects
- Prevents accidental commits of temp files

### 2. **Standard Naming Conventions**
✅ `figures/` instead of `images/`
- Standard LaTeX convention
- Matches documentation examples
- Universally recognized

✅ `report.tex` instead of `project_d_report.tex`
- Clean, descriptive name
- Follows academic conventions
- Easy to reference

### 3. **Modular Organization**
✅ Separate directories by purpose:
- `scripts/` for computational code
- `docs/` for documentation
- `figures/` for images
- `build/` for outputs

### 4. **Version Control Friendly**
✅ `.gitignore` properly configured:
- Ignores entire `build/` directory
- Ignores LaTeX temp files
- Ignores OS-specific files
- Allows tracking of source files only

### 5. **Documentation**
✅ Comprehensive README.md in root
✅ Specific READMEs in subdirectories
✅ Clear compilation instructions
✅ Project structure documentation

## Comparison: Before vs After

### Before (Initial Structure)
```
project-d/
├── project_d_report.tex
├── project_d_report.pdf
├── project_d_report.aux
├── project_d_report.log
├── project_d_report.out
├── project_d_report.toc
├── images/
│   └── README.md
├── COMPILE_GUIDE.md
├── PROJECT_SUMMARY.md
└── README_LATEX.md
```

**Issues:**
- ❌ Build artifacts mixed with source files
- ❌ Non-standard "images/" directory name
- ❌ Documentation files in root
- ❌ No separation of concerns
- ❌ Verbose file naming

### After (Best Practices Structure)
```
project-d/
├── report.tex
├── figures/
├── scripts/
├── build/
├── docs/
├── Makefile
└── README.md
```

**Improvements:**
- ✅ Clean root directory
- ✅ Clear separation of concerns
- ✅ Standard naming conventions
- ✅ Easy to navigate
- ✅ Version control friendly
- ✅ Professional organization

## Build Workflow

### Development Workflow
```bash
# 1. Generate figures
cd scripts
matlab -batch generate_figures

# 2. Compile PDF
cd ..
pdflatex -output-directory=build report.tex
pdflatex -output-directory=build report.tex  # Second pass for TOC

# 3. View output
open build/report.pdf  # macOS
xdg-open build/report.pdf  # Linux
start build/report.pdf  # Windows
```

### Using Makefile (Unix/Linux/macOS)
```bash
make          # Compile
make clean    # Remove aux files
make cleanall # Remove all build outputs
make view     # Open PDF
```

## Benefits of This Structure

1. **Maintainability**
   - Easy to find files
   - Clear purpose for each directory
   - Logical organization

2. **Collaboration**
   - Standard structure everyone recognizes
   - Easy onboarding for new collaborators
   - Follows academic conventions

3. **Version Control**
   - Only track source files
   - Ignore build artifacts automatically
   - Clean git history

4. **Professionalism**
   - Matches industry standards
   - Follows LaTeX community conventions
   - Demonstrates attention to detail

5. **Scalability**
   - Easy to add new figures
   - Easy to add new scripts
   - Easy to add new documentation
   - Structure supports growth

## References

- **LaTeX Wikibooks**: General Guidelines
  - https://en.wikibooks.org/wiki/LaTeX/General_Guidelines

- **TeX StackExchange**: Folder structure of your work
  - https://tex.stackexchange.com/questions/37524/folder-structure-of-your-work

- **Academic Best Practices**: Data organization
  - Separate raw data, scripts, and outputs
  - Use descriptive directory names
  - Document structure clearly

## Verification Checklist

✅ Build directory exists and contains outputs  
✅ Source files in root directory  
✅ Figures in dedicated directory with standard name  
✅ Scripts separated from source  
✅ Documentation centralized  
✅ .gitignore properly configured  
✅ README.md in root with clear instructions  
✅ Makefile configured for build directory  
✅ LaTeX file references correct paths (figures/)  
✅ Compilation successful with new structure  

## Last Updated

Structure reorganized: October 5, 2025
Verified against: LaTeX best practices 2024-2025

