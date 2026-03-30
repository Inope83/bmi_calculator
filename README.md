# 🏥 BMI CALCULATOR

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.16+-02569B?style=for-the-badge\&logo=flutter\&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.2+-0175C2?style=for-the-badge\&logo=dart\&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-0078D4?style=for-the-badge\&logo=flutter\&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-2E8B57?style=for-the-badge)

### 🚀 A Professional BMI Calculator built with Flutter

Calculate your Body Mass Index instantly, get personalized health insights, and enjoy a modern red & black UI.

</div>

---

## 📋 Table of Contents

* Features
* Screenshots
* Installation
* Usage
* Architecture
* Technologies
* Project Structure
* Contributing
* License
* FAQ

---

## 🌟 Features

### 🎯 Core Features

* Real-time BMI calculation
* Health category classification
* Personalized health advice
* Input validation
* Reset functionality

### 🎨 UI/UX Features

* Modern red & black theme
* Smooth animations
* Responsive design (Mobile, Web, Desktop)
* Snackbar notifications
* Automatic health tips

### ⚙️ Technical Features

* Cross-platform support (Android, iOS, Web, Desktop)
* Material Design 3
* Clean architecture
* Enum-based BMI category system
* Input formatter validation

---

## 📊 BMI Categories

| Category    | BMI Range   | Meaning                          |
| ----------- | ----------- | -------------------------------- |
| Underweight | < 18.5      | You may need to gain weight      |
| Normal      | 18.5 - 24.9 | Healthy weight range             |
| Overweight  | 25 - 29.9   | You may need to lose weight      |
| Obese       | ≥ 30        | Medical consultation recommended |

---

## 📱 Screenshots

> Add your screenshots inside this folder:

```id="sc8m12"
assets/screenshots/
├── home.jpg
├── normal.jpg
└── obese.jpg
```
## 📱 Screenshots

<div align="center">
  <img src="assets/screenshots/home.jpg" width="280" alt="Home Screen"/>
  <img src="assets/screenshots/normal.jpg" width="280" alt="Normal Result"/>
  <img src="assets/screenshots/obese.jpg" width="280" alt="Obese Result"/>
</div>

---

## 🚀 Quick Start

```bash id="a82mql"
# Clone the repository
git clone https://github.com/Inope83/bmi_calculator.git

# Navigate into project
cd bmi_calculator_pro

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## 📖 Installation

### Requirements

* Flutter 3.16+
* Dart 3.2+

### Run on different platforms

```bash id="m2p0zx"
flutter run -d android
flutter run -d chrome
flutter run -d windows
flutter run -d linux
```

---

## 💻 Usage Guide

### Steps

1. Enter your height (cm)
2. Enter your weight (kg)
3. Click **CALCULATE**
4. View your BMI result
5. Click **RESET** to start again

### BMI Formula

```id="0x8psl"
BMI = weight (kg) / height² (m)
```

Example:

```id="3h7kda"
70 / (1.75 × 1.75) = 22.86
```

---

## 🎨 Design System

### Color Palette

```id="kq7d2p"
Primary: #D32F2F
Dark: #B71C1C
Accent: #FF5252
Background: #FAFAFA
Text: #212121
```

### Typography

* Header: Bold
* Body: Regular
* BMI Value: Extra Bold

---

## 🏗️ Architecture

```id="z1n9xp"
Presentation Layer
├── UI Widgets
├── Animations

Business Logic
├── BMI Calculation
├── Category Logic

Data Layer
├── Validation
├── State Management
```

---

## 📁 Project Structure

```id="2gk91v"
bmi_calculator/
│
├── lib/
│   └── main.dart
│
├── assets/
│   └── screenshots/
│
├── android/
├── ios/
├── web/
├── windows/
├── linux/
│
├── pubspec.yaml
├── README.md
└── LICENSE
```

---

## 🛠️ Technologies

* Flutter
* Dart
* Material Design 3
* Flutter Animation Framework

---

## 🤝 Contributing

```bash id="o9zvpl"
# Create a new branch
git checkout -b feature/new-feature

# Commit your changes
git commit -m "feat: add new feature"

# Push to GitHub
git push origin feature/new-feature
```

---

## 📝 License

MIT License

---

## ❓ FAQ

**Q: What is BMI?**
A: BMI (Body Mass Index) is a measurement that uses height and weight to estimate body fat.

**Q: Is BMI accurate?**
A: It is generally accurate but does not account for muscle mass or body composition.

**Q: Does this app require internet?**
A: No, it works completely offline.

---

## 📞 Contact

* GitHub: <https://github.com/Inope83>
* Email: [angelinorosaleslopes1234@email.com](mailto:angelinorosaleslopes1234@email.com)

---

## ⭐ Support

If you found this project useful, please give it a ⭐ on GitHub!

---

<div align="center">

Made with ❤️ using Flutter

</div>
