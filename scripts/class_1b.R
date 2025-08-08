dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")
library(readr)
library(dplyr)
data_path <- "AI_OMICS 2025/patient_info.csv"
patient_info <- read.csv(data_path)
`getwd()`
patient_info <- read.csv("patient_info.csv")
str(patient_info)
library(dplyr)
patient_info<- patient_info %>%
  mutate(
    gender= as.factor(gender) ,
    age = as.integer(age)
  )

library(dplyr)

patient_info <- patient_info %>%
  mutate (
    smoking_status_binary = ifelse(smoker=="Yes",1 , 0)
  )

patient_info <- patient_info %>%
  mutate(
    gender = as.factor(gender),
    age = as.integer(age)
  )
View(patient_info)
str(patient_info)
class(patient_info$gender)
table(patient_info$smoking_status_binary)
View(patient_info)
write.csv(patient_info, "clean_data/patient_info_clean.csv", row.names = FALSE)
