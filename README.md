# TSMS - Teacher and Staff Management System

## Overview

TSMS is designed to help a school manage teacher and staff information and related administrative work in one system. Users sign in with role-based access to the features they need.

The mobile app is an Expo and React Native client. It displays the TSMS web interface inside a WebView; the web interface communicates with a Node.js API, which reads and writes data in MySQL.

## Users and features

Supported roles include Administrator, Head Teacher, Deputy Head Teacher, Teacher, Human Resource Officer, School Secretary, Accountant, Cook, and Store Keeper. Available actions depend on a user's role.

The system includes staff and next-of-kin records, departments, attendance, leave, salaries and allowances, professional records, performance, classes, subjects, terms, staff allocations, account management, and audit records.

## Communication flow

1. `index.js` registers the Expo application and provides the safe-area context.
2. `App.js` determines the computer's LAN host and opens the TSMS web interface at port `5176` in a React Native WebView.
3. `web/src/main.jsx` renders the login page and dashboards. On login, it sends the username and password to the backend's `/api/auth/login` endpoint and stores the returned session in browser storage.
4. For later requests, the web interface sends the session token with API requests. The backend's `server.js` receives requests, validates input, and applies authentication and role permissions to protected routes.
5. Feature-specific route files in `backend/src/routes/` handle requests for areas such as staff, attendance, leave, salaries, and allocations.
6. `backend/src/db.js` creates the MySQL connection pool using settings from `backend/.env`. The backend returns results to the web interface, which updates the screen shown in the mobile WebView.

In short:

`Expo app -> WebView -> React web interface -> Node.js API -> MySQL`

The response follows the same path back to the user interface.

## Repository contents and testing

This repository contains the mobile client and a synthetic database snapshot at `database/tsms-data.sql`. The web interface and backend source are not included here, so cloning this repository alone is not enough to run the complete system. Those services and a configured MySQL database must also be available.

For a local phone test, the computer and phone must be on the same Wi-Fi network, and the web app, backend, and Expo development server must be running on the computer.
