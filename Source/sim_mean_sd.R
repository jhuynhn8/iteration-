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