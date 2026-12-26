#Creating plots without packages is called base plotting

plot(mtcars$mpg)
plot(mtcars$wt, mtcars$mpg)

#x then y like coordinates

plot(as.factor(mtcars$cyl))

#makes a histogram

data("mtcars")
plot(mtcars$gear) #this makes a dot plot
plot(as.factor(mtcars$gear)) #histogram

#You can do linear regression w/ residuals

mtcars_lm <- lm(mpg~wt, data = mtcars)
plot(mtcars_lm)

par(mfrow = c(2,2))
plot(mtcars_lm)

#plots all 4 graphs at once 

par(mfrow = c(1,1))
#OR
dev.off()

#Go back to 1 at a time

plot(mtcars$wt, mtcars$mpg,
     main = "MPG vs. Weight",
     sub = "mtcars dataset",
     xlab = "Weight",
     ylab = "MPG")

#main title, subtitle, x label, y label

data("iris")

plot(iris$Petal.Length, iris$Petal.Width,
     main ="Petal Width vs. Length",
     sub ="iris dataset",
     xlab = "Petal Width",
     ylab = "Petal Length")

plot(mtcars$wt, mtcars$mpg,
  main = "mpg vs. wt, mtcars data",
  xlab = "weight",
  ylab = "mpg",
  col = "red")

#col for color, hexcode also works

