# TaskFlow

A task management web application built with Ruby on Rails.

TaskFlow helps users organize their daily work, manage priorities, track deadlines, and monitor progress through a clean dashboard.

## Features

### Task Management
- Create, view, edit, and delete tasks.
- Set priorities: High, Medium, and Low.
- Add task descriptions and due dates.
- Mark tasks as completed.
- Track overdue, due-today, and upcoming tasks.

### Dashboard
- Overview of tasks and completion statistics.
- Progress indicators and task breakdown.
- Search tasks by title or description.
- Filter tasks by status.

### User Accounts and Security
- User registration and login.
- Password hashing with BCrypt.
- Password reset functionality.
- Profile management.
- Update email address and password.
- User-specific tasks and data isolation.
- Other active sessions are invalidated after a password change.

### User Interface
- Modern dark-themed dashboard.
- Responsive layout.
- Mobile navigation.
- Form validation and feedback notifications.

## Technology Stack

| Technology | Purpose |
|---|---|
| Ruby 3.4.7 | Programming language |
| Ruby on Rails 8.1.4.1 | Web application framework |
| SQLite3 | Database |
| Active Record | Database interaction |
| HTML and ERB | Views and templates |
| CSS | Styling and responsive layout |
| JavaScript | Frontend interactions |
| Hotwire: Turbo and Stimulus | Interactive user experience |
| Importmap | JavaScript module management |
| Propshaft | Asset pipeline |
| Puma | Web server |
| BCrypt | Password hashing |
| Minitest | Automated testing |

## Getting Started

### Requirements
- Ruby 3.4.7
- Bundler
- SQLite3

### Installation

Clone the repository:

    git clone https://github.com/inQss/moja-aplikacja.git
    cd moja-aplikacja

Install dependencies:

    bundle install

Prepare the database:

    bin/rails db:prepare

Start the application:

    bin/rails server

Open http://localhost:3000 in your browser.

## Running Tests

Run the automated test suite:

    bin/rails test

The current test suite contains 29 tests and 104 assertions.

## Project Structure

- app/models — application data models
- app/controllers — request handling and application logic
- app/views — user interface templates
- app/assets — stylesheets and frontend assets
- config — application configuration and routes
- db — database schema, migrations, and seeds
- test — automated tests

## Development Status

Task management, dashboard functionality, user authentication, profile management, and automated tests are implemented.

Task sorting is a known issue and is planned for a future improvement.

## Repository

GitHub: https://github.com/inQss/moja-aplikacja

## Screenshots

### Dashboard
![TaskFlow Dashboard](docs/screenshots/dashboard.png)

### Tasks
![TaskFlow Tasks](docs/screenshots/tasks.png)

### Login
![TaskFlow Login](docs/screenshots/login.png)
