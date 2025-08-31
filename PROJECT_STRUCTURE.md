# HEST Dataset Analysis Toolkit - Project Structure

## 📁 **Directory Structure**

```
hest-dataset-analysis/
├── 📁 analysis/                          # Analysis workflows
│   ├── 📁 scripts/                       # R visualization scripts
│   │   ├── vis_all.R                     # Comprehensive overview
│   │   ├── vis_all_v1.R                  # Optimized version
│   │   ├── vis_all_v1_optimized.R        # Further optimized
│   │   ├── human_cancer.R                # Human cancer analysis
│   │   └── vis_homo.R                    # Human-only analysis
│   ├── 📁 notebooks/                     # Jupyter notebooks
│   │   └── hest_metadata_vis.ipynb      # Interactive exploration
│   ├── 📁 outputs/                       # Generated results
│   └── 📁 figures/                       # Generated plots
│
├── 📁 data/                              # Data management
│   ├── 📁 raw/                           # Original HEST files
│   └── 📁 processed/                     # Clean metadata
│       ├── HEST_metadata_summary_tidy.csv
│       ├── organ_disease_species_tech.csv
│       └── 📁 initial_stats/             # Category statistics
│
├── 📁 docs/                              # Documentation
│   └── 📁 source/                        # Source documentation
│
├── 📁 tutorials/                         # Original HEST tutorials
├── 📁 assets/                            # Supporting files
├── 📁 bench_config/                      # Benchmark configuration
├── 📁 src/                               # Source code
│
├── 📁 hest_data/                         # HEST dataset (gitignored)
├── 📁 .git/                              # Version control
│
├── 📄 README.md                          # Main project documentation
├── 📄 USAGE_GUIDE.md                     # Detailed usage instructions
├── 📄 PROJECT_OVERVIEW.md                # Project architecture
├── 📄 PROJECT_STRUCTURE.md               # This file
├── 📄 project_config.yaml                # Configuration parameters
├── 📄 requirements.txt                    # Python dependencies
├── 📄 install_r_packages.R               # R package installer
├── 📄 quick_start.sh                     # Setup and run script
├── 📄 .gitignore                         # Git ignore rules
├── 📄 LICENSE.md                         # Project license
└── 📄 .readthedocs.yaml                  # Documentation config
```

## 🔧 **Core Files Description**

### **Documentation Files**
- **`README.md`**: Main project overview and quick start
- **`USAGE_GUIDE.md`**: Comprehensive usage instructions
- **`PROJECT_OVERVIEW.md`**: Technical architecture and capabilities
- **`PROJECT_STRUCTURE.md`**: This directory structure guide

### **Configuration Files**
- **`project_config.yaml`**: Centralized configuration parameters
- **`.gitignore`**: Git ignore rules for large files
- **`.readthedocs.yaml`**: Documentation build configuration

### **Dependency Files**
- **`requirements.txt`**: Python package requirements
- **`install_r_packages.R`**: R package installation script

### **Utility Scripts**
- **`quick_start.sh`**: Automated setup and analysis script
- **`download_hest_to_hist2st.py`**: Data download utility

## 📊 **Analysis Scripts Overview**

### **Core Visualization Scripts**
| Script | Purpose | Output |
|--------|---------|---------|
| `vis_all.R` | Complete dataset overview by organ, species, technology | `vis_all.png` |
| `vis_all_v1.R` | Optimized overview | `vis_all_v1.png` |
| `vis_all_v1_optimized.R` | Further optimized | `vis_all_v1_optimized.png` |
| `human_cancer.R` | Human cancer analysis | `human_cancer.png` |
| `vis_homo.R` | Human-only analysis | `human_visium_xinium.png` |

### **Script Features**
- **Modular Design**: Each script can run independently
- **Configurable**: Easy to modify parameters and filters
- **Professional Output**: Publication-ready plots
- **Error Handling**: Robust error checking and reporting

## 🚀 **Quick Start Workflow**

### **1. Initial Setup**
```bash
# Clone and setup
git clone https://github.com/TrigosTeam/hest-dataset-analysis.git
cd hest-dataset-analysis
./quick_start.sh
```

### **2. Data Preparation**
```bash
# Download HEST data
python download_hest_to_hist2st.py
```

### **3. Run Analysis**
```bash
# Generate all visualizations
Rscript analysis/scripts/vis_all.R
Rscript analysis/scripts/human_cancer.R
```

### **4. Explore Results**
```bash
# View generated plots
ls analysis/figures/
# Open notebook for interactive exploration
jupyter notebook analysis/notebooks/hest_metadata_vis.ipynb
```

## 📈 **Output Structure**

### **Generated Plots**
```
analysis/figures/
├── vis_all.png                    # Complete overview
├── vis_all_v1.png                 # Optimized overview
├── vis_all_v1_optimized.png       # Further optimized
├── human_cancer.png               # Human cancer analysis
└── human_visium_xinium.png        # Technology comparison
```

### **Analysis Results**
```
analysis/outputs/
├── metadata/                       # Metadata analysis results
├── qc/                            # Quality control reports
└── statistics/                     # Statistical summaries
```

## 🔒 **Security and Data Management**

### **Git Ignored Files**
- **Large Data**: HEST dataset files (>1TB)
- **Model Weights**: Neural network checkpoints
- **Temporary Files**: Cache and log files
- **Personal Data**: User-specific configurations

### **Version Controlled Files**
- **Scripts**: All analysis and utility scripts
- **Configuration**: Project settings and parameters
- **Documentation**: Comprehensive guides and examples
- **Metadata**: Processed and cleaned data summaries

## 📚 **Documentation Hierarchy**

```
📄 README.md (Entry Point)
├── 📄 USAGE_GUIDE.md (Detailed Instructions)
├── 📄 PROJECT_OVERVIEW.md (Technical Details)
└── 📄 PROJECT_STRUCTURE.md (This Guide)
```

## 🤝 **Contributing Guidelines**

### **Adding New Scripts**
1. **Place in `analysis/scripts/`**
2. **Follow naming convention**: `vis_[description].R`
3. **Include comprehensive comments**
4. **Test with sample data**
5. **Update documentation**

### **Modifying Existing Scripts**
1. **Create feature branch**
2. **Make minimal changes**
3. **Test thoroughly**
4. **Update documentation**
5. **Submit pull request**

---

**This structure provides a clean, organized, and scalable foundation for HEST dataset analysis.**
