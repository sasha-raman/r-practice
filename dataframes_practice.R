#create vectors
a<- c(1,2,3,4,5)
b<- c("R", "Is", "Fun!", "Let's", "Learn!")
c<- c(TRUE, FALSE, TRUE, TRUE, FALSE)

#create data frame
my_frame <- data.frame(a, b, c)

print(my_frame)

#creates a spreadsheet like drop down 
#where the vector names are column names
#No row names listed 

my_frame2 <- data.frame(numeric = a,
                        character = b,
                        logic = c)
my_frame2

#names the columns as you make it, don't forget commas

colnames(my_frame)
#checks names
colnames(my_frame)<- c("c1","c2","c3")
#renames after the fact
colnames(my_frame)

my_frame3 <- data.frame(numeric = a,
                        character = b,
                        logic =c,
                        row.names = c("r1","r2","r3","r4","r5"))

my_frame3

#renames rows while making the frame

rownames(my_frame)
rownames(my_frame) <- c(1:5)
rownames(my_frame)

#checks and renames rows after the fact

cars <- mtcars #Load mtcars data
print(cars)

str(cars)

#structure function, show number of obsv, vars and summary

summary(cars)

#provide basic summary statistics for numerical columns Boxplot + Mean

head(cars) #first 5 rows
tail(cars) #last 5 rows

dim(cars) #dimensions, gives rows first
nrow(cars) #number of rows
ncol(cars) #number of columns

head(mtcars[6]) 
#Single Bracket = Slice of Column, first 5 rows of the 6th column
typeof(mtcars[6]) #returns list not type
#use double brackets instead
typeof(mtcars[[6]])
#column name also works
head(mtcars["wt"])
#$ notation also works
head(mtcars$wt) #only displays vector of wt and not row names

#also can use matrix indexing
cars[2,6] #row 2 column 6
cars[2, ] #row 2
cars[ ,6] #column 6
cars["Mazda RX4",] #get with row name
cars[ ,"mpg"] #get with column name

#logical indexing works with data frames
cars[(cars$mpg >25), ]#cars where mpg is greater than 25
subset(cars, (mpg>20) & (hp>70))#subset of cars with <20mpg and <70hp

#you can get rid of columns by assigning a null
cars$vs <- NULL #drop the vs column
cars$carb <- NULL #drop the carb column
head(cars)
#use negative indexing to drop rows
cars <- cars[-c(1,3),] #drop rows 1 and 3
head(cars) #Mazda RX4 and Datsun are missing

#If you try to make a character column it will become a factor
typeof(my_frame2$character)
#note, doesn't do this, maybe they updated