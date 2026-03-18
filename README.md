# Getting and Cleaning Data Course Project

This repository contains the files for the Getting and Cleaning Data course project.

## Files included

- `run_analysis.R`: R script that reads the original data, merges the training and test sets, extracts mean and standard deviation measurements, applies descriptive activity names, labels the data set with descriptive variable names, and creates a second tidy data set with the average of each variable for each activity and each subject.
- `tidy_data.txt`: Final tidy data set created by `run_analysis.R`.
- `CodeBook.md`: Code book that describes the variables, the data, and the transformations performed.

## How the script works

The script performs the following steps:

1. Reads the training and test data sets.
2. Merges the training and the test sets into one data set.
3. Extracts only the measurements on the mean and standard deviation.
4. Uses descriptive activity names to name the activities.
5. Labels the data set with more descriptive variable names.
6. Creates a second, independent tidy data set with the average of each variable for each activity and each subject.

## Output

The final output file is `tidy_data.txt`.