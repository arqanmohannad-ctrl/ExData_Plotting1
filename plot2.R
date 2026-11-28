
# Course Project 1 - Exploratory Data Analysis
# Plot 2: Global Active Power over Time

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

# Combine date and time
power_subset$Datetime <- as.POSIXct(
  paste(power_subset$Date, power_subset$Time),
  format = "%d/%m/%Y %H:%M:%S",
  tz = "UTC"
)

# Open PNG graphics device
png("plot2.png", width = 480, height = 480, units = "px")

# Create the time series plot
plot(power_subset$Datetime,
     power_subset$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)",
     col = "black")

# Close the graphics device
dev.off()
