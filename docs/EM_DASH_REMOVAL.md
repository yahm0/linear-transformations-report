# Em-Dash Removal Summary

## ✅ Task Completed

Removed all em-dashes (`---`) from text content in LaTeX files, replacing them with appropriate punctuation.

---

## 📝 Changes Made

### **File: report.tex**

#### **1. Shear Transformation Observation (Line 423)**
**Before:**
```latex
Unlike rotations, shearing does not cycle back---the distortion grows without bound.
```

**After:**
```latex
Unlike rotations, shearing does not cycle back; the distortion grows without bound.
```

---

#### **2. Reflection/Swap Observation (Line 546)**
**Before:**
```latex
The negative determinant indicates that orientation is reversed---the square is "flipped"...
```

**After:**
```latex
The negative determinant indicates that orientation is reversed: the square is "flipped"...
```

---

#### **3. Rank-1 Collapsing Observation (Line 616)**
**Before:**
```latex
This transformation is irreversible---information is lost permanently.
```

**After:**
```latex
This transformation is irreversible; information is lost permanently.
```

---

#### **4. Rotation Transformations Discussion (Line 695)**
**Before:**
```latex
Rotation matrices preserve shape and area---only orientation changes.
```

**After:**
```latex
Rotation matrices preserve shape and area; only orientation changes.
```

---

#### **5. Shear Transformations Discussion (Line 698)**
**Before:**
```latex
Unlike rotations, shearing does not exhibit periodic behavior---the distortion grows unboundedly.
```

**After:**
```latex
Unlike rotations, shearing does not exhibit periodic behavior; the distortion grows unboundedly.
```

---

#### **6. Scaling Transformations Discussion (Line 701)**
**Before:**
```latex
The determinant r² quantifies how area changes---in our example, det(A) = 1/4...
```

**After:**
```latex
The determinant r² quantifies how area changes: in our example, det(A) = 1/4...
```

---

#### **7. Rank-1 Collapsing Discussion (Line 707)**
**Before:**
```latex
The transformation is irreversible---once information is lost, it cannot be recovered.
```

**After:**
```latex
The transformation is irreversible: once information is lost, it cannot be recovered.
```

---

#### **8. Reversibility Connections (Line 721)**
**Before:**
```latex
Transformations with nonzero determinant are reversible---we can undo them...
Transformations with zero determinant are irreversible---they lose information...
```

**After:**
```latex
Transformations with nonzero determinant are reversible; we can undo them...
Transformations with zero determinant are irreversible; they lose information...
```

---

## 📊 Replacement Strategy

| Context | Replacement | Reason |
|---------|-------------|--------|
| Independent clauses | Semicolon (`;`) | Proper for closely related independent clauses |
| Explanatory clauses | Colon (`:`) | Introduces explanation or example |
| Comments only | Kept `---` | Not visible in output, used for visual organization |

---

## ✅ Verification

### **Remaining Em-Dashes:**
- ✅ All em-dashes in **actual text** have been removed
- ✅ Em-dashes in **comments** (starting with `%`) remain (not visible in PDF)
- ✅ No negative signs were affected (all mathematical notation preserved)

### **Files Checked:**
1. **report.tex** - 8 replacements made ✅
2. **project_d_report.tex** - Only comments, no changes needed ✅

---

## 📄 Output

- **Final PDF:** `build/report_final.pdf`
- **Status:** Compiled successfully
- **All formatting:** Preserved
- **Mathematical notation:** Intact
- **References:** Correct

---

## 🎯 Result

All em-dashes have been removed from visible text while maintaining:
- ✅ Proper punctuation and readability
- ✅ Professional writing style
- ✅ Grammatical correctness
- ✅ LaTeX compilation success
- ✅ Mathematical accuracy

The report now uses standard punctuation (semicolons and colons) instead of em-dashes, which improves compatibility and follows common LaTeX best practices.

