time <-20
lambda <- 2
number_of_simulation <- 10
initial_time <-0

#simulate the poison process 10 times 
set. seed (123) #for reproducibility
simulations <- rexp (number_of_simulation,2)
event_time ‹- cumsum (simulations)
event_time
plot (1: number_of_simulation, type="s", event_time)


number_of_simulation <- 10
rate parameter <- 5
# Loop to simulate the Poison process multiple times
for (i in 1:number_of_simulation) {
  # Simulate inter-arrival times from the exponential distribution
  
  inter_arrival_times <- rexp (number_of_simulation, rate_parameter)
  
  # Calculate the event times by taking the cumulative sum of inter-arr
  event_times ‹- cumsum(inter_arrival_times)
  
  # Plot the Poisson process
  plot (1: number_of_simulation, event_time, type="s",
        = paste"Poisson Process
Simulation"
        xlab =
          "Event Number", ylab = "Event Time")
  29
  19:7
  (Top Level) :
    Console
  Terminal x
  Background Jobs x
  R. 4.3.1
  Type aO to quit R.
  [workspace loaded from ~/ RData]
  ®️ stochastic process class work.R ×
  » =
    → Run
  SUL Source
  Environ
  R -
    Data
  onf_
  te
  