# Infra3 Project

## Overview
The Infra3 project is a Spring Boot application that demonstrates the use of Spring MVC, JPA, and Spring Security. It provides a simple web interface for managing products and users, with features for creating, editing, viewing, and listing these entities. The application uses an in-memory database for storage and is structured for a Gradle build system.

## Features
- **Spring MVC**: Handles web requests and responses.
- **JPA**: Manages data persistence with entities for products and users.
- **Spring Security**: Provides authentication and authorization features.
- **In-memory Database**: Uses an in-memory database for quick setup and testing.
- **Gradle Build System**: Structured for easy dependency management and build processes.

## Project Structure
```
infra3-project
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── infra3
│   │   │           └── backend
│   │   │               ├── DemoApplication.java
│   │   │               ├── config
│   │   │               │   ├── SecurityConfig.java
│   │   │               │   └── WebConfig.java
│   │   │               ├── controller
│   │   │               │   ├── AuthController.java
│   │   │               │   ├── HomeController.java
│   │   │               │   ├── ProductController.java
│   │   │               │   └── UserController.java
│   │   │               ├── model
│   │   │               │   ├── Product.java
│   │   │               │   └── User.java
│   │   │               ├── repository
│   │   │               │   ├── ProductRepository.java
│   │   │               │   └── UserRepository.java
│   │   │               └── service
│   │   │                   ├── ProductService.java
│   │   │                   └── UserService.java
│   │   └── resources
│   │       ├── application.properties
│   │       ├── static
│   │       │   ├── css
│   │       │   │   └── main.css
│   │       │   └── js
│   │       │       └── main.js
│   │       └── templates
│   │           ├── auth
│   │           │   └── login.html
│   │           ├── error.html
│   │           ├── home.html
│   │           ├── products
│   │           │   ├── create.html
│   │           │   ├── edit.html
│   │           │   ├── list.html
│   │           │   └── view.html
│   │           └── users
│   │               ├── create.html
│   │               ├── edit.html
│   │               ├── list.html
│   │               └── view.html
│   └── test
│       └── java
│           └── com
│               └── infra3
│                   └── backend
│                       ├── DemoApplicationTests.java
│                       ├── controller
│                       │   ├── ProductControllerTests.java
│                       │   └── UserControllerTests.java
│                       └── service
│                           ├── ProductServiceTests.java
│                           └── UserServiceTests.java
├── build.gradle
├── settings.gradle
└── README.md
```

## Getting Started
1. Clone the repository.
2. Navigate to the project directory.
3. Build the project using Gradle: `./gradlew build`.
4. Run the application: `./gradlew bootRun`.
5. Access the application at `http://localhost:8080`.

## Dependencies
- Spring Boot
- Spring MVC
- Spring Data JPA
- Spring Security
- H2 Database (for in-memory storage)

## License
This project is licensed under the MIT License.