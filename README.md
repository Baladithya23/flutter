# Student Feedback Reviews

A Flutter application for students to submit feedback and reviews for their subjects.

## Features

### 🚀 Main Features

1. **Login Page**
   - Email and password authentication
   - Fade-in animation for logo and button
   - Form validation
   - Clean Material 3 design

2. **Home Page**
   - Grid view of subject cards (DMDW, CN, FLAT, UID, FSD)
   - Each card displays subject name and "Give Feedback" button
   - Smooth scale animation on tap
   - Modern card-based UI with shadows and rounded corners

3. **Feedback Page**
   - Subject title display
   - 5-star rating system using `flutter_rating_bar` package
   - Multiline text field for detailed feedback
   - Submit button with bounce animation
   - Success snackbar notification after submission

## UI Design

- **Material 3 Design**: Modern, clean interface
- **Color Scheme**: Light blue and white theme
- **Rounded Corners**: 16px border radius throughout
- **Animations**: 
  - Fade-in animations on login
  - Scale transitions on card taps
  - Bounce animation on submit button
- **Icons**: Material Icons for visual enhancement

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK

### Installation

1. Clone the repository or extract the project files

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point with Material 3 theme
└── screens/
    ├── login_page.dart       # Login screen with animations
    ├── home_page.dart        # Home screen with subject cards
    └── feedback_page.dart    # Feedback submission screen
```

## Dependencies

- `flutter_rating_bar: ^4.0.1` - For star rating functionality
- `cupertino_icons: ^1.0.6` - iOS-style icons

## Usage

1. **Login**: Enter any email and password (minimum 6 characters) to login
2. **Select Subject**: Tap on any subject card from the home page
3. **Provide Feedback**: 
   - Rate the subject using the star rating
   - Enter your feedback in the text field
   - Click "Submit Feedback"
4. **Confirmation**: A success message will appear and you'll be navigated back to home

## Navigation

- Uses `Navigator.push` for forward navigation with slide animations
- Uses `Navigator.pop` for backward navigation
- All transitions include smooth slide animations

## Notes

- The login validation is basic (for UI demonstration purposes)
- Feedback data is not persisted (reset on app restart)
- All animations are optimized for smooth performance

## License

This project is created for educational purposes.


