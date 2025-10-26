# Code Book for Getting and Cleaning Data Course Project

## Overview
This code book describes the variables, data, and transformations used to produce the final tidy dataset (`tidy_data.txt`) from the Human Activity Recognition Using Smartphones dataset. The data were originally collected from accelerometers and gyroscopes on Samsung Galaxy S smartphones carried by study participants during daily activities.

The final tidy dataset contains the **average of each mean and standard deviation variable**, grouped by **subject** and **activity**.

---
  
  ## Source of Raw Data
  The raw data used in this project were obtained from the UCI Machine Learning Repository:
  
  Human Activity Recognition Using Smartphones Dataset  
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

---
  
  ## Data Description
  - **Subjects:** 30 volunteers aged 19–48
- **Activities:** 6 types of activities performed while wearing the smartphone:
  - WALKING
- WALKING_UPSTAIRS
- WALKING_DOWNSTAIRS
- SITTING
- STANDING
- LAYING
- **Recordings:** Triaxial linear acceleration and angular velocity signals captured at 50Hz

---
  
  ## Transformations Performed
  The following steps were applied using `run_analysis.R`:
  
  1. Merged the training and test datasets to create a single dataset.
2. Extracted only the measurements on the mean (`mean()`) and standard deviation (`std()`).
3. Used descriptive activity names to name the activities in the dataset.
4. Appropriately labeled the dataset with descriptive variable names.
5. Created a second tidy dataset with the average of each variable for each activity and each subject.

---
  
  ## Final Variables in `tidy_data.txt`
  The dataset contains **68 variables** and **180 rows** (30 subjects × 6 activities).

### Full Variable List


---
  
  ## Units
  - Acceleration signals: **standard gravity units (g)**
  - Gyroscope signals: **radians/second**
  - All measurements were **normalized** and **bounded within [-1,1]**
  
  ---
  
  ## Output
  The final tidy dataset is saved in the file:
  
  
  Each row represents the average value of each variable for one **subject–activity** combination.

---
  
