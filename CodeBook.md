# CodeBook

## Data source

The data come from the Human Activity Recognition Using Smartphones Dataset.

## Original files used

- `features.txt`
- `activity_labels.txt`
- `train/X_train.txt`
- `train/y_train.txt`
- `train/subject_train.txt`
- `test/X_test.txt`
- `test/y_test.txt`
- `test/subject_test.txt`

## Data transformation steps

1. Read all required files.
2. Added variable names from `features.txt` to the measurement data.
3. Merged the training and test data sets.
4. Extracted only variables containing `mean()` or `std()`, along with `subject` and `activity`.
5. Replaced activity IDs with descriptive activity names.
6. Renamed variables to make them more descriptive:
   - `t` -> `Time`
   - `f` -> `Frequency`
   - `Acc` -> `Accelerometer`
   - `Gyro` -> `Gyroscope`
   - `Mag` -> `Magnitude`
   - removed punctuation and clarified mean/std names
7. Created a second tidy data set with the average of each variable for each activity and each subject.

## Final tidy data set

The final data set is saved in `tidy_data.txt`.

## Variables

- `subject`: Identifier of the subject.
- `activity`: Type of activity performed.
- All other variables are averaged measurements grouped by subject and activity.

## Dimensions

The final tidy data set contains:
- 180 rows
- 68 columns