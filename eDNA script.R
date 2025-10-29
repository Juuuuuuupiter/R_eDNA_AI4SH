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
species_abund <- Pro[, 9:ncol(Pro)]
str(species_abund)
#convert in the numerical
abund_matrix <- as.matrix(species_abund)
abund_numeric <- abund_matrix[complete.cases(abund_matrix), ]
abund_numeric <- abund_numeric[rowSums(abund_numeric, na.rm = TRUE) > 0, ]

#use bray-curtis as default
vare.dis <- vegdist(abund_numeric)
#Run NMDS
vare.mds0 <- isoMDS(abund_numeric)
#plot against NMDS
stressplot(vare.mds0, vare.dis)

