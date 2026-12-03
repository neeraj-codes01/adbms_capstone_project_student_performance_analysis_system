// Select database
use student_performance;

// Create collection
db.createCollection("student_feedback");

// Insert student feedback
db.student_feedback.insertMany([
    {
        student_id: 1,
        student_name: "Abhishek",
        rating: 5,
        feedback: "Excellent teaching"
    },
    {
        student_id: 2,
        student_name: "Rahul",
        rating: 4,
        feedback: "Good explanation"
    },
    {
        student_id: 3,
        student_name: "Priya",
        rating: 5,
        feedback: "Very helpful classes"
    },
    {
        student_id: 4,
        student_name: "Neha",
        rating: 4,
        feedback: "Good learning experience"
    },
    {
        student_id: 5,
        student_name: "Rohit",
        rating: 3,
        feedback: "Need more practical classes"
    }
]);

// Read feedback
db.student_feedback.find();

// Update feedback
db.student_feedback.updateOne(
    { student_id: 5 },
    { $set: { rating: 4 } }
);

// Display updated feedback
db.student_feedback.find({ student_id: 5 });

// Insert temporary record
db.student_feedback.insertOne({
    student_id: 999,
    feedback: "Test feedback"
});

// Delete temporary record
db.student_feedback.deleteOne({
    student_id: 999
});

// Display final records
db.student_feedback.find();