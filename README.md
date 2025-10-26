# Getting and Cleaning Data Course Project

This repository contains the submission for the **Getting and Cleaning Data** course project. The purpose of the project is to demonstrate the ability to collect, clean, and prepare a tidy dataset that can be used for later analysis.

---

## Dataset Source

The data used in this project come from the **Human Activity Recognition Using Smartphones Dataset**:

http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

The dataset contains recordings of 30 study participants who performed daily living activities while wearing a Samsung Galaxy S smartphone. Accelerometer and gyroscope signals were captured to recognize activities using machine learning techniques.

---

## Files in This Repository

| File | Description |
|------|-------------|
| `run_analysis.R` | R script that performs all data cleaning and processing |
| `tidy_data.txt` | Final tidy dataset created by the script |
| `CodeBook.md` | Description of the variables, data, and transformations |
| `README.md` | Explanation of the project and how to run the script |

---

## How the Script Works (`run_analysis.R`)

The script performs the following steps:

1. Downloads and reads the dataset.
2. Merges the training and test data to create one dataset.
3. Extracts only the measurements on the mean and standard deviation.
4. Replaces activity codes with descriptive activity names.
5. Labels all variables with descriptive names.
6. Creates a second tidy dataset with the **average of each variable** for each **activity and subject**.
7. Writes the final tidy dataset to `tidy_data.txt`.

---

## How to Run the Script

1. Download the dataset and unzip it into your working directory.
2. Place `run_analysis.R` in the same directory.
3. Open R or RStudio and set the working directory to this folder.
4. Run the script:

```r
source("run_analysis.R")
