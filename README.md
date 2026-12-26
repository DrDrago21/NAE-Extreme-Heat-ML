# Extreme Heat and Health in the United States

**NAE Grand Challenge · University of Houston · MATLAB App Designer**

Owen Cai · Israel Adeboye · Emily Perez · Bryan Sorto

How do summer death rates involving heat and cardiovascular disease vary across populations? Our team built an interactive MATLAB app to explore national mortality records and compare heat exposure indicators in Texas and Florida.

![Historical summer death rates for three populations, 1999 through 2022](rates.svg)

The age 65+ series peaks at **5.98 deaths per million** in 1999, compared with **1.08** for the general population. These are crude rates for overlapping populations. They do not isolate the effect of age, race or heat exposure.

## Explore the models

| Method | What the app does |
| --- | --- |
| [Neural network](neuralNetwork.m) | Loads a saved regression model and overlays its estimates in red on observed general population rates marked with black crosses. |
| [Gradient boosting](gradientBoostedWindow.m) | Uses three saved models to examine each population series. |
| [K-means](KmeansWindonw.m) | Groups annual observations into two clusters using city-block distance. Year and rates have different scales, which can influence the groups. |
| [Support vector machine](SVM.m) | Uses heat and demographic indicators to classify records as Texas or Florida. The labels represent states, not individual health outcomes. |

The neural network view compares historical values. It does not establish performance on unseen years. The separate [training function](trainRegressionModel.m) fits a regression tree. The original neural network training workflow is not included.

## Run the app

1. Choose **Code → Download ZIP** and extract the repository.
2. Open MATLAB with Statistics and Machine Learning Toolbox. Set **Current Folder** to the folder containing **launchHeat.m**.
3. Run the following command. The launcher extracts the saved models, figures and interface assets from **resources.zip** on first use.

~~~matlab
launchHeat
~~~

Select **Neural Network → Load → Compare fit** to see the historical comparison. Saved models may require a compatible MATLAB release. End-to-end execution has not been verified for this export.

![Original App Designer home screen](HomePage.png)

## Data and project files

- [Annual mortality data](heat-deaths_fig-2.csv) comes from EPA Climate Change Indicators, Figure 2, using CDC data updated in June 2024. The chart above leaves gaps for suppressed non-Hispanic Black rates in 2004 and 2014.
- **HHI Data 2024 United States.xlsx** supplies the state observations. The workbook and national mortality series serve different analyses.
- [HomePage.m](HomePage.m) connects the interactive screens. The three **explore** scripts preserve early data exploration.
- [AppDesigner.zip](AppDesigner.zip) preserves all eleven original designs. Extract it separately to avoid duplicate class names. The readable exports include a few revised interface labels.
