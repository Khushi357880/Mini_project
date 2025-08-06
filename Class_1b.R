getwd() #current working directory
# Create a new project folder name Module_I
dir.create("Module_I")
setwd()

#Create subfolders in Module_I
dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")

#Open .csv file
data = read.csv(file.choose())
view(data)
str(data)

mean_age = data$age
mean(mean_age)

#Basic visualization
plot(mean_age)
hist(mean_age)
barplot(mean_age)

#Basic statistics
summary(mean_age)

#Check for datatype
patient_id = c("P007", "P008")
class(patient_id)

age = c(41,37)
class(age)

#Converting gender into factor
data$gender_fac = as.factor(data$gender)
str(data)

#Converting factor into numeric using ifelse (Female = 1, Male = 0)
data$gender_num = ifelse(data$gender_fac == "Female", 1,0)
class(data$gender_num)

#Converting diagnosis into factor
data$diagnosis_fac = as.factor(data$diagnosis)
str(data)

#Reorder factor level manually
data$diagnosis_fac = factor(data$diagnosis_fac,
                            levels = c("Cancer", "Normal"))
levels(data$diagnosis_fac)

#Convert factor to numeric
#Cancer = 1, Normal = 0
data$diagnosis_fac = factor(data$diagnosis_fac,
                            levels = c("Cancer", "Normal"),
                            labels = c(1,0))

#Making a new variable for smoking status
data$smoker_fac = as.factor(data$smoker)
str(data)

#Converting factor into numeric using ifelse (Yes = 1, No = 0)
data$smoker_num = ifelse(data$smoker_fac == "Yes", 1,0)
class(data$smoker_num)

#Save file as csv in clean_data section
write.csv(data, file = "clean_data/patient_info_clean.csv")
