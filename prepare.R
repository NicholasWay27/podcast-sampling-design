# Optional local verification. Provide the two external CSVs and a new output path.
args <- commandArgs(TRUE)
stopifnot(length(args)==3, !file.exists(args[3]))
read_sample <- function(path, n) {
  x <- read.csv(path)
  stopifnot(nrow(x)==n, all(x$episode_number %in% 1:2200),
            all(x$total_minutes > 0), all(x$duration_raw >= 0))
  mins <- floor(x$duration_raw)*60 + round((x$duration_raw %% 1)*100)
  stopifnot(all(mins == x$total_minutes))
  x
}
a <- read_sample(args[1],400)
b <- read_sample(args[2],300)
RNGkind("Mersenne-Twister","Inversion","Rejection")
starts <- (a$episode_number-1) %% 220 + 1
set.seed(123)
stopifnot(!anyDuplicated(a$episode_number), all(table(starts)==10),
          setequal(starts,sample.int(220,40)))
systematic <- as.numeric(tapply(a$total_minutes,starts,mean))
seeds <- c(123,456,789,321)
draws <- lapply(seq_along(seeds), function(i) {
  set.seed(seeds[i])
  rows <- b[(i-1)*75 + 1:75,]
  stopifnot(setequal(rows$episode_number,sample.int(2200,75)))
  rows$total_minutes
})
pairs <- unique(b[c("episode_number","total_minutes")])
stopifnot(!anyDuplicated(pairs$episode_number))
shared <- merge(a,pairs,by="episode_number")
delta <- abs(shared$total_minutes.x-shared$total_minutes.y)
summary_data <- list(start_mean=mean(systematic), start_var=var(systematic),
                     draw_means=vapply(draws,mean,0), draw_vars=vapply(draws,var,0),
                     unique_draws=nrow(pairs), shared=nrow(shared),
                     conflicts=sum(delta!=0), largest_gap=max(delta))
dput(summary_data, file=args[3], control="all")
