Iteration_and_listcols
================
2025-10-30

# Class Pt. 2

**You can also write a function in an R script and then call that into
your R mark down file and label it as (“source/mean_and_sd.R”)**

**For loops are the easiest place to start**

- loops consist of an output object; a sequence to iterate over; the
  loop body; and optionally an input object
- It’s often handy to keep track of inputs and outputs using lists,
  given their flexibility
- basic structure
  - input = list ()
  - output = list()
  - for (i in 1:n) { output\[\[i\]\] = f(input\[\[i\]\])}

**Map functions are used to clarify the loop process**

- the basic structure is:
  - output = map (input, f)
- process:Don’t jump straight to a fucntion definition with a map
  statement. General workflow: write a single example for fixed inputs,
  abstract example to a function, embed function in a loop, re-write
  using map statement

**List**

- Collection of things that you store in a list (normal distribution,
  string, summary; all together)
- Data frames are basically just a list as long as they have the same
  length
- You can map a function to EACH element of that input list, export the
  output list, and save it in the same df

## Make a list

``` r
l =
  list(
    vec_numeric=1:23, 
    char_vec=c("Jeff"),
    mat = matrix(1:8, nrow=2, ncol=4),
    summary = summary(rnorm(1000,mean=4))
  )
l 
```

    ## $vec_numeric
    ##  [1]  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
    ## 
    ## $char_vec
    ## [1] "Jeff"
    ## 
    ## $mat
    ##      [,1] [,2] [,3] [,4]
    ## [1,]    1    3    5    7
    ## [2,]    2    4    6    8
    ## 
    ## $summary
    ##    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
    ##  0.6853  3.3172  4.0314  3.9849  4.6234  7.0628

``` r
#pulling out elements
l[["vec_numeric"]]
```

    ##  [1]  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23

``` r
l$mat 
```

    ##      [,1] [,2] [,3] [,4]
    ## [1,]    1    3    5    7
    ## [2,]    2    4    6    8

## Make a different list

``` r
list_normals = 
  list( 
    a=rnorm(30,mean=3,sd=1),
    b=rnorm(30,mean=30,sd=1),
    c=rnorm(30,mean=3,sd=10),
    d=rnorm(30,mean=-3,sd=4)
    )
```

(copy and paste the function from last time)

``` r
mean_and_sd=function(x) {
  
  if (!is.numeric(x)) {
    stop("The input should be numeric")
  } 
  if (length(x) < 1) {
    stop("Only compute mean and SD wehn the input has 5 or more numbers")
  }
  mean_x=mean(x,na.rm=TRUE)
  sd_x=sd(x,na.rm=TRUE)
  
  tibble(         #structuring it in a nicer way 
    mean=mean_x,
    sd=sd_x
  )
}
mean_and_sd(x_vec)
```

    ## Error: object 'x_vec' not found

``` r
mean_and_sd(list_normals[[1]])
```

    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  3.03 0.924

``` r
mean_and_sd(list_normals[[2]])
```

    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  29.8  1.07

``` r
mean_and_sd(list_normals[[3]])
```

    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  1.83  9.27

``` r
mean_and_sd(list_normals[[4]])
```

    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1 -1.72  3.42

``` r
# now we want to replicate this process and use a for loop instead 
```

Use a loop to iterate !

``` r
#same thing as above put doing it in one step through a for loop 

output = vector("list", length=4) #defining an empty list based on our 4 above 

for(i in 1:4){
  output[[i]] = mean_and_sd(list_normals[[i]])
}

output
```

    ## [[1]]
    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  3.03 0.924
    ## 
    ## [[2]]
    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  29.8  1.07
    ## 
    ## [[3]]
    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  1.83  9.27
    ## 
    ## [[4]]
    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1 -1.72  3.42

Use `MAP` to do the same thing

``` r
# Also same thing as above just simplifies the loop statement
output = map(list_normals, mean_and_sd)
output = map(list_normals, median)
```

Check out some `map` variants

``` r
#use this function to stack the outputs 
map_dfr(list_normals, mean_and_sd)
```

    ## # A tibble: 4 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  3.03 0.924
    ## 2 29.8  1.07 
    ## 3  1.83 9.27 
    ## 4 -1.72 3.42

``` r
map_dfr(list_normals, mean_and_sd, .id="sample") #labels a,b,c,d
```

    ## # A tibble: 4 × 3
    ##   sample  mean    sd
    ##   <chr>  <dbl> <dbl>
    ## 1 a       3.03 0.924
    ## 2 b      29.8  1.07 
    ## 3 c       1.83 9.27 
    ## 4 d      -1.72 3.42

``` r
map_dbl(list_normals, median) # for single number outputs 
```

    ##         a         b         c         d 
    ##  3.075664 29.819030  2.422934 -1.915007

## LIST COLUMNS
