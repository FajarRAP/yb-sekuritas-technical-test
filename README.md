# YB News App - Front End Take Home Assignment

A mobile news application built with Flutter, demonstrating Clean Architecture, BLoC state management, and responsive UI implementation.

## ⚠️ Important Disclaimers & Testing Guide

This project focuses on **Front-End implementation**. As permitted in the assignment guidelines, the backend is simulated using Local JSON and Mock Logic. Please review the following scenarios for testing purposes:

### 1. Authentication (Mocked)

Since there is no real backend server, authentication is handled locally:

- **Login & Register:** You can use **any email and password** to log in or register, provided they meet the input validation requirements (e.g., valid email format, password complexity).
- **Data Persistence:** User session is not persisted permanently across app restarts in this demo version, but state management handles the session during runtime.

### 2. OTP Verification (Hardcoded)

The OTP feature is simulated with hardcoded logic to demonstrate state handling:

- **Positive Case (Success):** Please input **`AB12cd34`**. This will trigger the success state and navigate to the Home Page.
- **Negative Case (Failure):** Any other input will trigger the "Invalid OTP" error state.
- **Expiration:** OTP expiration timer is visual only; the hardcoded valid OTP does not actually expire in the background logic for this demo.

### 3. Connection Status & Reconnecting

The app handles network connectivity changes in real-time.

- **Visual Indicator:** A divider line at the **bottom of the screen** indicates the status:
  - 🟢 **Green:** Online / Connected.
  - 🔴 **Red:** Offline / No Internet Connection.
- The app automatically attempts to reconnect and update the UI when the connection is restored.

### 4. Single Device Login Handling

The requirement "One user cannot login on two devices simultaneously" is implemented at the **Data Layer**:

- **Implementation:** A `DioInterceptor` is set up to catch specific error codes (simulated 401 Unauthorized) representing a session conflict.
- **Current State:** The interceptor logic exists and functions in the background, but it is currently **not connected to the Presentation Layer** to trigger an automatic force logout/redirect in the UI.

---

## 🛠 Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **Architecture:** Clean Architecture (Domain, Data, Presentation)
- **State Management:** flutter_bloc
- **Networking:** Dio
- **Routing:** go_router
- **Testing:** mocktail (Unit Tests included)

## 🚀 How to Run

Follow these steps to get the project up and running on your local machine:

### Prerequisites

- Flutter SDK (Latest Stable)
- Dart SDK

### Installation

1.  **Clone the repository**

    ```bash
    git clone https://github.com/FajarRAP/yb-sekuritas-technical-test.git
    cd yb-sekuritas-technical-test
    ```

2.  **Install dependencies**

    ```bash
    flutter pub get
    ```

3.  **Run Code Generation (Optional/If needed)**
    If you see errors related to generated files (freezed/json_serializable):

    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the App**
    ```bash
    flutter run
    ```

---

## 📂 Project Structure

```text
lib/
├── core/           # Core functionality (Error handling, Utils, Constants)
├── features/       # Feature-based folders (Auth, News)
│   ├── data/       # Data sources, Models, Repositories Implementation
│   ├── domain/     # Entities, Usecases, Repository Interfaces
│   └── presentation/ # BLoC, Pages, Widgets
├── main.dart       # Entry point
└── ...
```
