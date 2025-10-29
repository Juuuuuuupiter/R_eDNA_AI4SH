install.packages("vegan")
library(vegan)
library(MASS)

#import data from CSV
Prokaryotes <- read.csv("C:/Users/hsfa0259/Desktop/eDNA/Prokaryotes_R.csv",header = TRUE,check.names = FALSE)
Pro <- Prokaryotes
head(Pro)    
str(Pro)     

#seperate the numerical part and taxonomy
taxonomy <- Pro[, 1:8]
species_abund <- mydata[, 9:ncol(mydata)]
str(species_abund)
#convert in the numerical
abund_matrix <- as.matrix(species_abund)
abund_numeric <- abund_matrix[complete.cases(abund_matrix), ]


#use bray-curtis as default
vare.dis <- vegdist(abund_numeric)
vare.mds0 <- isoMDS(Pro)

#plot against NMDS
