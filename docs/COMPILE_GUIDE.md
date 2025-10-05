# Quick Compilation Guide

## 🎨 Textbook Features Added

Your LaTeX document now includes:

### ✨ **Visual Enhancements**
- **Color-coded sections** (deep blue headers, professional palette)
- **Custom colored boxes** for:
  - 🔵 Definitions (light blue background)
  - 🟡 Observations (light yellow background)
  - 🟢 Key Properties (light green background)
  - 🔴 Important notes (light red background)
- **Framed figures** with professional captions
- **Enhanced title page** with colored box
- **Professional headers/footers** with color accents
- **Syntax-highlighted MATLAB code** with gray background

### 📐 **Mathematical Formatting**
- **Boxed matrices** in definition blocks (purple color)
- **Professional equation numbering**
- **Custom theorem environments** (textbook style)
- **Color-coded section numbering**
- **Enhanced typography** with proper spacing

### 📚 **Textbook-Style Elements**
- **Definition boxes** with colored frames
- **Observation boxes** for results
- **Key Properties boxes** highlighting important facts
- **Important Connection boxes** for conclusions
- **Professional nomenclature table** in colored box
- **Enhanced references** section

## 🚀 How to Compile

### **Option 1: Using Make (Easiest)**
```bash
make
```

### **Option 2: Manual Compilation**
```bash
pdflatex project_d_report.tex
pdflatex project_d_report.tex  # Run twice for TOC
```

### **Option 3: Using Overleaf**
1. Upload `project_d_report.tex` to Overleaf
2. Upload `images/` folder
3. Click "Recompile"

## ⚠️ Required Packages

All packages are standard in most LaTeX distributions. If you get errors, ensure you have:

### Core Packages
- `tcolorbox` (for colored boxes) ← **KEY FOR TEXTBOOK LOOK**
- `titlesec` (for colored section headers)
- `xcolor` (for color definitions)
- `booktabs` (for professional tables)

### Installation (if needed)
- **MiKTeX:** Packages auto-install when first used
- **TeX Live:** Usually included by default
- **Overleaf:** All packages available

## 📋 Before Compiling Checklist

- [ ] Create `images/` folder
- [ ] Generate 8 MATLAB figures (or use placeholders)
- [ ] Replace `[Instructor Name]` on title page
- [ ] Run MATLAB code to create figures

## 🎨 Color Scheme

The document uses a professional academic color palette:

| Element | Color | Usage |
|---------|-------|-------|
| Sections | Deep Blue `#003366` | Section headers |
| Subsections | Medium Blue `#0066CC` | Subsection headers |
| Definitions | Light Blue `#E6F0FA` | Definition backgrounds |
| Observations | Light Yellow `#FFFAEB` | Observation backgrounds |
| Properties | Light Green `#F0FFF0` | Key properties backgrounds |
| Important | Light Red `#FFF0F0` | Important notes |
| Matrices | Dark Magenta `#8B008B` | Matrix equations |
| Code | Light Gray `#F5F5F5` | Code backgrounds |

## 📊 Expected Output

Your PDF will look like a professional linear algebra textbook with:
- ✅ Color-coded sections
- ✅ Professional boxed theorems and definitions
- ✅ Framed, captioned figures
- ✅ Syntax-highlighted code
- ✅ Enhanced title page with abstract
- ✅ Auto-generated table of contents
- ✅ Professional headers/footers
- ✅ Nomenclature table in colored box

## 🐛 Troubleshooting

### Missing figure errors
```latex
! LaTeX Error: File `images/rotation_pi6.png' not found.
```
**Solution:** Create placeholder images or run MATLAB code first

### tcolorbox errors
```latex
! Undefined control sequence. \begin{definition}
```
**Solution:** Install `tcolorbox` package or use Overleaf

### Color not showing
**Solution:** Ensure `xcolor` package is loaded

## 📁 Project Structure

```
project-d/
├── project_d_report.tex     ← MAIN FILE (compile this)
├── images/
│   ├── rotation_pi6.png
│   ├── rotation_pi4.png
│   ├── rotation_pi12.png
│   ├── shear.png
│   ├── scale.png
│   ├── swap.png
│   ├── nilpotent.png
│   └── artistic_spiral.png
└── Makefile
```

## 🎓 Result

You'll get a **publication-quality PDF** that looks like it came from a professional linear algebra textbook, complete with:
- Professional color scheme
- Boxed theorems and definitions
- Enhanced mathematical formatting
- Textbook-style layout
- All content from your markdown file

**Total Pages:** ~20-25 pages with all figures

