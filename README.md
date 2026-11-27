TSMS – Teacher and Staff Management System
SYSTEM DOCUMENTATION
1. Overview
The Teacher and Staff Management System (TSMS) is designed to help schools manage teacher and staff information,
 as well as related administrative activities, through a centralized digital platform.
The system provides role-based access, allowing users to sign in and access features according to their assigned responsibilities.
The mobile application is developed using Expo and React Native. It displays the TSMS web interface through a WebView.
 The web interface communicates with a Node.js backend API, which handles system operations and stores information in a MySQL database.
3. Users and System Features
TSMS supports different categories of users, each with specific permissions and responsibilities.
2.1 Supported User Roles
The system supports the following roles:
1.	Administrator
2.	Head Teacher
3.	Deputy Head Teacher
4.	Teacher
5.	Human Resource Officer
6.	School Secretary
7.	Accountant
8.	Cook
9.	Store Keeper
Each user can access system features according to their assigned role and permissions.
2.2 Main System Features
The system provides the following management features:
•	Staff Management: Registration and management of staff information and next-of-kin records.
•	Department Management: Creation and management of school departments.
•	Attendance Management: Recording and monitoring staff attendance.
•	Leave Management: Managing staff leave applications and records.
•	Salary and Allowance Management: Managing staff salaries and allowances.
•	Professional Records: Maintaining staff qualifications and professional information.
•	Performance Management: Recording and monitoring staff performance.
•	Academic Management: Managing classes, subjects, and academic terms.
•	Staff Allocation: Assigning teachers and staff to their respective duties.
•	Account Management: Managing user accounts, roles, and permissions.
•	Audit Records: Maintaining records of important system activities for accountability.
3. System Architecture and Communication Flow
The TSMS application uses a layered architecture in which the mobile application, web interface, backend API,
and MySQL database work together to provide system functionality.
3.1 Communication Process
The system operates through the following steps:
Step 1: Application Initialization
index.js registers the Expo application and provides the safe-area context required for the mobile interface.
Step 2: Mobile Application Connection
App.js identifies the computer's Local Area Network (LAN) host and opens the TSMS web interface through a React Native WebView using port 5176.
Step 3: Web Interface and User Authentication
web/src/main.jsx renders the login page and user dashboards. When a user logs in, the interface sends the username and password to the backend endpoint:
/api/auth/login
The returned session information is stored in browser storage.
Step 4: API Communication and Authorization
For subsequent requests, the web interface sends the session token to the backend. The server.js file receives requests, validates input, and applies authentication and role-based permissions to protected routes.
Step 5: Feature-Specific Processing
The route files located in backend/src/routes/ handle requests for different system modules, including:
•	Staff management
•	Attendance
•	Leave management
•	Salaries
•	Staff allocations
Step 6: Database Connection and Processing
The file backend/src/db.js establishes a MySQL connection pool using configuration settings stored in backend/.env.
The backend processes database requests and returns the results to the web interface.
Step 7: Displaying Results
The web interface receives the backend response, updates the displayed information, and presents
 the results to the user through the mobile WebView.
3.2 Overall Communication Architecture
Expo Mobile Application
React Native
React Native WebView
Displays the TSMS web interface
React Web Interface
Login, dashboards and user interaction
Node.js Backend API
Authentication, permissions and business logic
MySQL Database
Data storage and retrieval
Requests travel down the architecture, while responses return to the user interface.
In summary, the communication flow is:
Expo App → WebView → React Web Interface → Node.js API → MySQL
The response follows the reverse path back to the user interface.
5. Repository Contents and Testing
4.1 Repository Contents
The repository contains the mobile application source code and a synthetic database snapshot located at:
database/tsms-data.sql
However, the web interface source code and backend source code are not included in this repository.
Therefore, cloning this repository alone is not sufficient to run the complete TSMS application.
 The web interface, backend API, and a properly configured MySQL database must also be available.
4.2 Local Mobile Application Testing
To test the application on a mobile phone using a local development environment, the following requirements must be met:
1.	The computer and mobile phone must be connected to the same Wi-Fi network.
2.	The TSMS web application must be running on the computer.
3.	The Node.js backend API must be running.
4.	The Expo development server must be running.
5.	The MySQL database must be configured and accessible.
6.	The mobile application must connect to the computer using its correct LAN host address.
Once these requirements are satisfied, the mobile application can display and interact with
 the TSMS web interface through the WebView.
