
# Training Management System

learners = {
    101: {
        "name": "Arun",
        "email": "arun@gmail.com"
    },
    102: {
        "name": "Priya",
        "email": "priya@gmail.com"
    },
    103: {
        "name": "Kumar",
        "email": "kumar@gmail.com"
    }
}

courses = {
    1: "Python Basics",
    2: "Advanced Python",
    3: "Machine Learning"
}

trainers = {
    201: "Ravi",
    202: "Divya"
}

batches = {
    301: {
        "course_id": 1,
        "trainer_id": 201
    },
    302: {
        "course_id": 2,
        "trainer_id": 202
    }
}

enrollments = [
    {"learner_id": 101, "batch_id": 301},
    {"learner_id": 102, "batch_id": 301},
    {"learner_id": 103, "batch_id": 302}
]

attendance = [
    {"learner_id": 101, "status": "Present"},
    {"learner_id": 102, "status": "Absent"}
]

assessment_scores = {
    101: 85,
    102: 75,
    103: 90
}

print("TMS Learners:", learners)
print("TMS Courses:", courses)
print("TMS Trainers:", trainers)
print("TMS Batches:", batches)
print("Enrollments:", enrollments)
print("Attendance:", attendance)
print("Assessment Scores:", assessment_scores)
