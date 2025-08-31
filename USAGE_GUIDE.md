# HEST Dataset Analysis Toolkit - Usage Guide

This guide provides detailed instructions on how to use the HEST Dataset Analysis Toolkit effectively.

## 📋 **Prerequisites**

### **System Requirements**
- **Operating System**: macOS, Linux, or Windows (with WSL)
- **Memory**: Minimum 8GB RAM (16GB recommended for large datasets)
- **Storage**: At least 2GB free space for metadata and scripts

### **Software Requirements**
- **R**: Version 4.0.0 or higher
- **Python**: Version 3.8.0 or higher (optional, for Jupyter notebooks)
- **Git**: For version control

## 🚀 **Installation**

### **1. Clone the Repository**
```bash
git clone https://github.com/TrigosTeam/hest-dataset-analysis.git
cd hest-dataset-analysis
```

### **2. Install R Dependencies**
```r
# In R console or RStudio
install.packages(c(
  "tidyverse",    # Data manipulation and visualization
  "ggplot2",      # Advanced plotting
  "dplyr",        # Data manipulation
  "readr",        # Fast data reading
  "stringr",      # String manipulation
  "forcats"       # Factor handling
))
```

### **3. Install Python Dependencies (Optional)**
```bash
# For Jupyter notebook support
pip install pandas numpy matplotlib seaborn jupyter

# Or create a conda environment
conda create -n hest python=3.9
conda activate hest
conda install pandas numpy matplotlib seaborn jupyter
```

## 📊 **Data Preparation**

### **1. Download HEST Data**
```bash
# Download specific samples (recommended for testing)
python download_hest_to_hist2st.py

# Or download via Python API
python -c "
from datasets import load_dataset
# Download specific samples
dataset = load_dataset('MahmoodLab/hest', 
                      cache_dir='hest_data',
                      patterns=['*INT22*', '*MEND159*'])
"
```

### **2. Verify Data Structure**
```bash
# Check if data is properly organized
ls -la data/processed/
ls -la hest_data/
```

## 🔍 **Running Analyses**

### **1. Basic Metadata Analysis**
```bash
# Generate comprehensive overview
Rscript analysis/scripts/vis_all.R

# Create human cancer analysis
Rscript analysis/scripts/human_cancer.R

# Generate human-only analysis
Rscript analysis/scripts/vis_homo.R
```

### **2. Interactive Exploration**
```bash
# Launch Jupyter notebook
jupyter notebook analysis/notebooks/hest_metadata_vis.ipynb
```

### **3. Custom Analysis**
```bash
# Modify R scripts for specific needs
# Edit analysis/scripts/vis_all.R
# Change filter conditions, colors, or plot types
```

## 📈 **Understanding the Outputs**

### **Generated Plots**
- **`vis_all.png`**: Complete dataset overview by organ, species, and technology
- **`human_cancer.png`**: Human cancer samples analysis (Visium vs Xenium)
- **`human_visium_xinium.png`**: Technology comparison for human samples

### **Data Files**
- **`HEST_metadata_summary_tidy.csv`**: Clean, analysis-ready metadata
- **`organ_disease_species_tech.csv`**: Cross-tabulated summary statistics
- **`initial_stats/`**: Detailed statistics by category

## 🔧 **Customization Guide**

### **1. Modifying Sample Selection**
```r
# In any R script, modify the filter conditions
df <- read_csv("data/processed/HEST_metadata_summary_tidy.csv") %>%
  filter(
    # Select specific species
    species == "Homo sapiens",
    
    # Select specific technologies
    st_technology %in% c("Visium", "Xenium"),
    
    # Select specific organs
    organ %in% c("Brain", "Breast"),
    
    # Select disease states
    disease_state %in% c("Cancer", "Tumor")
  )
```

### **2. Changing Plot Aesthetics**
```r
# Modify colors
scale_fill_brewer(palette = "Set1")  # Change color palette

# Modify plot dimensions
theme(plot.width = 14, plot.height = 10)

# Modify text sizes
theme(axis.text = element_text(size = 12),
      axis.title = element_text(size = 14))
```

### **3. Adding New Visualizations**
```r
# Create new R script in analysis/scripts/
# Follow naming convention: vis_[description].R

# Example structure:
library(tidyverse)

# 1. Load data
df <- read_csv("data/processed/HEST_metadata_summary_tidy.csv")

# 2. Process data
df_processed <- df %>%
  filter(/* your conditions */) %>%
  group_by(/* your groups */) %>%
  summarise(/* your calculations */)

# 3. Create plot
ggplot(df_processed, aes(/* your aesthetics */)) +
  geom_/* your geometry */() +
  theme_bw() +
  labs(title = "Your Title")

# 4. Save plot
ggsave("analysis/figures/your_plot.png", 
       width = 12, height = 8, dpi = 300)
```

## 📝 **Best Practices**

### **1. Data Management**
- Always work with processed metadata files in `data/processed/`
- Keep original data in `data/raw/` for reference
- Use relative paths in scripts for portability

### **2. Script Organization**
- Place new R scripts in `analysis/scripts/`
- Follow naming convention: `vis_[description].R`
- Include comments explaining complex operations

### **3. Output Management**
- Save plots in `analysis/figures/`
- Save analysis results in `analysis/outputs/`
- Use descriptive filenames

### **4. Reproducibility**
- Set random seeds at the beginning of scripts
- Document all data transformations
- Use version control for script changes

## 🐛 **Troubleshooting**

### **Common Issues**

#### **1. R Package Errors**
```r
# Install missing packages
install.packages("package_name")

# Check package versions
packageVersion("tidyverse")
```

#### **2. File Path Errors**
```bash
# Check current working directory
pwd

# Verify file exists
ls -la data/processed/
```

#### **3. Memory Issues**
```r
# Clear R workspace
rm(list = ls())
gc()

# Load data in chunks
df <- read_csv("data/processed/HEST_metadata_summary_tidy.csv",
               n_max = 1000)  # Load first 1000 rows
```

#### **4. Plot Rendering Issues**
```r
# Check R graphics device
dev.cur()

# Reset graphics device
dev.off()
```

## 📚 **Additional Resources**

### **Documentation**
- [Original HEST Documentation](https://hest.readthedocs.io/)
- [HEST-1k Paper](https://arxiv.org/abs/2406.16192)
- [HuggingFace Dataset](https://huggingface.co/datasets/MahmoodLab/hest)

### **Support**
- **GitHub Issues**: Report bugs and request features
- **Lab Support**: Contact TrigosTeam members
- **Community**: Check original HEST repository for updates

## 🔄 **Updating the Toolkit**

### **1. Pull Latest Changes**
```bash
git pull origin main
```

### **2. Update Dependencies**
```r
# Update R packages
update.packages()

# Check for new versions
packageVersion("tidyverse")
```

### **3. Verify Compatibility**
```bash
# Test basic functionality
Rscript analysis/scripts/vis_all.R
```

---

**Need Help?** Create an issue on GitHub or contact your lab colleagues!
