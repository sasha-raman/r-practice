#if(testcondition) {
#some_action
#}else{
#other action
#}

#for loops
for(i in seq_along(iris)){
  print(mean(iris[[i]]))
}

for (i in seq_along(iris)){
  if(class(iris[[i]]) == "numeric") {
    print(mean (iris[[i]]))
    }
}

for (i in seq_along(iris)){
  if(class(iris[[i]]) == "numeric") {
    print(mean (iris[[i]]))
  }else{
    print(paste("Variable", i, "isn't numeric"))
  }
}
  
for(i in 1:nrow(iris)){
  print(iris[i, "Sepal.Width"])
}

#while loops
i=0
while (i<=5) {
  print(paste("loop",i))
  i= i+1
}

#output prediction
vec <- seq(1:10)
for(num in seq_along(vec)){
  if(num %% 2 == 0){
    print(paste(num, "is even"))
  } else{
    print(paste(num, "is odd"))
  }
}
#I think it'll print half "is even" & half "is odd" in alternating order
#Mostly correct, forgot that it pastes the number

example <- data.frame(color = c("red", "blue", "green"), number =
                        c(1, 2, 3))
for(i in seq(nrow(example))){
  print(example[i,1])
}
#I think it will print the numbers in the vector along with the number ex. 1 red
#Incorrect, output will give different levels and the same sequence

var <- 5
while(var > 0){
  print(var)
  var = var - 1
}
#Will loop 5 times until var = 0
#Correct
