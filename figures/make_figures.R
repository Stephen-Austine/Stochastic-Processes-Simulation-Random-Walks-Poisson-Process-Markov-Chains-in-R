# Figure generator -- run from the repository root:  Rscript figures/make_figures.R
# Output PNGs are written to ./images (override with the OUT environment variable).
out <- Sys.getenv("OUT", unset = "images"); dir.create(out, showWarnings = FALSE, recursive = TRUE)
library(ggplot2); library(reshape2)
# Transition matrix used in Wednesday1.R / timeHomegineousExample.R
P <- matrix(c(0.3,0.5,0.2, 0.1,0.6,0.3, 0.1,0.1,0.8), nrow = 3, byrow = TRUE, dimnames = list(paste0("S", 1:3), paste0("S", 1:3)))
P3 <- P %*% P %*% P
heat <- function(M, ttl) { d <- melt(M); names(d) <- c("From", "To", "Prob")
  ggplot(d, aes(To, From, fill = Prob)) + geom_tile(colour = "white") + geom_text(aes(label = sprintf("%.3f", Prob))) +
  scale_fill_gradient(low = "#f7fbff", high = "#2171b5", limits = c(0, 1)) + scale_y_discrete(limits = rev) + ggtitle(ttl) + theme_minimal(base_size = 13) }
png(file.path(out, "markov_chain_transition_matrices.png"), width = 1400, height = 600, res = 120)
gridExtra::grid.arrange(heat(P, "One-step transition matrix P"), heat(P3, "Three-step transition matrix P^3"), ncol = 2); dev.off()
# Distribution after n steps starting from c(0.3, 0.45, 0.25)
v <- c(0.3, 0.45, 0.25); res <- sapply(0:15, function(n) { m <- diag(3); if (n > 0) for (i in 1:n) m <- m %*% P; v %*% m })
d <- melt(t(res)); names(d) <- c("Step", "State", "Prob"); d$Step <- d$Step - 1; d$State <- paste0("S", d$State)
png(file.path(out, "markov_chain_convergence.png"), width = 1100, height = 700, res = 120)
print(ggplot(d, aes(Step, Prob, colour = State)) + geom_line(linewidth = 1.2) + geom_point() + theme_minimal(base_size = 13) + ggtitle("State distribution converging to the stationary distribution")); dev.off()
