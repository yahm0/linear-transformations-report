# Makefile for LaTeX Report (Best Practices Structure)
# Follows standard LaTeX project organization with build/ directory

# Configuration
MAIN = report
BUILD_DIR = build
LATEX = pdflatex
LATEX_FLAGS = -output-directory=$(BUILD_DIR) -interaction=nonstopmode

# Main targets
.PHONY: all clean cleanall view help

all: $(BUILD_DIR)/$(MAIN).pdf

# Create build directory if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Compile PDF (run twice for TOC and cross-references)
$(BUILD_DIR)/$(MAIN).pdf: $(MAIN).tex | $(BUILD_DIR)
	$(LATEX) $(LATEX_FLAGS) $(MAIN).tex
	$(LATEX) $(LATEX_FLAGS) $(MAIN).tex

# Clean build artifacts (keep PDF)
clean:
	rm -f $(BUILD_DIR)/*.aux $(BUILD_DIR)/*.log $(BUILD_DIR)/*.out \
	      $(BUILD_DIR)/*.toc $(BUILD_DIR)/*.lof $(BUILD_DIR)/*.lot \
	      $(BUILD_DIR)/*.fls $(BUILD_DIR)/*.fdb_latexmk \
	      $(BUILD_DIR)/*.synctex.gz $(BUILD_DIR)/*.bbl \
	      $(BUILD_DIR)/*.blg $(BUILD_DIR)/*.bcf $(BUILD_DIR)/*.run.xml

# Clean everything including PDF
cleanall: clean
	rm -f $(BUILD_DIR)/$(MAIN).pdf

# View the PDF
view: $(BUILD_DIR)/$(MAIN).pdf
	@if command -v xdg-open > /dev/null; then \
		xdg-open $(BUILD_DIR)/$(MAIN).pdf; \
	elif command -v open > /dev/null; then \
		open $(BUILD_DIR)/$(MAIN).pdf; \
	elif command -v start > /dev/null; then \
		start $(BUILD_DIR)/$(MAIN).pdf; \
	else \
		echo "Could not detect PDF viewer"; \
	fi

# Show help
help:
	@echo "LaTeX Report Build System"
	@echo ""
	@echo "Targets:"
	@echo "  all       - Compile PDF (default)"
	@echo "  clean     - Remove auxiliary files (keep PDF)"
	@echo "  cleanall  - Remove all build outputs including PDF"
	@echo "  view      - Open PDF in default viewer"
	@echo "  help      - Show this message"
	@echo ""
	@echo "Output: $(BUILD_DIR)/$(MAIN).pdf"
