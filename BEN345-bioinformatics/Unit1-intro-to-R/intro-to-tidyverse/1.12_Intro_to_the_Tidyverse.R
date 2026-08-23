# Collin McNeil, 2/1/24
# 1.12 intro to the tidyverse

#Tutorial to learn about tools in the tidyverse
#Based on suggested steps in https://www.datacamp.com/cheat-sheet/tidyverse-cheat-sheet-for-beginners
#Step 1: load the tidyverse
install.packages("tidyverse")

library(tidyverse)

#Step 2: load example data (similar to mtcars)
library(datasets) #Load the datasets package
#library(gapminder) #Load the gapminder package
attach(iris) #Attach iris data to the R search path
str(iris) #Use str to print structure of data to console

#Step 3: use filter() to make smaller dataframes and str() to see new size
onlyvirginica <- iris%>%
  filter(Species=="virginica")#Select iris data of species "virginica"
str(onlyvirginica)

onlylongsepals <- iris%>%
  filter(Sepal.Length>6)#Select iris data that has sepal length > 6
str(onlylongsepals)

#Step 4: use sort() to organize a dataframe
sorted_iris <- iris%>%
  arrange(desc(Petal.Length))#Sort in descending order of petal length

#Step 5: tidy the iris data set using gather() and str() to see new size
# The arguments to gather():
# - data: name of wide dataframe
# - key: Name of new key column (made from names of data columns)
# - value: Name of new value column
# - ...: Names of source columns that contain values
# - factor_key: Treat the new key column as a factor (instead of character vector)
tidy_iris <- gather(iris, TypeofMeasurement, Measurement, Sepal.Length:Petal.Width, factor_key=TRUE)
str(tidy_iris)
tidy_iris
write.csv(tidy_iris, "tidy_iris.csv")
