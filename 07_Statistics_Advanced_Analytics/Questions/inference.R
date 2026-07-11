#inference
#pvalue
#if p value is less than alpha=0.05 reject null hypothesis
#is p value is greater than alpha=0.05 accept null hypothesis

#------------------------------------------------

#QQplot (To check normality of a certain variable)
t<-rnorm(100,0,1) ### not know
t
#graphically way of verifying normality
## Quantile Quantile plot
qqnorm(t)
qqline(t)
#test for checking the normality of the population
#H0: there is significant evidence of this sample from a normal distribution
shapiro.test(t)
?shapiro.test


View(mtcars)
#qqplot
qqnorm(mtcars$mpg)
qqline(mtcars$mpg)
hist(mtcars$mpg)
shapiro.test(mtcars$mpg)

#t-test for a single mean
library(sas7bdat) 
d<-read.sas7bdat(file.choose())
View(d)
mean(d$BaselineBP)
#One sample t test
#Ho : There is no significant difference between the population mean and sample mean
#vs H1: There is a significant difference
?shapiro.test
shapiro.test(x=d$BaselineBP)
qqnorm(d$BaselineBP)
qqline(d$BaselineBP)
#Null hypothesis :Data is drawn from a normal population
?t.test
t.test(d$BaselineBP,mu=96)
# confidence interval concepts ...for any other sample

# Two sample test
f<-read.sas7bdat(file.choose())
View(f)
qqnorm(f$IQ_Level)
qqline(f$IQ_Level)
shapiro.test(f$IQ_Level) # normal distributed accept null hypothesis..
library(lawstat)
?levene.test
levene.test(f$IQ_Level,group=as.factor(f$Gender)) # to check equality of two variances
sample1<-f[f$Gender=="F",2]
sample1
mean(sample1)
sample2<-f[f$Gender=="M",2]
sample2
mean(sample2)
t.test(sample1,sample2,var.equal = TRUE)
#accept H1 by assuming that mean of females is neq to mean of males  

# Paired t test
library(sas7bdat)
g<-read.sas7bdat(file.choose())
View(g)
# Paired t test
#Ho: no significant difference mud=0, mu1=mu2
# assumption that diffence is normally distributed
t<-g$Before_The__Test-g$After_The_Test #vectors of differences
mean(t)
shapiro.test(t)
t.test(g$Before_The__Test,g$After_The_Test,paired = T)
#accept null hypothesis: There is no significant difference before and after the test
?t.test

#Chisquare test
library(sas7bdat)
h<-read.sas7bdat(file.choose())
View(h)
#chi square data
table(h$Gender,h$Voting_preferences)
#H0: Gender and voting preferences are independent
#H1 : Gender and voting preferences are not independent.
chisq.test(h$Gender,h$Voting_preferences)
#look at the p value to reject null hypothesis
#association is there (samples are dependent)

#testing correlation in population
library(sas7bdat)
p<-read.sas7bdat(file.choose())
View(p)
#Calculate the correlation coeffecient
plot(p$Age,p$Experience)
r<-cor(p$Age,p$Experience)
r
#test the significance of correlation coeffecient
cor.test(p$Age,p$Experience)



## ANNOVA
library(sas7bdat)
v<-read.sas7bdat(file.choose())
View(v)
#student scores are normally distributed
shapiro.test(v$Students_Score)
library(DescTools)
AndersonDarlingTest(v$Students_Score)
set<-aov(formula=v$Students_Score~v$Age_Group)
summary(set)
# Null hyothesis : All the age group have equal student score on an average


#two way annova
x<-read.sas7bdat(file.choose())
View(x)
shapiro.test(x$Students_Score)
#Ho1:- All the age group have equal student score on an average
#H02:- Male and female have equal student score on an average
#Ho3:- effect is not present (age and gender are independent)
x$Age_Group<-factor(x=x$Age_Group,levels=sort(unique(x$Age_Group)))
levels(x$Gender)<-c(1,2)
View(x)
x$Gender<-factor(x=x$Gender,levels=sort(unique(x$Gender)))
set1<-aov(formula=x$Students_Score~x$Age_Group+x$Gender+x$Age_Group*x$Gender)
summary(set1)

n<-read.sas7bdat(file.choose())
View(n)
shapiro.test(n$Weight_Gain)
n$Diet_Amount<-factor(x=n$Diet_Amount,levels=sort(unique(n$Diet_Amount)))
n$Diet_Type<-factor(x=n$Diet_Type,levels=sort(unique(n$Diet_Type)))
set2<-aov(formula=n$Weight_Gain~n$Diet_Amount+n$Diet_Type+n$Diet_Amount*n$Diet_Type)
summary(set2)


model1<-lm(mpg~.,data=mtcars)
model1
summary(model1)
