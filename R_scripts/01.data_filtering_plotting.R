# set working directory 
setwd("/flash/RavasiU/elliott/")
getwd()

# load libraries 
library(tidyverse)

# Identify all txt files
files <- list.files(
  path = "./",
  pattern = "\\.txt$",
  full.names =FALSE
)

# Import all files
data <- lapply(files, read.delim, header = TRUE) 


# QD values 
QD<-as.data.frame(data[8])
colnames(QD)[1]<-"QD"
colnames(QD)

QD_filtered<-as.data.frame(data[7])
colnames(QD_filtered)[1]<-"QD"
colnames(QD_filtered) 

# QUAL values 
QUAL<-as.data.frame(data[10])
colnames(QUAL)[1]<-"QUAL"
colnames(QUAL)

QUAL_filtered<-as.data.frame(data[9])
colnames(QUAL_filtered)[1]<-"QUAL"
colnames(QUAL_filtered) 

# SOR values 
SOR<-as.data.frame(data[14])
colnames(SOR)[1]<-"SOR"
colnames(SOR)

SOR_filtered<-as.data.frame(data[13])
colnames(SOR_filtered)[1]<-"SOR"
colnames(SOR_filtered) 

# FS
FS<-as.data.frame(data[2])
colnames(FS)[1]<-"FS"
colnames(FS)

FS_filtered<-as.data.frame(data[1])
colnames(FS_filtered)[1]<-"FS"
colnames(FS_filtered) 

# MQ values
MQ<-as.data.frame(data[4])
colnames(MQ)[1]<-"MQ"
colnames(MQ)

MQ_filtered<-as.data.frame(data[3])
colnames(MQ_filtered)[1]<-"MQ"
colnames(MQ_filtered) 

# MQRankSum 
MQRankSum<-as.data.frame(data[6])
colnames(MQRankSum)[1]<-"MQRankSum"
colnames(MQRankSum)

MQRankSum_filtered<-as.data.frame(data[5])
colnames(MQRankSum_filtered)[1]<-"MQRankSum"
colnames(MQRankSum_filtered) 

# create plots

q1 <- ggplot(QD) + geom_histogram(aes(as.numeric(x=QD), y=..density..), binwidth = 1, color="black", fill = "red") + 
  geom_histogram(data=QD_filtered, aes(x=as.numeric(QD), y=..density..), binwidth = 1, color="black", fill = "#455A64") +
  xlab("Quailty Depth") + ylab("Density") + 
  theme_classic() + 
  geom_vline(xintercept =2, linetype ="dashed", color = "red", size = 1.5)


q2 <- ggplot(QUAL) + geom_histogram(aes(x=as.numeric(QUAL), y=..density..), binwidth = 10, color="black", fill = "red") +
  geom_histogram(data=QUAL_filtered, aes(x=as.numeric(QUAL), y=..density..), binwidth = 10, color="red", fill = "#455A64") +
  xlab("Quailty") + ylab("Density") + 
  theme_classic() + xlim(0,5000) +
  geom_vline(xintercept =30, linetype ="dashed", color = "red", size = 1.5)

q3 <- ggplot(SOR) + geom_histogram(aes(x=as.numeric(SOR), y=..density..), binwidth = 1, color="black", fill = "red") + 
  geom_histogram(data=SOR_filtered, aes(x=as.numeric(SOR), y=..density..), binwidth = 1, color="black", fill = "#455A64") +
  xlab("Strand Odds Ratio") + ylab("Density") + 
  theme_classic() + 
  geom_vline(xintercept =3, linetype ="dashed", color = "red", size = 1.5)

q4 <- ggplot(FS) + geom_histogram(aes(x=as.numeric(FS), y=..density..), binwidth = 2, color="black", fill = "red") +
  geom_histogram(data=FS_filtered, aes(x=as.numeric(FS), y=..density..), binwidth = 2, color="black", fill = "#455A64") +
  xlab("Disher Strand Bias") + ylab("Density") + xlim(0,100) +
  theme_classic() + 
  geom_vline(xintercept =60, linetype ="dashed", color = "red", size = 1.5)

q5 <- ggplot(MQ) + geom_histogram(aes(x=as.numeric(MQ), y=..density..), binwidth = 2, color="black", fill = "red") +
  geom_histogram(data=MQ_filtered, aes(x=as.numeric(MQ), y=..density..), binwidth = 2, color="black", fill = "#455A64") +
  xlab("Mapping Quailty") + ylab("Density") +
  theme_classic() + 
  geom_vline(xintercept =40, linetype ="dashed", color = "red", size = 1.5)

q6 <- ggplot(MQRankSum) + geom_histogram(aes(x=as.numeric(MQRankSum), y=..density..), binwidth = 2, color="black", fill = "red") + 
  geom_histogram(data=MQRankSum_filtered, aes(x=as.numeric(MQRankSum), y=..density..), binwidth = 2, color="black", fill = "#455A64") + 
  xlab("Mapping Quailty Rank Sum") + ylab("Density") + 
  theme_classic() + 
  geom_vline(xintercept =-12.5, linetype ="dashed", color = "red", size = 1.5)

#q1
ggsave(filename ="q1.plot.pdf", 
       plot =q1, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

ggsave(filename ="q1.plot.png", 
       plot =q1, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)
#q2
ggsave(filename ="q2.plot.pdf", 
       plot =q2, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

ggsave(filename ="q2.plot.png", 
       plot =q2, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

#q3
ggsave(filename ="q3.plot.pdf", 
       plot =q3, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

ggsave(filename ="q3.plot.png", 
       plot =q3, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

#q4
ggsave(filename ="q4.plot.pdf", 
       plot =q4, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

ggsave(filename ="q4.plot.png", 
       plot =q4, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

#q5
ggsave(filename ="q5.plot.pdf", 
       plot =q5, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

ggsave(filename ="q5.plot.png", 
       plot =q5, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

#q6
ggsave(filename ="q6.plot.pdf", 
       plot =q6, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)

ggsave(filename ="q6.plot.png", 
       plot =q6, 
       width =8, 
       height=5, 
       units ="in", 
       dpi =300)