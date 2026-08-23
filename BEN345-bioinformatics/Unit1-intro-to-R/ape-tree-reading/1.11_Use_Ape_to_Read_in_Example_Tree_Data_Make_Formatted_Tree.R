# Collin McNeil, 2/1/24
# 1.11 use ape to read in example tree data, make formatted tree

#This script shows Step 3 of the Unit 4 project
#Download from Canvas and test with example.nwk
#Then change ALL comments and code to read in your tree.nwk file from Step 2
library(ape) #remember to install package first

#Create Newick file of the tree from file downloaded from NCBI Virus
myTree <- read.tree('example.nwk')

#Check that root is the reference genome, "NC_045512.2||China|2019-12"
rerootTree <- root(myTree, myTree$tip.label[9])

#Create simple plot of the tree with no formatting
plot(rerootTree, node.depth = 2) # the default will overlap the singleton node with the tip
nodelabels()

#Add formatting to the tree for the different groups
#Create vector to store colors you want for each branch
edgecol <- c()
edgecol[1:20] = "gray" #set all lines to gray

#Create vector to store colors you want for each label
#Reference is black
#Utah is red
#Spain in purple
tipcol = c("red","purple","purple","red","purple","purple","red","purple","black","red","red")

#Rename tips in rerooted tree
rerootTree$tip.label
rerootTree$tip.label <- c('Utah_Mar7','Spain_Mar9','Spain_Mar2',
                          'Utah_Mar13','Spain_Mar10','Spain_Mar9_2',
                          'Utah_Mar10','Spain_Mar10_2','Reference',
                          'Utah_Mar5','Utah_Mar12')

#Use plot function with options to easily view tree with labeled edges
plot(rerootTree,
     use.edge.length = TRUE,
     tip.color=tipcol,
     edge.color = edgecol,
     cex = 0.5)

#Use plot.phylo function to create fan style tree
plot.phylo(rerootTree, "fan",
           main="Phylogenetic tree of COVID-19 strains",
           edge.color = edgecol,
           tip.color = tipcol,
           show.tip.label = TRUE,
           font = 3,
           cex = 1)

#Use plot.phylo function to create radial style tree
plot.phylo(rerootTree, "radial",
           main="Phylogenetic tree of COVID-19 strains",
           edge.color = edgecol,
           tip.color = tipcol,
           show.tip.label = TRUE,
           font = 3,
           cex = 1)
