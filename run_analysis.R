# Getting and Cleaning Data Course Project

# Read metadata
features <- read.table("features.txt", stringsAsFactors = FALSE)
activity_labels <- read.table("activity_labels.txt", stringsAsFactors = FALSE)

# Read training data
x_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

# Read test data
x_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")
# Add column names
colnames(x_train) <- features[, 2]
colnames(x_test) <- features[, 2]

colnames(y_train) <- "activity"
colnames(y_test) <- "activity"

colnames(subject_train) <- "subject"
colnames(subject_test) <- "subject"

# Merge training and test data
train_data <- cbind(subject_train, y_train, x_train)
test_data <- cbind(subject_test, y_test, x_test)

# Combine all data
all_data <- rbind(train_data, test_data)
# Extract only mean() and std() measurements
mean_std_features <- grepl("mean\\(\\)|std\\(\\)", features[, 2])
selected_names <- c("subject", "activity", features[, 2][mean_std_features])
data_mean_std <- all_data[, selected_names]

# Use descriptive activity names
activity_labels$V2 <- as.character(activity_labels$V2)
data_mean_std$activity <- activity_labels$V2[match(data_mean_std$activity, activity_labels$V1)]
# Label the data set with more descriptive variable names
names(data_mean_std) <- gsub("^t", "Time", names(data_mean_std))
names(data_mean_std) <- gsub("^f", "Frequency", names(data_mean_std))
names(data_mean_std) <- gsub("Acc", "Accelerometer", names(data_mean_std))
names(data_mean_std) <- gsub("Gyro", "Gyroscope", names(data_mean_std))
names(data_mean_std) <- gsub("Mag", "Magnitude", names(data_mean_std))
names(data_mean_std) <- gsub("BodyBody", "Body", names(data_mean_std))
names(data_mean_std) <- gsub("-mean\\(\\)", "Mean", names(data_mean_std))
names(data_mean_std) <- gsub("-std\\(\\)", "STD", names(data_mean_std))
names(data_mean_std) <- gsub("-", "", names(data_mean_std))
names(data_mean_std) <- gsub("\\(\\)", "", names(data_mean_std))
# Create second tidy data set with average of each variable for each activity and subject
tidy_data <- aggregate(. ~ subject + activity, data = data_mean_std, FUN = mean)

# Order the final tidy data
tidy_data <- tidy_data[order(tidy_data$subject, tidy_data$activity), ]

# Write output file
write.table(tidy_data, file = "tidy_data.txt", row.names = FALSE)

# Message
message("Done! tidy_data.txt has been created.")