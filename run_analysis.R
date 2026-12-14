library(dplyr)

# 1. Merge the training and the test sets to create one data set
features <- read.table("UCI HAR Dataset/features.txt", col.names = c("index", "featureName"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features$featureName, check.names = FALSE)

subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features$featureName, check.names = FALSE)

merged_data <- bind_rows(
  bind_cols(subject_train, y_train, x_train),
  bind_cols(subject_test, y_test, x_test)
)

# 2. Extract only the measurements on the mean and standard deviation for each measurement
selected_cols <- grep("-(mean|std)\\(\\)", features$featureName, value = TRUE)
extracted_data <- merged_data %>%
  select(subject, code, all_of(selected_cols))

# 3. Use descriptive activity names to name the activities in the data set
extracted_data <- extracted_data %>%
  left_join(activities, by = "code") %>%
  select(subject, activity, all_of(selected_cols))

# 4. Appropriately label the data set with descriptive variable names
clean_names <- names(extracted_data)
clean_names <- gsub("^t", "Time", clean_names)
clean_names <- gsub("^f", "Frequency", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)
clean_names <- gsub("-mean\\(\\)", "Mean", clean_names)
clean_names <- gsub("-std\\(\\)", "StdDev", clean_names)
clean_names <- gsub("-", "", clean_names)
names(extracted_data) <- clean_names

# 5. Create a second, independent tidy data set with the average of each variable
# for each activity and each subject
tidy_data <- extracted_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(tidy_data, "tidy_data.txt", row.name = FALSE)