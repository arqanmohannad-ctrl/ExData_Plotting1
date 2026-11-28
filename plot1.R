
# Course Project 1 - Exploratory Data Analysis
# Plot 1: Global Active Power

# Read the dataset
power <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

# Select the required dates
power_subset <- subset(
  power,
  Date %in% c("1/2/2007", "2/2/2007")
)

# Open PNG graphics device
png("plot1.png", width = 480, height = 480, units = "px")

# Create the histogram
hist(power_subset$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

# Close the graphics device
dev.off()
