x <- c(1:12)
m <- matrix (x, nrow=3)
m2<- matrix(x, ncol=3)
m3<- matrix (x, ncol=4, byrow=T)


dim(m)
dim(m2)
dim(m3)
dim(x) <- c(4,3)

m[2,3]
m[2, 3:4]
m[1:2, 3:4]
m[1:2]
m[3, 1] <- -3

rownames(m) <-c("R1","R2","R3")
colnames(m) <-c("C1","C2","C3","C4")
m["R1",]

rowSums(m)
colSums(m)
rowMeans(m)
colMeans(m)

m1.5 <- m[1:3,1:3]
m2.5 <- m[1:3,1:3]
m1.5+m2.5
2*m
m1.5*m2.5
m1.5%*%m2.5 #matrix multiplication
#must have interior dimensions match up

t(m2)
t(m)
solve(m2.5)