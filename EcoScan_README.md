# EcoScan

**EcoScan** is an iOS application that helps users learn about waste
categories, look up common waste items, understand disposal and
recycling guidance, and build better recycling habits.

## Features

-   **Waste categories:** Browse items across Plastic, Paper, Glass,
    Metal, Organic, and E-Waste.
-   **Waste item details:** View whether an item is recyclable, along
    with disposal guidance, recycling information, and environmental
    impact notes.
-   **Search:** Search the waste-item collection by item name or
    category.
-   **Favorites:** Save useful waste-item entries to a personal
    favorites list.
-   **Daily tip:** View a recycling or waste-management tip that changes
    daily.
-   **Quiz:** Answer knowledge-check questions and view your score.
-   **Account:** Register, sign in, and sign out using Firebase
    Authentication.
-   **Cloud-synced data:** Store each signed-in user's favorites and
    search history in Cloud Firestore.

## Screenshots

The app screenshots are stored in the [`ss/`](ss/) directory.

```{=html}
<details>
```
```{=html}
<summary>
```
View app screenshots
```{=html}
</summary>
```
### 01 --- Home

![Home screen](ss/01_Home_Screen.jpeg)

### 02 --- Create account

![Create account screen](ss/02_Create_Account.jpeg)

### 03 --- Sign in

![Sign in screen](ss/03_Sign_In.jpeg)

### 04 --- Sign in with keyboard

![Sign in with keyboard](ss/04_Sign_In_Keyboard.jpeg)

### 05 --- Search results

![Search results](ss/05_Search_Results.jpeg)

### 06 --- Plastic category

![Plastic category](ss/06_Plastic_Category.jpeg)

### 07 --- PET bottle detail, saved

![PET bottle detail saved](ss/07_PET_Bottle_Detail_Saved.jpeg)

### 08 --- PET bottle detail

![PET bottle detail](ss/08_PET_Bottle_Detail.jpeg)

### 09 --- Share menu

![Share menu](ss/09_Share_Menu.jpeg)

### 10 --- Styrofoam detail

![Styrofoam detail](ss/10_Styrofoam_Detail.jpeg)

### 11 --- Favorites

![Favorites](ss/11_Favorites.jpeg)

### 12 --- Quiz question

![Quiz question](ss/12_Quiz_Question.jpeg)

### 13 --- Quiz result

![Quiz result](ss/13_Quiz_Result.jpeg)

### 14 --- Profile

![Profile](ss/14_Profile.jpeg)

```{=html}
</details>
```
## Technology Stack

-   **Language:** Swift
-   **User interface:** SwiftUI
-   **Backend services:** Firebase Authentication and Cloud Firestore
-   **Local data:** JSON files for waste items, tips, and quiz questions
-   **IDE:** Xcode

## Project Structure

``` text
EcoScan/
├── EcoScan/
│   ├── Models/          # Data models and JSON loading
│   ├── ViewModels/      # Authentication, Firestore, and waste data logic
│   ├── Views/           # SwiftUI screens and reusable components
│   ├── *.json           # Waste items, tips, and quiz questions
│   └── GoogleService-Info.plist
├── EcoScan.xcodeproj/
├── ss/                  # App screenshots
├── firestore.rules.txt  # Firestore security rules
└── README.md
```

## Requirements

-   macOS
-   Xcode 26.x (as specified in the included `README_RUN.txt`)
-   An iOS 17.0 or later simulator, or a compatible iPhone
-   Internet access so Xcode can resolve the Firebase Swift packages

## Run the Project

1.  Download or clone this repository.
2.  Open `EcoScan.xcodeproj` in Xcode.
3.  Allow Xcode to resolve and download the Firebase package
    dependencies. If needed, select **File → Packages → Resolve Package
    Versions**.
4.  Select an iPhone simulator.
5.  Press **Cmd + R** to build and run the app.
6.  Register with an email address and a password of at least 6
    characters, or sign in with an existing account.

For running on a physical iPhone, configure your Apple development team
under **Target → Signing & Capabilities**. The bundle identifier is
`com.sanzida.EcoScan`; if you change it, register the new identifier in
Firebase and use the matching Firebase configuration file.

## Firebase Setup and Security

This project uses Firebase Authentication and Cloud Firestore. The app's
Firebase configuration file is included in the project. Firebase client
configuration is not a substitute for securing the backend: review
API-key restrictions and keep Firestore rules appropriately restrictive
before deployment.

The included `firestore.rules.txt` limits reads and writes under
`users/{uid}` to an authenticated user whose UID matches that path.
Review and deploy the rules in your Firebase project before using the
app with real user data.

Never commit Firebase service-account private keys, Admin SDK
credentials, private certificates, or other secrets to this repository.

## Repository

Source code and screenshots:
[github.com/SANZIDA10/EcoScan](https://github.com/SANZIDA10/EcoScan)
