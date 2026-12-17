set.seed(123)

# Simulation parameters
n_users <- 10000
n_days <- 10000
seconds_per_day <- 86400
participation_rate <- 1

# Prize structure
prize_values <- c(100, 10, 1, 1, 1)

# Regular day qualifying thresholds (seconds)
thresholds_regular <- c(0, 4, 1800, 1800, 1800)

# Super Sunday qualifying thresholds (seconds)
thresholds_sunday <- c(0, 6, 2880, 2880, 2880)

# Maximum possible daily payout
max_daily_payout <- sum(prize_values)

allocate_prizes <- function(
    distance,
    submission_time,
    thresholds = thresholds_regular,
    prizes = prize_values) {

  # Identify entries satisfying any threshold
  eligible <- which(distance <= max(thresholds))

  # Rank eligible entries by distance,
  # breaking ties by earlier submission time
  ranked <- eligible[order(
    distance[eligible],
    submission_time[eligible]
  )]

  # Initialize prizes as unawarded
  awarded <- rep(0, length(prizes))

  position <- 1

  # Allocate prizes in descending value
  for (j in seq_along(prizes)) {

    if (position <= length(ranked)) {

      user <- ranked[position]

      if (distance[user] <= thresholds[j]) {

        awarded[j] <- prizes[j]

        position <- position + 1
      }
    }
  }

  return(awarded)
}

simulate_day <- function(
    n = n_users,
    thresholds = thresholds_regular) {

  # Generate user submission times
  submission_times <- sample.int(
    seconds_per_day,
    size = n,
    replace = TRUE
  ) - 1

  # Generate independent winning moments
  winning_times <- sample.int(
    seconds_per_day,
    size = n,
    replace = TRUE
  ) - 1

  # Calculate absolute temporal distances
  distances <- abs(
    submission_times - winning_times
  )

  # Allocate available prizes
  awards <- allocate_prizes(
    distance = distances,
    submission_time = submission_times,
    thresholds = thresholds
  )

  return(awards)
}
set.seed(123,kind="Mersenne-Twister",sample.kind="Rejection")

n_participants <- round(
  n_users * participation_rate
)

# Simulate 10,000 daily entry periods
simulation_matrix <- replicate(
  n_days,
  simulate_day(n = n_participants)
)

# Convert results into a data frame
simulation <- as.data.frame(
  t(simulation_matrix)
)

# Name the columns
colnames(simulation) <- c(
  "jackpot",
  "ten_dollar",
  "one_dollar_1",
  "one_dollar_2",
  "one_dollar_3"
)

# Calculate daily total prize expenditure
simulation$total_payout <- rowSums(simulation)

# Add a day index
simulation$day <- seq_len(n_days)

# Validate the simulation
stopifnot(
  nrow(simulation) == n_days,
  all(simulation$total_payout >= 0),
  all(simulation$total_payout <= max_daily_payout)
)

original <- read.csv("data/simulated_daily_payouts.csv")
stopifnot(all(as.matrix(simulation)==as.matrix(original[names(simulation)])))
message("All daily prize allocations match the archived sample.")
