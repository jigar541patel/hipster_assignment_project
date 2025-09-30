Hipster Assignment Project

A Flutter app integrating Amazon Chime SDK for creating and joining meetings using Clean Architecture and Riverpod for state management.

Features

Create and join Amazon Chime meetings.

Automatic meeting ID handling (after creating a meeting, the ID auto-fills for joining).

Share meeting ID via Share Plus plugin.

Clean Architecture with Riverpod state management.

Fully modular and maintainable code structure.

Prerequisites

Flutter >= 3.0

Dart >= 3.0

Node.js backend (if using Lambda endpoints for meeting creation)

Amazon Chime SDK account / credentials

SDK Setup / Configuration

Add Amazon Chime Flutter SDK:

dependencies:
  flutter_aws_chime: ^<latest_version>


Platform setup:

iOS: Add required permissions for camera and microphone in Info.plist.

Android: Add permissions in AndroidManifest.xml for camera, microphone, and internet.

API Endpoint

Configure your backend API URL in strings.dart:

const String chimeSdkApiUrl = "<YOUR_BACKEND_URL>";


This endpoint should handle meeting creation and joining.

Build & Run Instructions

Clone the repository:

git clone https://github.com/jigar541patel/hipster_assignment_project.git
cd hipster_assignment_project


Install dependencies:

flutter pub get


Run the app:

flutter run


On first launch, you can create a meeting, and the app will automatically fill the meeting ID for joining.

Assumptions & Limitations

The backend API for meeting creation/joining must return valid Amazon Chime meeting data.

Supports one-to-one or small group meetings; large-scale meetings may require additional handling.

SDK errors like "you did not join the meeting" may occur if the meeting ID is invalid or expired.

No persistent meeting history is stored; meeting IDs must be shared manually.

The app uses the latest Chime SDK model mapping, bypassing entities for direct SDK usage.

Notes

Ensure the device/emulator has camera and microphone access.

Tested on Flutter 3.x with Riverpod for state management.

For sharing meeting IDs, the Share Plus plugin is integrated.
