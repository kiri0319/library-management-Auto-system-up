require("dotenv").config();
const mongoose = require("mongoose");
const User = require("./src/models/User");
const Book = require("./src/models/Book");
const Borrow = require("./src/models/Borrow");

const run = async () => {
  await mongoose.connect(process.env.MONGODB_URI);

  const student = await User.findOne({ role: "Student" });
  const librarian = await User.findOne({ role: "Librarian" });
  const book = await Book.findOne({ availableCopies: { $gt: 0 } });

  if (!student || !librarian || !book) {
    throw new Error("Missing required user/book data to trigger reminder.");
  }

  const dueDate = new Date(Date.now() + 24 * 60 * 60 * 1000 + 15 * 60 * 1000);
  const borrow = await Borrow.create({
    user: student._id,
    book: book._id,
    issuedBy: librarian._id,
    borrowDate: new Date(),
    dueDate,
    status: "Active",
    reminderSent: false,
    fineAccrued: 0,
  });

  console.log(JSON.stringify({ borrowId: borrow._id, studentEmail: student.email, dueDate }, null, 2));
  await mongoose.disconnect();
};

run().catch(async (error) => {
  console.error(error.message);
  try {
    await mongoose.disconnect();
  } catch {}
  process.exit(1);
});
