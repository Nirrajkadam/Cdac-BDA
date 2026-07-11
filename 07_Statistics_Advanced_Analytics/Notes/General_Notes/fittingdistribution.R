cyber.data<-read.csv(file.choose())
cyber.data
View(cyber.data)

#plotting the two variables
library(forecast)
# ts.plot() will create a time series plot 
ts.plot(cyber.data[,2],main="Event count", col="red",xlab="week", ylab="number of attacs",lwd=2) 
text(280,120,"Maximum",col="blue")# will add text to our graph


ts.plot(cyber.data[,3],main="Average length", col="blue",xlab="week", ylab="Average time of attacs",lwd=2)
text(110,1700,"Maximum",col="red")

# descriptive statistics of our dataset
summary(cyber.data[,c(2,3)])

#Boxplots 
boxplot(cyber.data[,2],col="green",main="BoxPlot attacs",xlab="Count")

boxplot(cyber.data[,3],col="orange",main="BoxPlot av.length",xlab="time")
#conclusions: there are outliers in data

#histograms
hist(cyber.data[,2],col="green",main="Histogram attacs",xlab="number of attacs",ylab="Freq")
hist(cyber.data[,3],col="orange",main="Histogram av.length",xlab="time")


library(fitdistrplus)
library(stats4)
library(MASS)
# for other necessary test or graphical tools
library(survival)
library(actuar)
library(distrMod)


plotdist(cyber.data$event.count, histo = TRUE, demp = TRUE)
plotdist(cyber.data$avg.report.length, histo = TRUE, demp = TRUE)
dim(cyber.data)

#Cullen and Frey graphs
descdist(cyber.data[,3])

#bootstraped sample of size 1000
descdist(cyber.data[,3], boot = 1000)

#bootstraped sample of size 10000
descdist(cyber.data[,3], boot = 10000)

#do it for discrete distribution
descdist(cyber.data[,3], boot = 1000,discrete=TRUE)

#fit the distribution of cyber attacks by negative binomial
nbinom.f<- fitdist(cyber.data$event.count, "nbinom") 
summary(nbinom.f)


pois.f<- fitdist(cyber.data$event.count, "pois")
summary(pois.f)


norm.f <- fitdist(cyber.data$event.count, "norm") 
summary(norm.f)


exp.f <- fitdist(cyber.data$event.count, "exp") # Exponential
summary(exp.f)

#compare these distributions on the real set of observations
plot.legend <- c("Binomial neg", "Poisson","Normal","Exponential")
denscomp(list(nbinom.f,pois.f,norm.f,exp.f), legendtext = plot.legend)

qqcomp(list(nbinom.f,pois.f,norm.f,exp.f), legendtext = plot.legend)

cdfcomp(list(nbinom.f,pois.f,norm.f,exp.f), legendtext = plot.legend)

#check how good do these distributions fit
#done for exponential distributions by simulating random values from the exponential distribution
set.seed(512)
Ex=rexp(length(cyber.data$event.count),0.03934638)# estimated rate= 0.03934638
plot(cyber.data$event.count,Ex)# scatterplot observed vs fitted
cor(cyber.data$event.count,Ex)


#done for normal distributions by simulating random values from a normal distribution
No.r=rnorm(length(cyber.data$event.count),25.41530,19.82332) # estimated parameters
plot(cyber.data$event.count,No.r)#  scatterplot observed vs fitted
cor(cyber.data$event.count,No.r)


#done with negative binomial by simulating  random values from a negative binomial distribution
neg.bin=rnbinom(length(cyber.data$event.count),size=1.658441, mu=25.415193)# estimated parameters
plot(cyber.data$event.count,neg.bin)#  scatterplot observed vs fitted
cor(cyber.data$event.count,neg.bin)

#done with poison by simulating random values from a poisson distribution
Po=rpois(length(cyber.data$event.count),25.4153)# estimated parameters
plot(cyber.data$event.count,Po)#  scatterplot observed vs fitted
cor(cyber.data$event.count,Po)


