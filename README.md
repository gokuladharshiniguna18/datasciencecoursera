# Getting and Cleaning Data - Course Project

This repository contains the R script and documentation for cleaning and summarizing the **UCI Human Activity Recognition Using Smartphones** dataset.

## Files in this Repository
- `run_analysis.R`: R script that reads the raw UCI HAR dataset, merges training and test data, extracts mean and standard deviation measurements, applies descriptive activity and variable names, and outputs `tidy_data.txt`.
- `CodeBook.md`: Describes the source dataset, variables, and data transformation steps.
- `README.md`: Explains how the analysis script works and how to reproduce the tidy dataset.

## How `run_analysis.R` Works
1. **Merges datasets:** Reads `features.txt`, `activity_labels.txt`, and the training (`X_train.txt`, `y_train.txt`, `subject_train.txt`) and test (`X_test.txt`, `y_test.txt`, `subject_test.txt`) datasets, combining subjects, activity codes, and measurements into one dataset (`bind_cols` and `bind_rows`).
2. **Extracts mean and standard deviation measurements:** Uses `grep("-(mean|std)\(\)", ...)` to retain only `subject`, `activity` (`code`), and exact mean (`-mean()`) and standard deviation (`-std()`) columns.
3. **Uses descriptive activity names:** Joins activity codes with descriptive activity labels from `activity_labels.txt` (such as `WALKING`, `SITTING`, `STANDING`, `LAYING`).
4. **Labels variables descriptively:** Expands abbreviated prefixes and terms (`^t` to `Time`, `^f` to `Frequency`, `Acc` to `Accelerometer`, `Gyro` to `Gyroscope`, `Mag` to `Magnitude`, `BodyBody` to `Body`, `-mean()` to `Mean`, `-std()` to `StdDev`) and removes hyphens.
5. **Creates the tidy dataset:** Groups the data by `subject` and `activity`, computes the mean of every measurement column (`summarise(across(everything(), mean), .groups = "drop")`), and writes `tidy_data.txt` using `write.table(..., row.name = FALSE)`.

## Prerequisites
- R with the `dplyr` package installed (`install.packages("dplyr")`).
- The `UCI HAR Dataset` folder placed in your working directory.
