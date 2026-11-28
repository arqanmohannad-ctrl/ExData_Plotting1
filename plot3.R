
# Course Project 1 - Exploratory Data Analysis
# Plot 3: Energy Sub-metering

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
png("plot3.png", width = 480, height = 480, units = "px")

# Plot the first sub-metering variable
plot(power_subset$Datetime,
     power_subset$Sub_metering_1,
     type = "l",
     col = "black",
     xlab = "",
     ylab = "Energy sub metering")

# Add the second variable
lines(power_subset$Datetime,
      power_subset$Sub_metering_2,
      col = "red")

# Add the third variable
lines(power_subset$Datetime,
      power_subset$Sub_metering_3,
      col = "blue")

# Add the legend
legend("topright",
       legend = c("Sub_metering_1",
                  "Sub_metering_2",
                  "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1)

# Close the graphics device
dev.off()
