#!/bin/bash

# HEST Dataset Analysis Toolkit - Quick Start Script
# This script sets up the environment and runs basic analysis

echo "🚀 HEST Dataset Analysis Toolkit - Quick Start"
echo "=============================================="

# Check if we're in the right directory
if [ ! -f "README.md" ] || [ ! -d "analysis" ]; then
    echo "❌ Error: Please run this script from the HEST project root directory"
    exit 1
fi

# Create necessary directories if they don't exist
echo "📁 Setting up project structure..."
mkdir -p analysis/outputs
mkdir -p analysis/figures
mkdir -p data/raw
mkdir -p data/processed

# Check if R is installed
if ! command -v R &> /dev/null; then
    echo "❌ Error: R is not installed. Please install R first."
    echo "   Download from: https://cran.r-project.org/"
    exit 1
fi

# Check if Python is installed (optional)
if command -v python3 &> /dev/null; then
    echo "✅ Python 3 found"
    PYTHON_CMD="python3"
elif command -v python &> /dev/null; then
    echo "✅ Python found"
    PYTHON_CMD="python"
else
    echo "⚠️  Python not found (optional for basic analysis)"
    PYTHON_CMD=""
fi

# Install R packages
echo "📦 Installing R packages..."
Rscript install_r_packages.R

# Install Python packages if available
if [ ! -z "$PYTHON_CMD" ]; then
    echo "📦 Installing Python packages..."
    $PYTHON_CMD -m pip install -r requirements.txt
fi

# Check if data files exist
echo "📊 Checking data availability..."
if [ -f "data/processed/HEST_metadata_summary_tidy.csv" ]; then
    echo "✅ Processed metadata found"
    DATA_READY=true
else
    echo "⚠️  Processed metadata not found"
    echo "   You may need to download HEST data first"
    DATA_READY=false
fi

# Run basic analysis if data is available
if [ "$DATA_READY" = true ]; then
    echo "🔍 Running basic analysis..."
    
    # Run comprehensive visualization
    if Rscript analysis/scripts/vis_all.R; then
        echo "✅ vis_all.R completed successfully"
    else
        echo "❌ vis_all.R failed"
    fi
    
    # Run human cancer analysis
    if Rscript analysis/scripts/human_cancer.R; then
        echo "✅ human_cancer.R completed successfully"
    else
        echo "❌ human_cancer.R failed"
    fi
    
    echo "📈 Analysis complete! Check analysis/figures/ for generated plots"
else
    echo "📥 To get started with data analysis:"
    echo "   1. Download HEST data: python download_hest_to_hist2st.py"
    echo "   2. Run this script again"
fi

echo ""
echo "🎉 Setup complete! Your HEST analysis environment is ready."
echo ""
echo "📚 Next steps:"
echo "   • Read README.md for detailed instructions"
echo "   • Check USAGE_GUIDE.md for usage examples"
echo "   • Explore analysis/scripts/ for available analyses"
echo "   • Run individual scripts: Rscript analysis/scripts/vis_all.R"
echo ""
echo "🔗 Useful links:"
echo "   • Original HEST: https://github.com/mahmoodlab/HEST"
echo "   • Dataset: https://huggingface.co/datasets/MahmoodLab/hest"
echo "   • Paper: https://arxiv.org/abs/2406.16192"
