# Project Aether

## Overview

Project Aether is a Flutter and Firebase-based real-time MMORPG event management system. The application simulates a live game event environment where players can view a World Boss countdown timer, join a raid with limited slots, and communicate through a real-time chat system.

## Features

### World Boss Countdown

* Live countdown timer for a World Boss event.
* Updates every 100 milliseconds.
* Provides real-time event tracking.

### Raid Signup System

* Limited to 15 players.
* Uses Firebase Firestore transactions.
* Prevents race conditions during concurrent join requests.
* Ensures only 15 users can successfully join.

### Real-Time Chat

* Instant message updates using Firestore streams.
* Allows players to communicate during events.
* Displays the latest messages in real time.

## Technologies Used

* Flutter
* Dart
* Firebase Core
* Cloud Firestore
* Firestore Transactions
* StreamBuilder

## Firestore Database Structure

### Events Collection

events
└── dragon_raid
├── slots_filled : 0
└── max_slots : 15

### Chat Collection

chat
└── auto-generated documents

Each chat document contains:

* message
* createdAt

## Concurrency Strategy

The raid registration system uses Firestore transactions to guarantee atomic updates. When multiple users attempt to join simultaneously, Firestore automatically retries conflicting transactions and ensures that only the allowed number of users can successfully register.

## Firebase Cost Optimization Strategy

If 10,000 players are chatting simultaneously, I would avoid listening to the entire chat collection. Instead, I would query only the most recent messages using pagination and query limits. Additional messages would be loaded only when requested by the user. This approach minimizes Firestore read operations, improves scalability, and helps control database costs while maintaining real-time functionality.

## Running the Project

1. Clone the repository.
2. Run:

flutter pub get

3. Configure Firebase:

flutterfire configure

4. Run the application:

flutter run

## Testing

Run all tests:

flutter test

Run the architecture checker:

dart aether_linter.dart

This generates:

ARCHITECTURE_REPORT.md

