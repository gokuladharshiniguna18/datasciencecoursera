# CodeBook

## Source Data
The source data comes from the **Human Activity Recognition Using Smartphones Dataset** collected from experiments with 30 volunteers (ages 19-48) performing six activities (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`) while wearing a waist-mounted Samsung Galaxy S II smartphone with embedded accelerometer and gyroscope.

## Transformations Performed in `run_analysis.R`
- **Merge:** Combined training (7,352 rows) and test (2,947 rows) records with subject IDs and activity codes into a single table of 10,299 observations.
- **Subset:** Selected columns matching `-(mean|std)()` along with `subject` and activity identifiers.
- **Activity Labels:** Mapped numeric activity codes (1-6) to descriptive activity names from `activity_labels.txt`.
- **Variable Names:** Replaced shorthand prefixes and suffixes with readable camelCase labels (`Time`, `Frequency`, `Accelerometer`, `Gyroscope`, `Magnitude`, `Mean`, `StdDev`) and removed dashes.
- **Summary Tidy Dataset:** Averaged each selected measurement per `subject` (1-30) and `activity` (6 activities), producing 180 rows and 68 columns saved to `tidy_data.txt` (`row.name = FALSE`).

## Key Variables
- `subject`: Integer ID (`1` to `30`) identifying the volunteer subject.
- `activity`: Factor/character label for the activity (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).
- Measurement variables (`Time...Mean...`, `Time...StdDev...`, `Frequency...Mean...`, `Frequency...StdDev...`): Mean value for each subject-activity pair of the extracted time-domain (`Time`) and frequency-domain (`Frequency`) accelerometer and gyroscope mean and standard deviation features.
