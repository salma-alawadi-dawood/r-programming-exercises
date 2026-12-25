#getwd()
setwd("C:\\Users\\Desktop\\Rstudio\\R Programming")
getwd()

movies <- read.csv(file.choose())
movies <- read.csv("Movies Rating .csv")
head(movies)
colnames(movies)
colnames(movies) <- c("Film", "Genre", "CriticsRating", "AudienceRating", "BudgetMillions", "Years")
head(movies)
tail(movies)
str(movies)
summary(movies)
factor(movies$years)
movies$Years <- factor(movies$Years)
summary(movies)
str(movies)

#...........................Aesthetics
library(ggplot2)
ggplot(data=movies, aes())
ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating))

#Add Geometery
ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating)) + geom_point()

#Add color
ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating, colour=Genre)) + geom_point()

#Add size
ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating, colour=Genre, size = Genre)) + geom_point()

#Add Size in a better way
ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating, colour = Genre, size = BudgetMillions)) + geom_point()

#.....Creating an object
p <- ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating, colour = Genre, size = BudgetMillions)) + geom_point()
p
p + geom_point()
# Lines
p + geom_line()

#............Adding Muliple layers
p + geom_point() + geom_line()
p + geom_line() + geom_point()

#...........Overriding Aesthetics 
q <- ggplot(data=movies,aes(x=CriticsRating, y=AudienceRating, Colour=Genre, size=BudgetMillions))

#............Add Geom Layers
q + geom_point()

#...Overriding Aesthetics
#example 1
q + geom_point(aes(size=CriticsRating))

#example 2
q + geom_point(aes(colour=BudgetMillions))

# q remains the same
q + geom_point()

#..Example 3 
q + geom_point(aes(x=BudgetMillions)) + 
  xlab("BudgetMillions $$$")

#...Example 4
q + geom_line() + geom_point()
p + geom_line() + geom_point()

#..Reduce the line
q + geom_line(size=1) + geom_point()
p + geom_line(size=0.5) + geom_point(size=1)

#...............Mapping vs Setting

r <- ggplot(data=movies, aes(x=CriticsRating, y= AudienceRating))
r + geom_point()

#..... Add colour
#1 Mapping
r + geom_point(aes(colour=Genre))

#2 Setting
r + geom_point(colour="DarkGreen")
r + geom_point(colour="DarkRed")

#Error
#r + geom_point(aes(colour="DarkGreen"))

#..1 Mapping
r + geom_point(aes(size=BudgetMillions))
#..2 Setting
r + geom_point(size=10)
r + geom_point(size=4)

#..Error
#r + geom_point(aes(size=10))

#...........Histogram and Density charts
s <- ggplot(data=movies, aes(x=BudgetMillions))
s + geom_histogram(binwidth = 10)

#....Add colour
s + geom_histogram(binwidth = 10, colour="DarkGreen")
#...Use fill for adding colour
s + geom_histogram(binwidth = 10, fill="DarkGreen")
s + geom_histogram(binwidth = 10, aes(fill=Genre))
 
#..Adding a border
s + geom_histogram(binwidth = 10, aes(fill=Genre), colour="Black")

#....Some times we will need Density charts:
s + geom_density()
s + geom_density(aes(fill=Genre))
s + geom_density(aes(fill=Genre), position = "stack")

#......Starting layers tips
t <- ggplot(data=movies, aes(x=AudienceRating))
t + geom_histogram(binwidth = 10, fill="White", colour="Black")            

#.....another way
t <- ggplot(data=movies)
t + geom_histogram(binwidth=10, 
                   aes(x=AudienceRating), 
                   fill="White", colour="Black")                   

t + geom_histogram(binwidth=10, 
                   aes(x=CriticsRating),
                   fill="White" , colour="Black")
t <- ggplot()

#...............Statistical transformation 

?geom_smooth
u <- ggplot(data=movies, aes(x=CriticsRating, y= AudienceRating, 
                              colour=Genre))
u + geom_line()
u + geom_point()
u + geom_point() + geom_smooth(fill=NA)

#boxplot
u <- ggplot(data=movies, aes(x=Genre, y=AudienceRating,
                             colour=Genre))
u + geom_boxplot()
u + geom_boxplot(size=1.5)
u + geom_boxplot() + geom_point()
#Tip
u + geom_boxplot() + geom_jitter()
u + geom_jitter() + geom_boxplot(size=1.5, alpha=0.5)

o <- ggplot(data=movies, aes(x=Genre, y=CriticsRating,
                             colour=Genre))
o + geom_boxplot()
o + geom_boxplot(size=1.4)
o + geom_boxplot() + geom_point()
u + geom_boxplot() + geom_jitter()
u + geom_jitter() + geom_boxplot(size=1.4, alpha=0.5)

#....Using Facets

v <- ggplot(data=movies, aes(x=BudgetMillions))
v + geom_histogram(binwidth=10, aes(fill=Genre))
v + geom_histogram(binwidth = 10, aes(fill=Genre),
                                      colour= "Black")
#Facets
v + geom_histogram(binwidth=10, aes(fill=Genre),
                    colour="Black") + facet_grid(Genre~., scales="free")
#Scatterplots  
w <- ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating, 
                             Colour=Genre))
w + geom_point(size=3) + facet_grid(Genre~.)
w + geom_point(size=3) + facet_grid(.~Years)
w + geom_point(size=3) + 
  facet_grid(Genre~Years)
w + geom_point(size=3) + 
  facet_grid(Genre~Years) + geom_smooth()
w + geom_point(aes(x=BudgetMillions)) + 
  facet_grid(Genre~Years) + geom_smooth()

#.......Coordinates
m <- ggplot(data=movies, aes(x=CriticsRating, y=AudienceRating,
                             colour=Genre, 
                             size=BudgetMillions))
m + geom_point()
m + geom_point() +
  xlim(50,100) +
  ylim(50,100)
#...Won't work well always
n <- ggplot(data=movies, aes(x=BudgetMillions))
n + geom_histogram(binwidth = 10, aes(fill=Genre), colour="Black")
n + geom_histogram(binwidth = 10, aes(fill=Genre), colour="Black") +
  ylim(0,50)
#instead zoom in 
n + geom_histogram(binwidth = 10, aes(fill=Genre), colour="Black") +
  coord_cartesian(ylim=c(0,50))
w + geom_point(aes(x=BudgetMillions)) + 
  facet_grid(Genre~Years) + 
  coord_cartesian(ylim=c(0,100))

#..............Theme
o <- ggplot(data=movies, aes(x=BudgetMillions))
o + geom_histogram(binwidth = 10, aes(fill=Genre), colour="Black")
h <- o + geom_histogram(binwidth = 10, aes(fill=Genre), colour="Black")
h
#1 label
h + xlab("Money Axis") + 
  ylab("Numbers of Movies")
#2 Label formatting
h +
  xlab("Money Axis") + 
  ylab("Numbers of Movies") + 
  theme(axis.title.x = element_text(colour = "Dark Green", size=30), 
         axis.title.y = element_text(colour= "Dark Red", size=30))
h +
  xlab("Money Axis") + 
  ylab("Numbers of Movies") + 
  ggtitle("Movies budget disturbation")
  theme(axis.title.x = element_text(colour = "Dark Green", size=30), 
        axis.title.y = element_text(colour= "Dark Red", size=30),
        axis.text.x = element_text(size = 20), 
        axis.text.y = element_text(size = 20))
?theme

#..Legend formatting
h +
  xlab("Money Axis") + 
  ylab("Numbers of Movies") + 
  ggtitle("Movies Budget Disturbtion") +
  theme(axis.title.x = element_text(colour = "Dark Green", size=30), 
        axis.title.y = element_text(colour = "Dark Red", size=30),
        axis.text.x = element_text(size = 20), 
        axis.text.y = element_text(size = 20),
        legend.title = element_text(size = 30),
        legend.text = element_text(size = 20),
        legend.position = c(1,1),
        legend.justification = c(1,1),
        plot.title = element_text(colour="DarkBlue", 
                                  size=40,
                                    family = "Courier"))



        
        