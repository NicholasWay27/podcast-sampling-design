# Use independent draws within designs. Do not assume independence between designs.
estimate <- function(s) {
  se_sys <- sqrt((1-40/220)*s$start_var/40)
  # Four equal-size samples without replacement, independently restarted.
  components <- (1-75/2200)*s$draw_vars / (75*4^2)
  se_draw <- sqrt(sum(components))
  df <- sum(components)^2 / sum(components^2/74)
  mu <- c(s$start_mean,mean(s$draw_means))
  se <- c(se_sys,se_draw)
  width <- qt(.975,c(39,df))*se
  data.frame(method=c("Systematic","Four draws"), mean=mu, se=se,
             lower=mu-width, upper=mu+width, df=c(39,df))
}
