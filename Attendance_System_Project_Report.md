# Attendance System Project Report

## Table of Contents
1. Introduction
2. Tools & Technology Used (Front End, Back End)
3. Data Dictionary (Details of Tables)
4. UML Diagrams (Flow Chart, Class Diagram, Use Case Diagram, E-R Diagram)
5. Code (Also Include GitHub Repo Link and Git Log)
6. Manual (Add Screenshots with Description)
7. Conclusion & Future Work
8. References.

## 1. Introduction
### 1.1 Project Title
SmartAttend: QR-Based Attendance Management System

### 1.2 Project Overview
SmartAttend is a web-based attendance management application developed for colleges to simplify and secure classroom attendance. Instead of manual roll calling, faculty generate a live QR code for each lecture session, and students scan the QR code to mark attendance.

The system supports two roles:
- Student: Register, complete profile, scan QR, and view subject-wise attendance percentage.
- Faculty: Register, complete profile, create lecture sessions, and generate QR codes.

### 1.3 Problem Statement
Traditional attendance methods are time-consuming, prone to errors, and difficult to track over long periods. Manual attendance sheets also make reporting and analytics difficult.

### 1.4 Proposed Solution
SmartAttend solves this problem by:
- Generating a unique session code for each class.
- Creating a time-sensitive QR payload (`sessionCode|timestamp`) refreshed every 10 seconds.
- Allowing students to mark attendance only for valid active sessions.
- Storing attendance in a relational database and generating subject-wise percentages for dashboards.

### 1.5 Objectives
- Automate classroom attendance process.
- Reduce faculty effort and classroom time overhead.
- Provide transparent attendance visibility to students.
- Maintain attendance records in a structured database.

## 2. Tools & Technology Used (Front End, Back End)
### 2.1 Front End
- JSP (Java Server Pages): UI pages for login, dashboard, registration, profile completion, and attendance marking.
- HTML5, CSS3: Responsive layout and styling.
- JavaScript (Vanilla JS): Session creation, QR refresh, attendance marking API calls.
- JSTL Core Tags (`jakarta.tags.core`): Dynamic rendering in JSP pages.
- html5-qrcode library: Camera-based QR scanning on student side.

### 2.2 Back End
- Java (Servlets, DAO, Model architecture).
- Jakarta Servlet API (Web profile).
- Apache Tomcat (Servlet container).
- JDBC for database operations.
- MySQL database (`attendance_system`).

### 2.3 Development Environment
- IDE: Apache NetBeans project structure (`nbproject`, `build.xml`).
- Build Tool: Apache Ant.
- Version Control: Git.

### 2.4 Architecture Pattern
The project follows a layered architecture:
- Presentation Layer: JSP pages.
- Controller Layer: Servlets in `src/java/com`.
- Data Access Layer: DAOs in `src/java/dao`.
- Model Layer: POJOs in `src/java/model`.
- Utility Layer: Database and QR utility classes in `src/java/utils`.

## 3. Data Dictionary (Details of Tables)
Note: Table definitions below are derived from SQL usage in DAO classes and model mappings.

### 3.1 `users`
Purpose: Stores login credentials and role information.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| user_id | INT AUTO_INCREMENT | PK | Unique user id |
| email | VARCHAR(120) | UNIQUE | User login email |
| password | VARCHAR(255) | - | User password |
| role | ENUM('STUDENT','FACULTY') | - | Role-based access |

### 3.2 `students`
Purpose: Stores student profile data linked to `users`.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| student_id | INT AUTO_INCREMENT | PK | Unique student id |
| user_id | INT | FK -> users.user_id | Linked user account |
| full_name | VARCHAR(120) | - | Student full name |
| roll_number | VARCHAR(30) | - | College roll number |
| enrollment_number | VARCHAR(30) | - | Enrollment number |
| dept_name | VARCHAR(20) | - | Department name/code |
| semester | INT | - | Semester number |
| section | VARCHAR(10) | - | Class section |

### 3.3 `faculty`
Purpose: Stores faculty profile data linked to `users`.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| faculty_id | INT AUTO_INCREMENT | PK | Unique faculty id |
| user_id | INT | FK -> users.user_id | Linked user account |
| full_name | VARCHAR(120) | - | Faculty full name |
| dept_name | VARCHAR(20) | - | Department name/code |
| abr | VARCHAR(10) | - | Faculty abbreviation |

### 3.4 `subjects`
Purpose: Master subject details.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| subject_id | INT AUTO_INCREMENT | PK | Unique subject id |
| subject_name | VARCHAR(120) | - | Subject title |
| dept_name | VARCHAR(20) | - | Department |
| semester | INT | - | Semester |

### 3.5 `faculty_subjects`
Purpose: Mapping between faculty and subjects.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| faculty_subject_id | INT AUTO_INCREMENT | PK | Mapping id |
| faculty_id | INT | FK -> faculty.faculty_id | Assigned faculty |
| subject_id | INT | FK -> subjects.subject_id | Assigned subject |

### 3.6 `sessions`
Purpose: Stores each lecture session created by faculty.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| session_id | INT AUTO_INCREMENT | PK | Unique session id |
| faculty_subject_id | INT | FK -> faculty_subjects.faculty_subject_id | Subject-faculty mapping |
| topic | VARCHAR(255) | - | Lecture topic |
| session_code | VARCHAR(50) | UNIQUE | Session identifier (e.g., `SES...`) |
| created_at | TIMESTAMP | - | Session creation time |

### 3.7 `attendance`
Purpose: Stores attendance row per student per session.

| Column Name | Type (Suggested) | Key | Description |
|---|---|---|---|
| attendance_id | INT AUTO_INCREMENT | PK | Unique attendance id |
| session_id | INT | FK -> sessions.session_id | Session reference |
| student_id | INT | FK -> students.student_id | Student reference |
| status | VARCHAR(20) DEFAULT 'ABSENT' | - | Attendance status |
| ip_address | VARCHAR(45) | - | Client IP while marking attendance |
| marked_at | TIMESTAMP | - | Time when marked present |

## 4. UML Diagrams (Flow Chart, Class Diagram, Use Case Diagram, E-R Diagram)
The following diagram definitions can be directly used in Mermaid-compatible tools.

### 4.1 Flow Chart
```mermaid
flowchart TD
    A[Start] --> B[User opens SmartAttend]
    B --> C{Register/Login?}
    C -->|Register| D[Create account in users]
    D --> E[Login]
    C -->|Login| E

    E --> F{Role check}
    F -->|Student| G{Student profile exists?}
    G -->|No| H[Complete student profile]
    H --> I[Student Dashboard]
    G -->|Yes| I

    F -->|Faculty| J{Faculty profile exists?}
    J -->|No| K[Complete faculty profile]
    K --> L[Faculty Dashboard]
    J -->|Yes| L

    L --> M[Create Session]
    M --> N[Generate session code]
    N --> O[Populate attendance rows for eligible students]
    O --> P[Generate QR data: sessionCode|timestamp]

    I --> Q[Open scanner]
    Q --> R[Scan QR]
    R --> S{QR valid and not expired?}
    S -->|No| T[Show error]
    S -->|Yes| U{Already marked?}
    U -->|Yes| V[Show already marked]
    U -->|No| W[Mark attendance PRESENT]
    W --> X[Update dashboard percentage]
    X --> Y[End]
```

### 4.2 Use Case Diagram
```mermaid
flowchart LR
    Student((Student))
    Faculty((Faculty))
    System[[SmartAttend System]]

    Student --> UC1[Register]
    Student --> UC2[Login]
    Student --> UC3[Complete Profile]
    Student --> UC4[Scan QR]
    Student --> UC5[View Attendance Summary]

    Faculty --> UC6[Register]
    Faculty --> UC7[Login]
    Faculty --> UC8[Complete Profile]
    Faculty --> UC9[Create Session]
    Faculty --> UC10[Generate QR]

    UC1 --> System
    UC2 --> System
    UC3 --> System
    UC4 --> System
    UC5 --> System
    UC6 --> System
    UC7 --> System
    UC8 --> System
    UC9 --> System
    UC10 --> System
```

### 4.3 Class Diagram (Conceptual)
```mermaid
classDiagram
    class User {
      +int userId
      +String email
      +String password
      +String role
    }

    class Student {
      +int studentId
      +int userId
      +String fullName
      +String rollNo
      +String enrollmentNo
      +String deptName
      +int sem
      +String section
    }

    class Faculty {
      +int facultyId
      +int userId
      +String fullName
      +String deptName
      +String abbreviation
    }

    class Sessions {
      +int sessionId
      +int facultySubjectId
      +String topic
      +String sessionCode
    }

    class Attendance {
      +int attendanceId
      +int sessionId
      +int studentId
      +String ip
      +String timeStamps
    }

    class SubjectAttendance {
      +String subjectName
      +int totalLectures
      +int presentCount
      +double percentage
    }

    class UserDAO
    class StudentDAO
    class FacultyDAO
    class SessionDAO
    class AttendanceDAO

    User "1" --> "0..1" Student : profile
    User "1" --> "0..1" Faculty : profile
    Student "1" --> "many" Attendance : marks
    Sessions "1" --> "many" Attendance : contains

    UserDAO ..> User
    StudentDAO ..> Student
    FacultyDAO ..> Faculty
    SessionDAO ..> Sessions
    AttendanceDAO ..> Attendance
    AttendanceDAO ..> SubjectAttendance
```

### 4.4 E-R Diagram (Database)
```mermaid
erDiagram
    USERS ||--o| STUDENTS : has
    USERS ||--o| FACULTY : has
    FACULTY ||--o{ FACULTY_SUBJECTS : teaches
    SUBJECTS ||--o{ FACULTY_SUBJECTS : mapped_to
    FACULTY_SUBJECTS ||--o{ SESSIONS : schedules
    SESSIONS ||--o{ ATTENDANCE : records
    STUDENTS ||--o{ ATTENDANCE : marked_for

    USERS {
      int user_id PK
      string email
      string password
      string role
    }

    STUDENTS {
      int student_id PK
      int user_id FK
      string full_name
      string roll_number
      string enrollment_number
      string dept_name
      int semester
      string section
    }

    FACULTY {
      int faculty_id PK
      int user_id FK
      string full_name
      string dept_name
      string abr
    }

    SUBJECTS {
      int subject_id PK
      string subject_name
      string dept_name
      int semester
    }

    FACULTY_SUBJECTS {
      int faculty_subject_id PK
      int faculty_id FK
      int subject_id FK
    }

    SESSIONS {
      int session_id PK
      int faculty_subject_id FK
      string topic
      string session_code
      datetime created_at
    }

    ATTENDANCE {
      int attendance_id PK
      int session_id FK
      int student_id FK
      string status
      string ip_address
      datetime marked_at
    }
```

## 5. Code (Also Include GitHub Repo Link and Git Log)
### 5.1 GitHub Repository Link
- Repository URL: `[PASTE YOUR GITHUB REPO LINK HERE]`

### 5.2 Git Log (Recent Commits)
Paste output of:
```bash
git log --oneline -n 10
```

Suggested format in report:
```text
<commit_hash_1> <commit_message_1>
<commit_hash_2> <commit_message_2>
...
```

### 5.3 Module-Wise Code Description
#### Authentication and Role Routing
- `UserRegistration` servlet creates user accounts in `users` table.
- `Login` servlet authenticates users and redirects according to role:
  - Student -> `StudentDashboard.jsp` or `CompleteStudentProfile.jsp`.
  - Faculty -> `FacultyDashboard.jsp` or `CompleteFacultytProfile.jsp`.

#### Profile Management
- `CompleteStudentProfileServlet` inserts data in `students`.
- `CompleteFacultytProfileServlet` inserts data in `faculty`.

#### Session and QR Workflow
- `CreateSessionServlet`:
  - Creates a new session in `sessions`.
  - Calls attendance pre-population for all matching students.
  - Returns JSON with generated `sessionCode`.
- `CreateQRCode` utility servlet:
  - Builds QR payload as `sessionCode|timestamp`.
  - Used by frontend every 10 seconds.

#### Attendance Marking
- `MarkAttendance` servlet:
  - Reads scanned QR payload.
  - Validates QR freshness (10-second validity).
  - Prevents duplicate attendance marking.
  - Marks attendance as `PRESENT` with IP and timestamp.

#### Dashboard and Reporting
- `StudentDashboard` + `AttendanceDAO.getSubjectWiseAttendance()`:
  - Computes total lectures, present count, and percentage per subject.

### 5.4 Important Source Files
- `src/java/com/Login.java`
- `src/java/com/UserRegistration.java`
- `src/java/com/CreateSessionServlet.java`
- `src/java/com/MarkAttendance.java`
- `src/java/com/StudentDashboard.java`
- `src/java/dao/UserDAO.java`
- `src/java/dao/StudentDAO.java`
- `src/java/dao/FacultyDAO.java`
- `src/java/dao/SessionDAO.java`
- `src/java/dao/AttendanceDAO.java`
- `src/java/utils/DBConnection.java`
- `web/*.jsp`

## 6. Manual (Add Screenshots with Description)
Note: Add actual screenshots from your running project at the marked places.

### 6.1 Home Page
Description:
- Entry page of SmartAttend with options to Sign In or Create Account.

Screenshot:
- `[Insert Screenshot 1: Home Page (index.html)]`

### 6.2 User Registration
Description:
- User registers with email, password, and role (Student/Faculty).

Screenshot:
- `[Insert Screenshot 2: User Registration Page]`

### 6.3 Login Page
Description:
- User logs in using credentials.
- Invalid login shows error message.

Screenshot:
- `[Insert Screenshot 3: Login Page]`

### 6.4 Student Profile Completion
Description:
- Student enters full name, roll number, enrollment, department, semester, and section.

Screenshot:
- `[Insert Screenshot 4: Complete Student Profile]`

### 6.5 Faculty Profile Completion
Description:
- Faculty enters full name, abbreviation, and department.

Screenshot:
- `[Insert Screenshot 5: Complete Faculty Profile]`

### 6.6 Faculty Dashboard
Description:
- Faculty dashboard provides quick action to create a session.

Screenshot:
- `[Insert Screenshot 6: Faculty Dashboard]`

### 6.7 Create Session and QR Generation
Description:
- Faculty selects subject and topic, then creates session.
- QR code is displayed and auto-refreshed every 10 seconds.

Screenshot:
- `[Insert Screenshot 7: Create Session Form]`
- `[Insert Screenshot 8: Live QR Code Display]`

### 6.8 Student Dashboard
Description:
- Student can view subject-wise attendance summary and percentage.

Screenshot:
- `[Insert Screenshot 9: Student Dashboard]`

### 6.9 Mark Attendance (QR Scan)
Description:
- Student opens scanner page, starts camera, scans QR, and attendance is marked.

Screenshot:
- `[Insert Screenshot 10: QR Scanner Page]`
- `[Insert Screenshot 11: Attendance Marked Alert]`

## 7. Conclusion & Future Work
### 7.1 Conclusion
SmartAttend successfully digitizes classroom attendance through QR-based session management. The system minimizes manual effort, avoids proxy marking through time-sensitive QR data, and provides transparent attendance tracking for students.

The modular architecture (Servlet + DAO + Model + JSP) makes the system understandable and maintainable for academic and small institutional use.

### 7.2 Future Work
- Add admin panel for managing departments, subjects, and timetable.
- Add OTP/email verification and secure password hashing.
- Add geofencing and device fingerprint checks for stronger anti-proxy security.
- Add downloadable PDF/Excel attendance reports.
- Add analytics charts (weekly/monthly trend, low-attendance alerts).
- Integrate push notifications for low attendance warnings.
- Deploy on cloud with HTTPS and centralized backup.

## 8. References
- Jakarta Servlet API Documentation: https://jakarta.ee/specifications/servlet/
- JSTL (Jakarta Standard Tag Library): https://jakarta.ee/specifications/tags/
- MySQL Documentation: https://dev.mysql.com/doc/
- JDBC API Documentation (Oracle): https://docs.oracle.com/javase/8/docs/technotes/guides/jdbc/
- html5-qrcode library: https://github.com/mebjas/html5-qrcode
- QR generation API used in project: https://goqr.me/api/
- Apache Tomcat Documentation: https://tomcat.apache.org/
