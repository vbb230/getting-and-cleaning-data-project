# Load package
library(dplyr)

# Step 1: Load the data
features <- read.table("UCI HAR Dataset/features.txt")
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

# Step 2: Merge training & test sets to create one data set
X <- rbind(x_train, x_test)
Y <- rbind(y_train, y_test)
Subject <- rbind(subject_train, subject_test)

merged_data <- cbind(Subject, Y, X)
colnames(merged_data) <- c("subject", "activity", as.character(features[,2]))

# Step 3: Extract mean and standard deviation measurements
mean_std_columns <- grep("mean\\(\\)|std\\(\\)", features[,2])
tidy_data <- merged_data[, c(1, 2, mean_std_columns + 2)]

# Step 4: Use descriptive activity names
tidy_data$activity <- activities[tidy_data$activity, 2]


## Step 5: Clean the variable names

# Step 5: Label dataset with descriptive variable names
names(tidy_data) <- gsub("^t", "Time", names(tidy_data))
names(tidy_data) <- gsub("^f", "Frequency", names(tidy_data))
names(tidy_data) <- gsub("Acc", "Accelerometer", names(tidy_data))
names(tidy_data) <- gsub("Gyro", "Gyroscope", names(tidy_data))
names(tidy_data) <- gsub("Mag", "Magnitude", names(tidy_data))
names(tidy_data) <- gsub("BodyBody", "Body", names(tidy_data))
names(tidy_data) <- gsub("-mean\\(\\)", "Mean", names(tidy_data), ignore.case = TRUE)
names(tidy_data) <- gsub("-std\\(\\)", "Std", names(tidy_data), ignore.case = TRUE)
names(tidy_data) <- gsub("-freq\\(\\)", "Frequency", names(tidy_data), ignore.case = TRUE)
names(tidy_data) <- gsub("\\(|\\)", "", names(tidy_data))
names(tidy_data) <- gsub("-", "", names(tidy_data))

# Step 6: Create final tidy dataset with averages
final_data <- tidy_data %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# Write file
write.table(final_data, "tidy_data.txt", row.name = FALSE)

head(final_data)

names(tidy_data)

write.table(names(final_data), "variable_names.txt", row.names = FALSE, col.names = FALSE)

names(final_data)

