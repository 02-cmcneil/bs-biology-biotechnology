library(readxl)
xlsx_data <- read_excel("SpotifyChartsFebruary8.xlsx") # path fixed: originally "Unit 1/SpotifyChartsFebruary8.xlsx" (Posit Cloud subfolder); flattened to run with this folder as the working directory
myDF <- xlsx_data[,1:4]
write.csv(myDF, 'McNeil.csv', row.names=FALSE, quote=FALSE)
