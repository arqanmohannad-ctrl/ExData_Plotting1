
# Course Project 1 - Exploratory Data Analysis
# Plot 4: Multi-panel Figure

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
png("plot4.png", width = 480, height = 480, units = "px")

# Set up four plots
par(mfrow = c(2, 2))

# Panel 1: Global Active Power
plot(power_subset$Datetime,
     power_subset$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power")

# Panel 2: Voltage
plot(power_subset$Datetime,
     power_subset$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage")

# Panel 3: Energy Sub-metering
plot(power_subset$Datetime,
     power_subset$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering",
     col = "black",
     ylim = range(power_subset[, c("Sub_metering_1",
                                   "Sub_metering_2",
                                   "Sub_metering_3")],
                  na.rm = TRUE))

lines(power_subset$Datetime,
      power_subset$Sub_metering_2,
      col = "red")

lines(power_subset$Datetime,
      power_subset$Sub_metering_3,
      col = "blue")

legend("topright",
       legend = c("Sub_metering_1",
                  "Sub_metering_2",
                  "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1,
       bty = "n")

# Panel 4: Global Reactive Power
plot(power_subset$Datetime,
     power_subset$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global_reactive_power")

# Close the graphics device
dev.off()
