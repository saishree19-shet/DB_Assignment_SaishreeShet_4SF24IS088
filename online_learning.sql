CREATE TABLE Student (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Instructor (
    instructor_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    instructor_id INTEGER,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Module (
    module_id INTEGER PRIMARY KEY,
    course_id INTEGER,
    title TEXT,
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Lesson (
    lesson_id INTEGER PRIMARY KEY,
    module_id INTEGER,
    title TEXT,
    video_url TEXT,
    FOREIGN KEY (module_id) REFERENCES Module(module_id)
);

CREATE TABLE Enrollment (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Progress (
    progress_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    lesson_id INTEGER,
    status TEXT CHECK(status IN ('completed','in-progress')),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (lesson_id) REFERENCES Lesson(lesson_id)
);

CREATE TABLE Review (
    review_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,
    rating INTEGER CHECK(rating BETWEEN 1 AND 5),
    comment TEXT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Tag (
    tag_id INTEGER PRIMARY KEY,
    tag_name TEXT UNIQUE
);

CREATE TABLE Course_Tag (
    course_id INTEGER,
    tag_id INTEGER,
    PRIMARY KEY (course_id, tag_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (tag_id) REFERENCES Tag(tag_id)
);

INSERT INTO Student VALUES 
(1,'Aarav S','aarav@sahyadri.edu.in',CURRENT_TIMESTAMP),
(2,'Diya M','diya@sahyadri.edu.in',CURRENT_TIMESTAMP),
(3,'Rohan K','rohan@sahyadri.edu.in',CURRENT_TIMESTAMP),
(4,'Sneha P','sneha@sahyadri.edu.in',CURRENT_TIMESTAMP),
(5,'Kiran R','kiran@sahyadri.edu.in',CURRENT_TIMESTAMP),
(6,'Meera N','meera@sahyadri.edu.in',CURRENT_TIMESTAMP),
(7,'Aditya V','aditya@sahyadri.edu.in',CURRENT_TIMESTAMP),
(8,'Pooja S','pooja@sahyadri.edu.in',CURRENT_TIMESTAMP),
(9,'Rahul T','rahul@sahyadri.edu.in',CURRENT_TIMESTAMP),
(10,'Nisha D','nisha@sahyadri.edu.in',CURRENT_TIMESTAMP);

INSERT INTO Instructor VALUES 
(1,'Dr. Ramesh','ramesh@sahyadri.edu.in'),
(2,'Prof. Kavya','kavya@sahyadri.edu.in');

INSERT INTO Course VALUES 
(1,'Advanced Graph Theory','Graph algorithms',1),
(2,'Design and Analysis of Algorithms','Algorithm design',1),
(3,'Embedded Systems','Microcontrollers',2),
(4,'Software Development and Projects','Development lifecycle',2),
(5,'Operating Systems','Processes and memory',1),
(6,'MERN Stack Development','Full stack web',2),
(7,'JavaScript Programming','JS basics',2),
(8,'Universal Human Values','Ethics',1),
(9,'Biology for Engineers','Biology basics',1);

INSERT INTO Module VALUES 
(1,1,'Graph Basics'),
(2,2,'Sorting'),
(3,3,'Microcontrollers'),
(4,4,'SDLC'),
(5,5,'Memory'),
(6,6,'MERN'),
(7,7,'JS Basics'),
(8,8,'Ethics'),
(9,9,'Cells');

INSERT INTO Lesson VALUES 
(1,1,'Intro Graph','l1'),
(2,2,'Merge Sort','l2'),
(3,3,'Arduino','l3'),
(4,4,'SDLC Intro','l4'),
(5,5,'Paging','l5'),
(6,6,'React','l6'),
(7,7,'Variables','l7'),
(8,8,'Values','l8'),
(9,9,'Cells','l9');

INSERT INTO Enrollment VALUES 
(1,1,1,CURRENT_TIMESTAMP),
(2,2,2,CURRENT_TIMESTAMP),
(3,3,3,CURRENT_TIMESTAMP),
(4,4,4,CURRENT_TIMESTAMP),
(5,5,5,CURRENT_TIMESTAMP),
(6,6,6,CURRENT_TIMESTAMP),
(7,7,7,CURRENT_TIMESTAMP),
(8,8,8,CURRENT_TIMESTAMP),
(9,9,9,CURRENT_TIMESTAMP),
(10,10,1,CURRENT_TIMESTAMP);

INSERT INTO Progress VALUES 
(1,1,1,'completed'),
(2,2,2,'completed'),
(3,3,3,'in-progress'),
(4,4,4,'completed'),
(5,5,5,'in-progress');

INSERT INTO Review VALUES 
(1,1,1,5,'Very useful'),
(2,2,2,4,'Good'),
(3,3,3,5,'Excellent'),
(4,4,4,4,'Nice'),
(5,5,5,5,'Well explained');

INSERT INTO Tag VALUES 
(1,'Algorithms'),
(2,'Systems'),
(3,'Web Dev');

INSERT INTO Course_Tag VALUES 
(1,1),(2,1),(3,2),(6,3),(5,2);

SELECT s.name, c.title
FROM Student s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id;

SELECT student_id, COUNT(*) 
FROM Progress
WHERE status='completed'
GROUP BY student_id;

SELECT course_id, AVG(rating)
FROM Review
GROUP BY course_id;

SELECT c.title
FROM Course c
JOIN Course_Tag ct ON c.course_id=ct.course_id
JOIN Tag t ON ct.tag_id=t.tag_id
WHERE t.tag_name='Algorithms';


SELECT i.name, c.title
FROM Instructor i
JOIN Course c ON i.instructor_id=c.instructor_id;

