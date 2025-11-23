# Broadcast Backend

This is the backend for the Broadcast Management System.  
Currently, it includes basic **user authentication** (signup and login) functionality.

---

## Technologies Used

- Ruby / Ruby on Rails 
- Database (SQLite)
- JSON APIs for communication with the frontend

---

## Features

### 1. Signup
- Endpoint: `/signup` (example)
- Registers a new user
- Requires:
  - `name`
  - `email`
  - `password`
  - `password_confirmation`
- Returns success message or validation errors

### 2. Login
- Endpoint: `/login` (example)
- Authenticates an existing user
- Requires:
  - `email`
  - `password`
- Returns:
  - Authentication token (if using JWT or session)
  - User info

---

## Setup Instructions

1. Clone the repository:

```bash
git clone https://github.com/YourUsername/broadcast-backend.git
````

2. Navigate to the project folder:

```bash
cd broadcast-backend
```

3. Install dependencies:

```bash
bundle install
```

4. Set up the database:

```bash
rails db:create
rails db:migrate
```

5. Start the server:

```bash
rails server
```

6. The backend will run at `http://localhost:3000` by default.

---

## Notes

* Exclude sensitive files like `log/`, `tmp/`, and `vendor/bundle` from version control.
* Use `.gitignore` to manage ignored files.
* Currently, only login and signup endpoints are implemented. Other broadcast features will be added later.

---