source("analysis.R")
source("figure.R")
s <- dget("summary.R")
results <- estimate(s)
writeLines(c("# Duration estimates in minutes", "", "```",capture.output(print(results, digits=7, row.names=FALSE)),
             "```",sprintf("Shared episodes %d. Conflicting durations %d. Maximum difference %d minutes.",
                            s$shared,s$conflicts,s$largest_gap)), "results.md")
chart("How long is a numbered episode?",
      "Mean minutes with approximate 95% intervals for two sampling designs", {
  x <- function(v) 235+(v-148)*36
  for(i in seq(148,164,4)) {
    seg(x(i),117,x(i),346)
    lab(x(i),375,i,17,grey,"middle")
  }
  for(i in 1:2) {
    a <- results[i,]
    y <- 174+(i-1)*116
    color <- c(teal,rust)[i]
    lab(35,y+6,a$method,20,ink,bold=TRUE)
    seg(x(a$lower),y,x(a$upper),y,color,4)
    for(t in c(a$lower,a$upper)) seg(x(t),y-10,x(t),y+10,color,3)
    dot(x(a$mean),y,color,10)
    lab(x(a$mean),y-22,sprintf("%.2f",a$mean),19,color,"middle",TRUE)
  }
}, "40 systematic starts of 10 episodes each and four separate draws of 75. Some episodes recur.")
