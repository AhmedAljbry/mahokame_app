<p align="center">
  <img src="assets/icons/app_logo.png" alt="Mahokame Logo" width="100" height="100" style="border-radius: 20px"/>
</p>

<h1 align="center">⚖️ Mahokame (محاكمة)</h1>

<p align="center">
  <strong>Digital Judicial & Legal Services Platform</strong>
</p>

<p align="center">
  <em>A modern, Arabic-first (RTL) judicial services application built with Flutter and Firebase — designed to digitize legal workflows, connect citizens with verified lawyers, and streamline court & documentation services.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.47+-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-3.13+-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart"/>
  <img src="https://img.shields.io/badge/Firebase-Cloud_Backend-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase"/>
  <img src="https://img.shields.io/badge/BLoC_%26_GetX-State_Management-7B1FA2?style=for-the-badge" alt="State Management"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" alt="License"/>
</p>

> 🔗 **Part of the Mahokame Judicial Ecosystem:**  
> This repository is the **Citizen & Lawyer Client App**.  
> Looking for the Court Administration & Case Management System? Visit **[System Mohkema (نظام إدارة المحكمة)](https://github.com/AhmedAljbry/system_mohkema)**.

---

## 🌟 What is Mahokame?

**Mahokame (محاكمة)** is a comprehensive judicial and legal digital services application built specifically for **Arabic-speaking citizens and legal practitioners** (`TextDirection.rtl`). It provides an end-to-end digital gateway for legal services: citizen and lawyer registration, electronic service requests, lawsuit and complaint filing with document attachments, verified lawyer directory with ratings, real-time lawyer-client chat, Hijri date support, and profile management.

The platform is powered by **Firebase** (`Auth`, `Cloud Firestore`, and `Firebase Storage`) alongside **BLoC/Cubit** and **GetX** state management to ensure responsive, real-time updates across complaints, consultations, and legal documentation workflows.

## 📱 App Screenshots | لقطات التطبيق

Explore Mahokame's Arabic-first interface, from the user dashboard to electronic services, complaint filing, and lawyer ratings. All screenshots are provided as full-resolution PNG files.

<p align="center">
  <a href="docs/screenshots/screen-23.png"><img src="docs/screenshots/screen-23.png" alt="User profile dashboard showing case and service summaries | لوحة الملف الشخصي وملخص القضايا والخدمات" width="230"/></a>
  <a href="docs/screenshots/screen-39.png"><img src="docs/screenshots/screen-39.png" alt="Electronic legal services catalog | فهرس الخدمات القانونية الإلكترونية" width="230"/></a>
  <a href="docs/screenshots/screen-58.png"><img src="docs/screenshots/screen-58.png" alt="Complaint submission form | نموذج تقديم شكوى" width="230"/></a>
  <a href="docs/screenshots/screen-61.png"><img src="docs/screenshots/screen-61.png" alt="Lawyer directory with ratings and contact actions | دليل المحامين مع التقييم وخيارات التواصل" width="230"/></a>
</p>

<p align="center"><sub>Dashboard • Legal services • Complaint filing • Lawyer ratings</sub></p>

Browse the [complete screenshot gallery](docs/APP_SCREENSHOTS.md) for all 39 screens and their descriptions in Arabic and English.

---

## ✨ Key Features

### 🏛️ Electronic Judicial Services (الخدمات الإلكترونية)
- **Categorized Services Hub** (`HomeScreens`) with real-time search across available services
- **Core Workflows** — Submit Complaint (`تقديم شكوى`), Verification Services (`خدمات التحقق`), Power of Attorney Request (`طلب توكيل`), Cancel Power of Attorney (`إلغاء توكيل`), File Lawsuit (`رفع دعوى`), Appointments (`المواعيد`), and Declarations (`الإقرارات`)
- **9 Specialized Documentation Screens** (`one_service_screen.dart` – `nighn_service_screen.dart`) covering Partnership Contracts (`عقودات الشراكة`), Pledges (`التعاهدات`), Agencies (`الوكالات`), Marriage/Divorce/Khul' documentation, Sale & Assignment contracts, Wills, and Waqf documentation

### ⚖️ Lawsuits & Complaints Management (الدعاوى والشكاوى)
- **Structured Filing** (`Comp_Invi`) — file lawsuits or complaints categorized by type (`شخصية`, `مدني`, `جنائي`)
- **Document & Evidence Attachments** — upload supporting files via `file_picker` directly to Firebase Storage
- **Case & Invitation Tracking** — dedicated `comp_Screen.dart` and `invi_Screen.dart` views backed by `CompCubit`
- **Unique Case IDs** — automatic unique document ID generation for every filed case

### 👨‍⚖️ Lawyer Directory & Representation
- **Verified Lawyer Listing** (`UserLawyerScreen`) — browse registered lawyers with profile photos and details
- **Rating Summary** — integrated `rating_summary` breakdown (1–5 stars & average score) for each lawyer
- **Direct Representation** — initiate lawyer calls and power-of-attorney (`توكيل المحامي`) requests directly from case or chat views

### 💬 Real-Time Citizen-Lawyer Messaging
- **Instant Chat** (`Message`, `LawyerMessage`) — bidirectional real-time messaging powered by Cloud Firestore streams
- **Rich Attachments** — send images (`Image_Massege.dart`) and legal documents via `file_picker` and `image_picker`
- **Conversation History** — persistent per-user and per-lawyer chat threads ordered chronologically

### 👥 Role-Based Authentication & Profiles
- **Citizen Account** (`SignUpScreen`) — registration with name, email, phone, age, national ID card, address, and profile photo
- **Lawyer Account** (`SignUpLawyerScreen`) — dedicated registration flow with CV and profile image upload
- **Sign In & Recovery** (`SignInScreen`) — email/password login, password reset via Firebase Auth, and Google Sign-In (`google_sign_in`)
- **Biometric Readiness** — local device authentication support via `local_auth`
- **Profile Management** (`UserView`, `ProfileScreen`) — view and update personal account information

### 📅 Hijri Calendar & Localization
- **Hijri Date Integration** (`jhijri`) — native Hijri date display and conversion for official judicial forms and headers
- **Full Arabic RTL Support** — `TextDirection.rtl` configured globally with custom Arabic typography (`fontFamily: 'm'`)

---

## 🏗️ Architecture

```
lib/
├── Layout/                     # App shell & main bottom navigation
│   ├── home_screen.dart        # Root scaffold with BottomNavigationBar & auth stream
│   └── home.dart               # Primary landing dashboard
│
├── Module/                     # Feature UI modules
│   ├── Auth/                   # Auth portal, Sign-In, Citizen & Lawyer Sign-Up
│   ├── Catetgory/              # Service category views
│   ├── comp_invi/              # Lawsuit/complaint filing, tracking & lawyer calls
│   ├── Lawyer/                 # Lawyer directory & consultation chat screen
│   ├── Message/                # Active conversations & image messaging
│   ├── proFile/                # User profile module
│   ├── shared_widgets/         # Shared module text & UI helpers
│   ├── splash_screen/          # Splash screen
│   ├── home_screen.dart        # Electronic services hub
│   └── iten_services.dart      # 9-service documentation launcher
│
├── Modle/ & model/             # Domain & data models
│   ├── Auth/                   # AuthModle (citizen), LawyerModle (lawyer)
│   ├── Comp/                   # CompModle, CallLawyerModle, lawyercall
│   ├── profile/                # Profile screen & edit profile components
│   ├── LawyerMessageModle.dart # Chat message payload model
│   └── UserMessage.dart        # Conversation summary model
│
├── controller/                 # GetX state & navigation controllers
│   ├── auth_contraller.dart    # Auth controller
│   ├── home_controller.dart    # Navigation tab & biometric/home state
│   └── profil_controller.dart  # Profile state controller
│
├── shared/                     # Core shared business & data layer
│   ├── Cubit/                  # BLoC/Cubit state management
│   │   ├── Auth_Cubit/         # Citizen & Lawyer authentication cubits & states
│   │   ├── Comp_Cubit/         # Complaints, lawsuits & lawyer directory cubit
│   │   └── Lawyer&User Message/# Real-time chat & file upload cubit
│   ├── components/             # Reusable form fields, buttons, validators, constants
│   ├── network/                # SharedPreferences cache helper (Cach_Halper)
│   └── services/               # FirestoreServices & 9 judicial service screens
│
├── styles/                     # Design tokens: colors, strings, images, constants
├── widgets/                    # Custom widgets (bgWidgets, exit dialog, text fields)
├── MyBlocObserver.dart         # Global BLoC lifecycle & state observer
└── main.dart                   # Entry point, Firebase init, RTL & theme setup
```

---

## 🛠️ Tech Stack

| Category | Technology | Purpose |
|----------|-----------|---------|
| 🎯 **Framework** | Flutter `>=3.47.0` / Dart `>=3.13.0` | Cross-platform UI (Android, iOS, Web, Desktop) |
| 🔥 **Cloud Backend** | Firebase (`Auth`, `Firestore`, `Storage`) | Authentication, real-time NoSQL DB & file storage |
| 🧠 **State Management** | `flutter_bloc` / `bloc` & `get` (GetX) | Reactive Cubits, controllers & declarative navigation |
| 🔐 **Auth & Biometrics** | `firebase_auth`, `google_sign_in`, `local_auth` | Email/OAuth login & local biometric authentication |
| 📁 **File & Image Handling** | `file_picker` & `image_picker` | Legal document uploads, CV & profile images |
| 📅 **Hijri Calendar** | `jhijri` | Hijri date display & conversion |
| ⭐ **Ratings & Dropdowns** | `rating_summary` & `dropdown_button2` | Lawyer rating breakdowns & styled selectors |
| 🎨 **UI Toolkit** | `velocity_x` & `material_symbols_icons` | Rapid UI composition & Material Symbols |
| 💾 **Local Storage** | `shared_preferences` | Session & user ID caching (`Cach_Halper`) |
| 🔔 **Notifications & Toast** | `fluttertoast` & `conditional_builder_null_safety` | Action feedback & conditional loading states |

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** `3.47.0` or higher (`Dart 3.13.0+`)
- **Android Studio** or **VS Code** with Flutter & Dart extensions
- **Android / iOS device or emulator**
- **Firebase account** (Spark free tier works out of the box)

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/AhmedAljbry/mahokame_app.git
cd mahokame_app
```

### 2️⃣ Configure Firebase

1. Create a new project in the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Email/Password** and **Google** providers under **Authentication**.
3. Enable **Cloud Firestore** and **Firebase Storage**.
4. Download `google-services.json` and place it in `android/app/` (and `GoogleService-Info.plist` in `ios/Runner/` for iOS).

### 3️⃣ Set Up Firestore Collections & Storage

Create the following Cloud Firestore collections used by the app:

<details>
<summary>📋 Click to expand Firestore structure</summary>

- **`User`** — Citizen user profiles (`uId`, `name`, `email`, `phone`, `age`, `idcard`, `address`, `image`)
- **`Lawyer`** — Registered lawyer profiles (`uId`, `name`, `email`, `phone`, `age`, `idcard`, `address`, `cv`, `image`)
  - Subcollection **`call`** — Direct consultation requests linked to a lawyer
- **`Comp_Invi`** — Filed complaints and lawsuits (`doccomp`, `uIduser`, `namecomp`, `phonecomp`, `addresscomp`, `typecomp`, `Datecomp`, `pernamecomp`, `reason`)
  - Subcollections **`Callcomp`** & **`Invi`** — Case follow-ups and invitations
- **`Chat`** — Real-time messaging root collection
  - Subcollection **`chats/{receiverId}/messages`** — Individual text & media messages ordered by `datetime`

</details>

### 4️⃣ Install Dependencies

```bash
flutter pub get
```

### 5️⃣ Run the App

```bash
flutter run
```

### 6️⃣ Build Release APK

```bash
flutter build apk --release
```

The APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

---

## 🔒 Security

| Aspect | Implementation |
|--------|---------------|
| 🔑 **Authentication** | Managed via `FirebaseAuth` (Email/Password & Google Sign-In) with password reset support |
| 🧬 **Biometric Support** | Local device authentication integration via `local_auth` |
| 🛡️ **Input Validation** | Form-level validation for emails, strong passwords (8+ chars, upper/lower/digit), and required legal fields |
| 💾 **Session Handling** | User session identifier cached locally via `SharedPreferences` (`Cach_Halper`) and cleared on sign-out |
| ☁️ **Cloud Storage** | Uploaded legal documents, CVs, and chat media stored securely in Firebase Storage |

---

## 🎨 Design Philosophy

Mahokame follows a **clean, Arabic-first judicial design language**:

- 🎯 **Curated color palette** — Dark Slate (`#3E4447`), Muted Grey (`#6B7377`), Light Surface (`#EFEFEF`), Accent Green (`Vx.green600`), Alert Red (`#E62E04`), and Golden (`#FFA800`)
- 🧭 **Intuitive bottom navigation** — 4-tab rounded `BottomNavigationBar` (الرئيسية، الخدمات، الطلبات، الحساب) with shadow elevation
- 📝 **Arabic RTL & Typography** — Global `TextDirection.rtl` layout with custom bundled font (`m`) for crisp Arabic legibility
- 🧩 **Consistent visual hierarchy** — Unified background wrapper (`bgWidgets`), custom rounded input fields, and Material Symbols icons

---

## 🗂️ Project Structure

```
mahokame_app/
├── 📁 android/          # Android platform configuration
├── 📁 ios/              # iOS platform configuration
├── 📁 assets/           # App logo, icons, images & custom Arabic fonts
├── 📁 lib/              # Dart source code (Layout, Module, Modle, shared, styles, widgets)
├── 📁 test/             # Widget & unit test files
├── 📄 analysis_options.yaml
├── 📄 pubspec.yaml      # Dependencies & Flutter asset/font config
└── 📄 README.md         # You are here!
```

---

## 📱 Cloud & State Architecture

```
┌─────────────────────────────────────────────────────┐
│                    Flutter App                        │
│  ┌──────────┐  ┌──────────┐  ┌──────────────────┐   │
│  │   UI     │  │  BLoC /  │  │  Firestore /     │   │
│  │ Modules  │→ │  Cubits  │→ │  Storage         │   │
│  │ & Views  │  │  & GetX  │  │  Services        │   │
│  └──────────┘  └──────────┘  └───────┬──────────┘   │
│                                      │               │
│                         ┌────────────┴───────────┐   │
│                         ▼                        ▼   │
│                  ┌─────────────┐          ┌────────┐ │
│                  │ SharedPrefs │          │ File   │ │
│                  │ (Cach_Halper│          │ Picker │ │
│                  │  Session)   │          │ & Cam  │ │
│                  └─────────────┘          └───┬────┘ │
└───────────────────────────────────────────────┼──────┘
                                                │
                               ☁️ Real-Time ☁️  │
                                                ▼
                                     ┌──────────────────┐
                                     │     Firebase     │
                                     │  ═══════════════ │
                                     │  🔐 Auth         │
                                     │  🗄️ Firestore    │
                                     │  📦 Storage      │
                                     └──────────────────┘
```

**How data flow works:**
1. User actions in **UI Modules** trigger methods on **Cubits** (`AuthCubit`, `CompCubit`, `LawyerUserMessageCubit`) or **GetX Controllers** (`HomeController`).
2. Cubits emit loading, success, and error states observed globally by `MyBlocObserver`.
3. Mutations and queries communicate directly with **Cloud Firestore** collections (`User`, `Lawyer`, `Comp_Invi`, `Chat`) and **Firebase Storage** for media/document uploads.
4. Real-time Firestore `.snapshots()` streams keep chat messages and user profiles synchronized automatically.
5. Session state (`uId`) is persisted locally via `Cach_Halper` (`SharedPreferences`).

---

## 🧑‍💼 Team Structure

### **Team Leader & Lead Flutter Engineer**
- **Ahmed Aljbry** — Requirements analysis, architecture design, team coordination, code review, Firebase integration supervision & core screen development

### **Team Members**
- **Huthaifa Al-Faqi** — Flutter Developer
- **Mohammed Al-Hariri** — Flutter Developer
- **Amjad Abyan** — Flutter Developer

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

<p align="center">
  <strong>Built with ❤️ using Flutter</strong>
</p>

<p align="center">
  <sub>Designed for Digital Judicial Services • Arabic RTL • Powered by Firebase</sub>
</p>
