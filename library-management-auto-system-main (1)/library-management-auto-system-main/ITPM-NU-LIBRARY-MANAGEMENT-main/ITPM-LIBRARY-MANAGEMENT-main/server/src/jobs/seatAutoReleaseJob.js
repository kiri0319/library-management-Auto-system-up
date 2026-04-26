const SeatBooking = require("../models/SeatBooking");
const { createNotification } = require("../services/notificationService");

const runSeatReminderCycle = async () => {
  const now = new Date();

  const upcomingBookings = await SeatBooking.find({
    status: "Reserved",
    reminderSent: false,
    $or: [
      { reminderAt: { $lte: now } },
      { reminderAt: { $exists: false }, startTime: { $lte: now } },
    ],
  }).populate("seat", "code zone");

  for (const booking of upcomingBookings) {
    try {
      await createNotification({
        user: booking.user,
        title: "Seat booking reminder",
        message: `Reminder: your booking for seat ${booking.seat?.code || ""} (${booking.seat?.zone || ""}) starts at ${booking.startTime.toLocaleTimeString()}.`,
        type: "Info",
        link: "/dashboard/student/seats",
      });

      booking.reminderSent = true;
      await booking.save();
    } catch (error) {
      console.error("Failed to process seat reminder:", booking._id?.toString(), error.message);
    }
  }
};

const runSeatAutoReleaseCycle = async () => {
  const now = new Date();
  const expiredBookings = await SeatBooking.find({
    status: "Reserved",
    $or: [{ checkInDeadline: { $lt: now } }, { endTime: { $lt: now } }],
  }).populate("seat", "code");

  for (const booking of expiredBookings) {
    try {
      booking.status = "AutoReleased";
      booking.releasedAt = now;
      await booking.save();

      await createNotification({
        user: booking.user,
        title: "Seat auto-released",
        message: `Your booking for seat ${booking.seat?.code || ""} was auto-released due to missed check-in.`,
        type: "Warning",
        link: "/dashboard/student/seats",
      });
    } catch (error) {
      console.error("Failed to process seat auto-release:", booking._id?.toString(), error.message);
    }
  }
};

const startSeatAutoReleaseJob = () => {
  const reminderIntervalMs = 15 * 1000;
  const autoReleaseIntervalMs = 2 * 60 * 1000;
  runSeatReminderCycle().catch((error) => console.error("Initial seat reminder cycle failed:", error.message));
  runSeatAutoReleaseCycle().catch((error) => console.error("Initial seat auto-release cycle failed:", error.message));

  setInterval(() => {
    runSeatReminderCycle().catch((error) => console.error("Seat reminder cycle failed:", error.message));
  }, reminderIntervalMs);

  setInterval(() => {
    runSeatAutoReleaseCycle().catch((error) => console.error("Seat auto-release cycle failed:", error.message));
  }, autoReleaseIntervalMs);
};

module.exports = {
  startSeatAutoReleaseJob,
};
