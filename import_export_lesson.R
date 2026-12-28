#to import use the read.table() function, insert link as chara string

students_text <- read.table("https://raw.githubusercontent.com/TrainingByPackt/R-Programming-Fundamentals/master/lesson1/students.txt")

?read.table

#need to set header to true if there are variable names for row 1

students_text <- read.table("https://raw.githubusercontent.com/TrainingByPackt/R-Programming-Fundamentals/master/lesson1/students.txt",
                            header = TRUE)

#you can perform operations on the data in the table

students_text$Height_cm <- (students_text$Height_inches*2.54)
students_text$Weight_kg <- (students_text$Weight_lbs/0.453592)

#to export use write.table

write.table(students_text, "students_text_out.txt")

#mostly the same principle applies for csv and xlsx

students_csv.1 <- read.table("https://raw.githubusercontent.com/TrainingByPackt/R-Programming-Fundamentals/master/lesson1/students.csv",
                             header = TRUE,
                             sep = ",")
students_csv.2 <- read.csv("https://raw.githubusercontent.com/TrainingByPackt/R-Programming-Fundamentals/master/lesson1/students.csv")

students_csv.3 <- read_csv("https://raw.githubusercontent.com/TrainingByPackt/R-Programming-Fundamentals/master/lesson1/students.csv")
#3 requires readr

str(students_csv.2)
str(students_csv.3)

#for read.csv header = TRUE by default
#for read_csv if you want strings as factors you must set it to TRUE

#need to install openxlsx package
#need to import xlsx file into folder

students_xlsx <- read.xlsx ("students.xlsx")
students_xlsx$id <- seq(1:nrow(students_xlsx))
write.xlsx(students_xlsx, "students_xlsx_out.xlsx")

#exercise

cars <- mtcars
cars$hpcyl <- cars$mpg/cars$cyl
write.csv(cars, "mtcars_out.csv")
mt_cars_in <- read.csv("mtcars_out.csv")