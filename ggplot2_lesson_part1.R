data("mtcars")
ggplot(mtcars, aes(mpg, hp)) + geom_point()

# think of ggplot as using layers
# geom* helps add features
# ggplot(data= DATA) + GEOMFUNCTION(mapping=aes(MAPPING))
# geom_point for scatterplot
# geom_boxplot for a boxplot
# geom_histogram for a histogram
# aes is short for aesthetics
# aes used in the gglot() is used for global aes

mtcars_ggplot <- ggplot(mtcars, aes(wt,mpg))
mtcars_ggplot + geom_point()
mtcars_ggplot + geom_point(aes(col=factor(cyl))) 

# Can also use one variable to call multiple plots
# + for geom_point must be in the same line

mtcars_ggplot + 
  geom_point() # You can place it after the plus

# histograms
ggplot(mtcars, aes(mpg)) + geom_histogram()

# default number of bins is always thirty

ggplot(mtcars, aes(mpg)) + geom_histogram(binwidth=3)

data("msleep")
ggplot(msleep, aes(sleep_total)) + geom_histogram()
ggplot(msleep, aes(sleep_total)) + geom_histogram(binwidth=10)
ggplot(msleep, aes(sleep_total)) + geom_histogram(binwidth=1)

# bar charts
ggplot(mtcars, aes(cyl)) + geom_bar()

ggplot(mtcars, aes(cyl)) + geom_histogram(stat = "count")

#both methods produce the exact same bar chart

ggplot(msleep, aes(vore)) + geom_bar()
ggplot(msleep, aes(vore)) + geom_histogram(stat = "count")

#scatterplots

ggplot(mtcars, aes(wt, mpg)) + geom_point()
ggplot(mtcars, aes(wt, mpg)) + geom_jitter(width=0.1)

#geom_jitter scatters the points a bit so it's easier to read

ggplot(msleep, aes(bodywt, sleep_total)) + geom_point()
ggplot(msleep, aes(bodywt, sleep_total)) + geom_jitter(width = 50)

#boxplots

ggplot(mtcars, aes(as.factor(cyl), mpg)) + geom_boxplot()

#use as.factor to get around any variables that aren't labeled as factors

ggplot(msleep, aes(vore, sleep_total)) + geom_boxplot()

#activity
ggplot(iris, aes(Petal.Width)) + geom_histogram(binwidth=0.5)
ggplot(iris, aes(Petal.Width, Petal.Length)) + geom_point()
ggplot(iris, aes(as.factor(Species), Petal.Width)) + geom_boxplot()
ggplot(mtcars, aes(gear)) + geom_bar()
