writing_functions
================
2025-10-29

## Start small !

Everyone loves z scores

``` r
x_vec= rnorm(20, mean = 10, sd=3.5)
(x_vec-mean(x_vec))/sd(x_vec)
```

    ##  [1] -0.56526456  0.51400139  1.05324705  0.60294935  0.12676878 -2.13991421
    ##  [7] -1.08932786 -0.82111971 -0.94120996  0.54132255 -1.21536483 -0.48545169
    ## [13]  1.05103240  1.70349004  1.55950337 -0.29822891 -0.09888574  0.45311847
    ## [19]  0.67723648 -0.62790241

Write a function to compute z scores

``` r
z_scores = function(x) {
  z = (x - mean(x)) / sd(x)
  z # Output function // only exist within the function; self contained 
}
z_scores(x_vec) #x_vec is x now and will put it in to all the code we made above 
```

    ##  [1] -0.56526456  0.51400139  1.05324705  0.60294935  0.12676878 -2.13991421
    ##  [7] -1.08932786 -0.82111971 -0.94120996  0.54132255 -1.21536483 -0.48545169
    ## [13]  1.05103240  1.70349004  1.55950337 -0.29822891 -0.09888574  0.45311847
    ## [19]  0.67723648 -0.62790241

Let’s try our function

``` r
num_vec=rnorm(123, mean=14, sd=0.4)
z_scores(num_vec)
```

    ##   [1] -1.34979274  1.37880494 -0.24370828  0.84829999 -0.39458378  1.08314864
    ##   [7] -0.81542198 -0.30460194  0.23779592 -0.20548942  1.84041228  0.36670771
    ##  [13] -0.48757856  0.47197869 -1.21187111  0.52207195  1.75532830 -0.38771863
    ##  [19]  0.22110243  0.44495127  2.55748803  0.61707250  0.37422808  0.10242251
    ##  [25] -0.70422754  0.86216890 -0.01261139  0.88563331 -1.16738159 -1.24015198
    ##  [31]  0.80820852  0.50846784 -0.42605562  0.76041137 -0.93769087  1.72362742
    ##  [37] -0.31600249  0.91000017  0.01215214  0.16708350 -0.20857389  1.70026156
    ##  [43] -1.43796348  1.20055666 -0.51760570  3.58174834  0.23737818 -1.15106832
    ##  [49] -0.16117156 -1.00049449  0.66955084 -0.30632563 -0.44318778  0.97475622
    ##  [55]  1.02400003  0.01349416 -0.34048235  1.38824900  0.81222094 -0.28125612
    ##  [61] -0.23873662  2.49232548 -1.18909677 -2.94882298 -0.26376489  0.60523911
    ##  [67]  0.84093578 -0.07883546  0.42017953  0.20209694 -0.06860506  0.96278425
    ##  [73] -1.30987305  0.70456999 -2.10142364  1.39983565 -1.30295417 -0.28158092
    ##  [79]  0.48515497 -0.93062583 -0.93888093 -1.42051043  1.20721814  0.32046954
    ##  [85] -2.00414058 -0.05806767 -1.16541314 -1.58284473 -0.16617086  0.70131030
    ##  [91]  0.54289493  0.11524984 -0.94070793  0.11732115 -0.21597950  0.02912282
    ##  [97] -1.75091725 -1.17464658  0.56935493 -0.65251954 -0.27191780  0.07388629
    ## [103]  0.63495719 -0.13811023 -1.25849689  1.14253371  0.37247862  0.53064819
    ## [109] -0.94571684  0.49834361 -0.36210483 -0.47512821 -1.19471615 -0.67798064
    ## [115] -0.65292479 -1.12723145  0.04211156  0.39180382  0.48667848  0.10426723
    ## [121] -0.36679708 -1.08137975  0.33508607

Let’s break our function…

``` r
z_scores(3) # Need more than one number 
```

    ## [1] NA

``` r
z_scores("my name is jon") # Not a numeric value 
```

    ## Warning in mean.default(x): argument is not numeric or logical: returning NA

    ## Error in x - mean(x): non-numeric argument to binary operator

Can make it so that it shows the error

``` r
z_scores = function(x) {
  
  if (!is.numeric(x)) {
    stop("Argument x should be numeric")
  } else if (length(x) == 1) {
    stop("Z scores cannot be computed for length 1 vectors")
  }
  
  z = mean(x) / sd(x)
  
  z
}

z_scores("hello") #will tell the other person that the input has to be numeric 
```

    ## Error in z_scores("hello"): Argument x should be numeric

## Let’s compute some stuff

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

    ## # A tibble: 1 × 2
    ##    mean    sd
    ##   <dbl> <dbl>
    ## 1  10.1  4.41

## Make up date

Let’s *simulate* some data…

``` r
sim_df=
  tibble(
    x=rnorm(n=30, mean=3, sd=2)
  )
sim_df %>% 
  summarize(
    mu_hat=mean(x),
    sigma_hat=sd(x)
  )
```

    ## # A tibble: 1 × 2
    ##   mu_hat sigma_hat
    ##    <dbl>     <dbl>
    ## 1   3.57      1.77

Write a function to do simulations.

The inputs are

- `n_subj` is the number of subjects
- `mu` is the true mean
- `sigma` is the true sd

``` r
sim_mean_sd = function(n_subj=30, mu = 2, sigma = 3) { #you don't have to give default values 
  
  sim_data = tibble(
    x = rnorm(n=n_subj, mean = mu, sd = sigma),
  )
  
  sim_data |> 
    summarize(
      mu_hat = mean(x),
      sigma_hat = sd(x)
    )
}
```

Let’s run this function

``` r
sim_mean_sd(mu=48.4)
```

    ## # A tibble: 1 × 2
    ##   mu_hat sigma_hat
    ##    <dbl>     <dbl>
    ## 1   47.9      3.14

Import the LOTR data

``` r
fellowship_ring=
  read_excel("data/LotR_Words.xlsx", range = "B3:D6") %>% 
  mutate(movie="Fellowshop of the Ring")

two_towers=
  read_excel("data/LotR_Words.xlsx", range = "F3:H6") %>% 
  mutate(movie="Two Towers")

return_of_the_king=
  read_excel("data/LotR_Words.xlsx", range = "J3:L6") %>% 
  mutate(movie="Return of the King")

lotr_df = bind_rows(fellowship_ring, two_towers, return_of_the_king) |>
  janitor::clean_names() |>
  pivot_longer(
    female:male,
    names_to = "sex",
    values_to = "words") |> 
  mutate(race = str_to_lower(race)) |> 
  select(movie, everything()) 
```

Create a function

``` r
lotr_load_and_tidy = function(path, range, movie_name) {
  
  df = 
    readxl::read_excel(path, range = range) |>
    janitor::clean_names() |>
    pivot_longer(
      female:male,
      names_to = "sex",
      values_to = "words") |>
    mutate(
      race = str_to_lower(race),
      movie = movie_name) |> 
    select(movie, everything())
  
  df
  
}

lotr_tidy = 
  bind_rows(
    lotr_load_and_tidy("data/LotR_Words.xlsx", "B3:D6", "fellowship_ring"),
    lotr_load_and_tidy("data/LotR_Words.xlsx", "F3:H6", "two_towers"),
    lotr_load_and_tidy("data/LotR_Words.xlsx", "J3:L6", "return_king"))

lotr_tidy
```

    ## # A tibble: 18 × 4
    ##    movie           race   sex    words
    ##    <chr>           <chr>  <chr>  <dbl>
    ##  1 fellowship_ring elf    female  1229
    ##  2 fellowship_ring elf    male     971
    ##  3 fellowship_ring hobbit female    14
    ##  4 fellowship_ring hobbit male    3644
    ##  5 fellowship_ring man    female     0
    ##  6 fellowship_ring man    male    1995
    ##  7 two_towers      elf    female   331
    ##  8 two_towers      elf    male     513
    ##  9 two_towers      hobbit female     0
    ## 10 two_towers      hobbit male    2463
    ## 11 two_towers      man    female   401
    ## 12 two_towers      man    male    3589
    ## 13 return_king     elf    female   183
    ## 14 return_king     elf    male     510
    ## 15 return_king     hobbit female     2
    ## 16 return_king     hobbit male    2673
    ## 17 return_king     man    female   268
    ## 18 return_king     man    male    2459

# NSDUH DATA

``` r
nsduh_url = "http://samhda.s3-us-gov-west-1.amazonaws.com/s3fs-public/field-uploads/2k15StateFiles/NSDUHsaeShortTermCHG2015.htm"

nsduh_html = read_html(nsduh_url)

data_marj = 
  nsduh_html |> 
  html_table() |> 
  nth(1) |>
  slice(-1) |> 
  select(-contains("P Value")) |>
  pivot_longer(
    -State,
    names_to = "age_year", 
    values_to = "percent") |>
  separate(age_year, into = c("age", "year"), sep = "\\(") |>
  mutate(
    year = str_replace(year, "\\)", ""),
    percent = str_replace(percent, "[a-c]$", ""),
    percent = as.numeric(percent)) |>
  filter(!(State %in% c("Total U.S.", "Northeast", "Midwest", "South", "West")))
```

``` r
nsduh_table <- function(html, table_num, table_name) {
  
  table = 
    html |> 
    html_table() |> 
    nth(table_num) |>
    slice(-1) |> 
    select(-contains("P Value")) |>
    pivot_longer(
      -State,
      names_to = "age_year", 
      values_to = "percent") |>
    separate(age_year, into = c("age", "year"), sep = "\\(") |>
    mutate(
      year = str_replace(year, "\\)", ""),
      percent = str_replace(percent, "[a-c]$", ""),
      percent = as.numeric(percent),
      name = table_name) |>
    filter(!(State %in% c("Total U.S.", "Northeast", "Midwest", "South", "West")))
  
  table
  
}
```

``` r
nsduh_results = 
  bind_rows(
    nsduh_table(nsduh_html, 1, "marj_one_year"),
    nsduh_table(nsduh_html, 4, "cocaine_one_year"),
    nsduh_table(nsduh_html, 5, "heroin_one_year")
  )
nsduh_results
```

    ## # A tibble: 1,530 × 5
    ##    State   age   year      percent name         
    ##    <chr>   <chr> <chr>       <dbl> <chr>        
    ##  1 Alabama 12+   2013-2014    9.98 marj_one_year
    ##  2 Alabama 12+   2014-2015    9.6  marj_one_year
    ##  3 Alabama 12-17 2013-2014    9.9  marj_one_year
    ##  4 Alabama 12-17 2014-2015    9.71 marj_one_year
    ##  5 Alabama 18-25 2013-2014   27.0  marj_one_year
    ##  6 Alabama 18-25 2014-2015   26.1  marj_one_year
    ##  7 Alabama 26+   2013-2014    7.1  marj_one_year
    ##  8 Alabama 26+   2014-2015    6.81 marj_one_year
    ##  9 Alabama 18+   2013-2014    9.99 marj_one_year
    ## 10 Alabama 18+   2014-2015    9.59 marj_one_year
    ## # ℹ 1,520 more rows
