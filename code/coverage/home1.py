
learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]

def search_learner(learners, learner_id):

    for learner in learners:
        if learner["id"] == learner_id:
            return learner

    return None


print(search_learner(learners, 103))
print(search_learner(learners, 105))