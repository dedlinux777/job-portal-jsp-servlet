```md
# Job Portal Mini Project – Learning Notes

## Project Overview

This project is a **Job Portal Web Application** built using:

- **Java**
- **JSP**
- **Servlets**
- **JDBC**
- **MySQL**
- **Bootstrap (UI)**

The goal of the project was to understand **core Java Web Development concepts** such as:
- MVC architecture
- Session management
- Authentication & Authorization
- CRUD operations
- DAO pattern
- JSP + JSTL
- Real-world debugging

---

## High-Level Features Implemented

### Authentication & Authorization
- User Registration (Signup)
- User Login
- Role-based access:
  - `admin` → Can post, edit, delete jobs
  - `user` → Can view jobs only
- Session-based authentication

### Job Management (CRUD)
- Add Job (Admin)
- View Jobs (User/Admin)
- Edit Job (Admin)
- Delete Job (Admin)

### UI Features
- Navbar with role-based visibility
- Flash messages (success / error alerts)
- Reusable JSP components (navbar, footer, auth check)

---

## Project Architecture (MVC)

### MVC Breakdown

| Layer | Responsibility |
|-----|---------------|
| Model | Java POJOs (`User`, `Jobs`) |
| View | JSP files (`login.jsp`, `view_jobs.jsp`, etc.) |
| Controller | Servlets (`LoginServlet`, `ViewJobsServlet`, etc.) |
| DAO | Database interaction logic |
| Utility | DB connection handling |

---

## Project Structure

```

Job_Portal/
│
├── src/main/java/
│   └── com/jobportal/
│       ├── controller/
│       │   ├── LoginServlet.java
│       │   ├── SignupServlet.java
│       │   ├── ViewJobsServlet.java
│       │   ├── EditJobServlet.java
│       │   ├── DeleteJobServlet.java
│       │   └── JobPostServlet.java
│       │
│       ├── dao/
│       │   ├── JobDao.java
│       │   ├── JobDaoImpl.java
│       │   ├── UserDao.java
│       │   └── UserDaoImpl.java
│       │
│       ├── model/
│       │   ├── User.java
│       │   └── Jobs.java
│       │
│       └── util/
│           └── DBConnection.java
│
├── src/main/webapp/
│   ├── all_components/
│   │   ├── navbar.jsp
│   │   ├── footer.jsp
│   │   ├── all_css.jsp
│   │   └── auth_check.jsp
│   │
│   ├── index.jsp
│   ├── login.jsp
│   ├── signup.jsp
│   ├── admin.jsp
│   ├── user.jsp
│   ├── post_job.jsp
│   ├── edit_job.jsp
│   └── view_jobs.jsp
│
└── pom.xml

````

---

## Core Concepts Learned (With Real Usage)

### 1. Session Management
- Session is **server-side**
- Persists across requests and redirects
- Used to store:
  ```java
  session.setAttribute("userObj", user);
````

* Session is NOT lost on `sendRedirect`

---

### 2. Authentication vs Authorization

| Concept        | Meaning            | Implementation                            |
| -------------- | ------------------ | ----------------------------------------- |
| Authentication | Is user logged in? | `session.getAttribute("userObj") != null` |
| Authorization  | What user can do   | `user.getRole()`                          |

Mistake learned:

* Initially set `userObj` only for admin → caused auth failures later

---

### 3. Flash Messages (Success / Error Alerts)

**What they are:**

* One-time messages shown after redirect

**Correct Pattern:**

* Servlet → sets message
* JSP → displays AND removes message

```java
// Servlet
session.setAttribute("succMsg", "Job updated successfully!");
```

```jsp
<%
String msg = (String) session.getAttribute("succMsg");
if (msg != null) {
%>
<div class="alert alert-success"><%= msg %></div>
<%
session.removeAttribute("succMsg");
}
%>
```

Mistake learned:

* Not removing messages → messages leaked into other pages

---

### 4. sendRedirect vs forward

| Method           | Behavior                    |
| ---------------- | --------------------------- |
| `sendRedirect()` | New request, URL changes    |
| `forward()`      | Same request, URL unchanged |

Rule learned:

* **Use `forward()` to send data to JSP**
* **Use `redirect()` after POST (PRG pattern)**

---

### 5. DAO Pattern

**Why DAO?**

* Separates DB logic from servlets
* Makes code cleaner and testable

```java
public interface JobDao {
    boolean addJob(Jobs job);
    List<Jobs> getAllJobs();
    Jobs getJobById(String id);
    boolean updateJob(Jobs job);
    boolean deleteJobById(int id);
}
```

Mistake learned:

* Writing DB code directly in JSP/Servlet is bad practice

---

### 6. JSP Implicit Objects

JSP already provides:

* `request`
* `response`
* `session`
* `out`

Mistake learned:

* Redeclaring `HttpSession session` inside JSP caused:

  ```
  Duplicate local variable session
  ```

Fix:

* Use implicit `session` object directly

---

### 7. Reusable JSP Components

Created reusable components:

* `navbar.jsp`
* `footer.jsp`
* `auth_check.jsp`

```jsp
<%@include file="all_components/auth_check.jsp"%>
```

This avoids code duplication and improves maintainability.

---

### 8. Auth Protection in JSP

```jsp
<%
if (session == null || session.getAttribute("userObj") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
```

Mistake learned:

* JSP protection alone is NOT enough
* Servlets must also check auth

---

### 9. HTTP Methods Understanding

| UI Element             | HTTP Method |
| ---------------------- | ----------- |
| `<a href>`             | GET         |
| `<form method="post">` | POST        |

Mistake learned:

* Using `<a href="deleteJob">` with only `doPost()` caused 404

---

### 10. Timestamp Handling

Correct type for JDBC:

```java
java.sql.Timestamp
```

Mistake learned:

* Accidentally used `com.google.protobuf.Timestamp`
* Caused setter mismatch error

---

### 11. SQL & JDBC Best Practices

* Always use `PreparedStatement`
* Close connections in `finally`
* Check affected rows for update/delete

```java
int rows = ps.executeUpdate();
if (rows > 0) success = true;
```

---

## Overall Key Takeaways

* JSP is for **display**, not business logic
* Servlets control flow
* DAO handles DB operations
* Session must be managed carefully
* Bugs teach more than tutorials
* Real projects expose real problems

---

## Next Possible Enhancements

* AuthFilter (centralized auth)
* Password hashing (BCrypt)
* Apply Job feature
* User profile page
* Pagination & search
* Spring MVC / Spring Boot migration

---

## Final Reflection

This project helped me understand:

* How real Java web applications work
* Why architecture matters
* How to debug effectively
* How small mistakes cause big issues
* How session-based systems behave

This is not just a CRUD project, but a **full learning journey** into Java Web Development.

```