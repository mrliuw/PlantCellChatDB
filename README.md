shiny codes for PlantCellChatDB
# PlantCellChatDB
This repository contains the Shiny app code for **PlantCellChatDB**, a tool to visualize and analyze cell-to-cell communication data in plants. The app utilizes the **PlantCellChat** R package to visualize ligand-receptor interactions, signaling pathways, and cell communication networks.

## Features

- Visualize ligand-receptor (LR) pairs in plant cells.
- Explore cell communication based on various signaling pathways (e.g., **JA**, **SA**, **ABA**, **ETH**).
- Analyze and plot gene contributions to signaling pathways.
- Compare signaling contributions across different plant tissue types.
- Built with the **Shiny** framework for interactive web-based analysis.

## Requirements

- **R** (v4.0.3 or higher) installed on your machine.
- Required **R packages**: `shiny`, `ggplot2`, `dplyr`, `PlantCellChat`, `plotly`, `Cairo`, and others.
- **PlantCellChatDB** data (please place your preprocessed dataset in the appropriate directory).
- **X11** or virtual graphics for generating plots if running on a server (can use `xvfb` if headless).

## Installation

### Step 1: Install R and required libraries

If you don't already have R installed, follow the instructions [here](https://cran.r-project.org/) to install R on your machine. Then, install the required R packages:

```r
install.packages(c("shiny", "ggplot2", "dplyr", "plotly", "Cairo"))
devtools::install_github("plantcellchat/PlantCellChat")
```
###  Step 2: Clone the repository

Clone the repository to your local machine using git:
```bash
git clone https://github.com/mrliuw/PlantCellChatDB.git
cd PlantCellChatDB
```bash
###   Step 3: Run the Shiny App

After cloning the repository, navigate to the project directory and run the app:
```r
Rscript -e "shiny::runApp()"
```
Alternatively, open the app.R file in RStudio and click the "Run App" button to launch the app.

###   Step 4: (Optional) Host the app on a server

If you want to host the app on a server using Shiny Server or Docker, follow the relevant instructions in the respective documentation for those tools.

###   Usage

Once the app is running, you will be able to:

Select the ligand type: Choose between "signal" or "lrpairs" for different types of analysis.

Input data: Select signaling pathways (e.g., "JA", "SA", "ABA", etc.) and relevant cell types.

Plot: View interactive plots of cell communication networks, ligand-receptor interactions, and contribution to signaling pathways.

Export: Optionally export figures and data for further analysis.

###   Key Input Parameters

Ligand type: Choose between "lrpairs" or "signal" to specify the type of data you want to analyze.

Signaling pathway: Choose from common signaling pathways such as JA, SA, ETH, ABA.

Top genes: Choose the number of top genes to visualize in the plots (e.g., 10, 20, 30).

Source/Target cells: Specify the source and target cell types for ligand-receptor interactions.

###   Troubleshooting

Unable to generate plots: Ensure you have the necessary libraries installed. If running on a server, ensure X11 or virtual graphics are set up properly.

Missing data: The app requires pre-processed data from PlantCellChatDB. Make sure you have the correct dataset loaded.

Plotting errors: Check that your R version is compatible with the installed packages and that all dependencies are correctly installed.
###   License

This project is licensed under the MIT License.
