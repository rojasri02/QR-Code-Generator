# QR Code Generator – Flutter Android App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.50.2-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Language-Dart-blue?logo=dart" />
  <img src="https://img.shields.io/badge/Platform-Android-green?logo=android" />
  <img src="https://img.shields.io/badge/Status-Completed-success" />
</p>

## 📌 Project Overview

QR Code Generator is a Flutter-based Android application designed to generate QR codes from text and website URLs.

The application provides a simple way to convert text or valid website addresses into QR codes. Users can preview the generated QR code, copy the original content, save the QR image to their device gallery, and share it through available applications.

The application features a cute pastel-inspired user interface with a clean layout and easy navigation.

This project was developed to gain practical experience in Flutter application development, Dart programming, package integration, and Android app functionality.

## ✨ Key Features

- **Text to QR Code:** Generate QR codes from user-entered text.
- **URL to QR Code:** Generate QR codes from valid website URLs.
- **QR Code Preview:** View generated QR codes before saving or sharing.
- **Copy Content:** Copy the original text or URL.
- **Save QR Code:** Save QR code images to the device gallery.
- **Share QR Code:** Share QR code images using available applications.
- **Input Validation:** Handle empty input and invalid website URLs.
- **User-Friendly Interface:** Simple navigation with a consistent pastel design.

## 🛠️ Technologies Used

| Technology / Package | Purpose |
|---|---|
| Flutter | Android application development |
| Dart | Programming language |
| Android Studio | Development environment |
| qr_flutter | QR code generation and display |
| share_plus | Sharing QR code images |
| image_gallery_saver_plus | Saving QR images to device gallery |
| path_provider | File and directory support |
| cross_file | Cross-platform file handling |

## 🎨 UI Theme – Pastel Cute: Soft Tech

The application follows a cute, modern, and soft pastel-inspired design.

**Color Palette**

| Color | Hex Code |
|---|---|
| Lavender | `#CDB9F4` |
| Baby Pink | `#F7C8DC` |
| Soft Cream | `#FFF8F1` |
| Lilac | `#E9DDFB` |
| Pastel Blue | `#D9EAF7` |
| Deep Plum | `#49345E` |

The design maintains a consistent color scheme, rounded UI elements, and a simple user experience.

## ⚙️ Working Approach

The application supports two types of input:

### 1. Text Input
- Users enter the required text.
- The application generates a QR code containing the entered text.
- Users can preview, copy, save, or share the generated QR code.

### 2. URL Input
- Users enter a website URL.
- The application validates the entered URL.
- A QR code is generated containing the website address.
- Users can preview, save, or share the generated QR code.

## 🔄 Application Workflow

```text
                 Start
                   |
                   v
              Splash Screen
                   |
                   v
                Home Screen
                   |
             Select Input Type
                   |
            +------+------+
            |             |
           Text           URL
            |             |
            v             v
        Enter Text     Enter URL
            |             |
            v             v
         Validate      Validate
            |             |
            +------+------+
                   |
                   v
              Generate QR
                   |
                   v
               QR Preview
                   |
            +------+------+
            |             |
           Save          Share
            |             |
            v             v
         Gallery     Sharing Apps
```

## 📱 Application Screens

| Screen | Description |
|---|---|
| Splash Screen | Displays the application introduction. |
| Home Screen | Allows users to select Text or URL input. |
| Generator Screen | Generates a QR code from the entered content. |
| Preview Screen | Displays the generated QR code. |
| Save Screen | Provides the option to save the QR image. |
| Share Screen | Provides the option to share the QR image. |

## 📸 Application Screenshots

### 1. Splash Screen
![Splash Screen](screenshots/splash.png)

### 2. Home Screen
![Home Screen](screenshots/homep.png)

### 3. Text QR Generator
![Text QR Generator](screenshots/generator.png)

### 4. Text QR Preview
![Text QR Preview](screenshots/preview.png)

### 5. Save QR Code
![Save QR Code](screenshots/save.png)

### 6. Share QR Code
![Share QR Code](screenshots/share.png)

### 7. URL QR Generator
![URL QR Generator](screenshots/url.png)

### 8. URL QR Generated
![URL QR Generated](screenshots/url%20generated.png)

### 9. URL QR Preview
![URL QR Preview](screenshots/url%20preview.png)

## 📂 Project Structure

```text
qr_code_generator/
│
├── android/
│
├── assets/
│
├── lib/
│   ├── main.dart
│   │
│   └── screens/
│       ├── home_screen.dart
│       ├── generator_screen.dart
│       ├── preview_screen.dart
│       ├── save_screen.dart
│       └── share_screen.dart
│
├── screenshots/
│   ├── splash.png
│   ├── homep.png
│   ├── generator.png
│   ├── preview.png
│   ├── save.png
│   ├── share.png
│   ├── url.png
│   ├── url generated.png
│   └── url preview.png
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 🚀 Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio
- Android Emulator or Android Device

### Step 1: Clone the Repository

```bash
git clone https://github.com/rojasri02/QR-Code-Generator.git
```

### Step 2: Navigate to the Project Directory

```bash
cd QR-Code-Generator
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Run the Application

```bash
flutter run
```

## 📖 How to Use

1. Launch the QR Code Generator application.
2. Select either Text or URL.
3. Enter the required text or website URL.
4. Tap the Generate button.
5. View the generated QR code.
6. Copy the original content if required.
7. Navigate to the Save or Share option.
8. Save the QR code to your gallery or share it with others.

## 🧪 Testing

The following functionalities were tested on an Android device/emulator:

- Text-based QR code generation.
- URL-based QR code generation.
- Empty input validation.
- Invalid URL validation.
- QR code preview.
- Copying original content.
- Saving QR code images to the device gallery.
- Sharing QR code images.
- Scanning generated QR codes using a mobile device.

## 📦 Build APK

To generate a release APK, execute:

```bash
flutter build apk --release
```

**APK Output Location**

```text
build/app/outputs/flutter-apk/app-release.apk
```

The generated APK can be transferred to a compatible Android device for installation.

## 🎯 Project Objectives

- To develop an Android application using Flutter and Dart.
- To understand QR code generation functionality.
- To implement text and URL-based QR generation.
- To integrate image saving and sharing functionalities.
- To implement input validation.
- To develop a simple and user-friendly mobile application.

## 🔮 Future Enhancements

The following features can be considered for future versions:

- QR code scanning functionality.
- QR code color and design customization.
- QR code generation history.
- Support for additional QR code data formats.

## 👩‍💻 Developed By

**Rojasri K**

B.Tech – Information Technology

GitHub: [rojasri02](https://github.com/rojasri02)

## ⭐ Support

If you find this project useful, consider giving the repository a star on GitHub!