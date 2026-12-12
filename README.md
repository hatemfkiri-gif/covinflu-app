# COVINFLU CARE

### A Digital Health Application for COVID-19 and Seasonal Influenza Monitoring

COVINFLU CARE is an academic project focused on developing a mobile application to support the monitoring of COVID-19 and seasonal influenza in Tunisia.

The project combines mobile application development, health-related data management, and statistical analysis to provide users with an accessible way to explore epidemic information and assess reported symptoms.

## Project Objectives

- Develop a user-friendly mobile application for epidemic monitoring.
- Provide information about COVID-19 and seasonal influenza.
- Allow users to explore and assess symptoms.
- Organize and present health-related information.
- Explore the application of statistical time-series models to epidemic data.

## Main Features

- **Home Screen:** Access the application's main sections.
- **Symptom Assessment:** Explore symptoms associated with COVID-19 and seasonal influenza.
- **Results:** View the results of symptom assessments.
- **User Profile:** Access user profile information.
- **Epidemic Data:** Work with COVID-19 and influenza datasets.

## Technologies Used

| Category | Technologies |
|---|---|
| Mobile Development | Flutter, Dart |
| Data Management | JSON |
| Statistical Analysis | Python, ARIMA, SARIMA |
| Development Tools | Visual Studio Code, Git, GitHub |

## Project Structure

```text
covinflu-app/
├── android/
├── assets/
│   └── data/
│       ├── covid.json
│       └── grippe.json
├── ios/
├── lib/
│   ├── data/
│   ├── models/
│   ├── screens/
│   └── main.dart
├── test/
├── web/
├── pubspec.yaml
└── README.md
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or another compatible IDE
- An emulator or physical device

### Installation

1. Clone the repository:

```bash
git clone https://github.com/hatemfkiri-gif/covinflu-app.git
```

2. Navigate to the project directory:

```bash
cd covinflu-app
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Academic Context

COVINFLU CARE was developed as part of an academic project exploring the intersection of data science, statistical modelling, and mobile application development.

The broader research work includes time-series modelling approaches:

- ARIMA for COVID-19 data.
- SARIMA for seasonal influenza data.

## Disclaimer

COVINFLU CARE is an academic and educational project. It is not a medical diagnostic tool and does not replace professional medical advice.

## Author

**Hatem Fkiri**

Master's Student in Data Science  
École Nationale d'Ingénieurs de Tunis (ENIT)

- GitHub: [hatemfkiri-gif](https://github.com/hatemfkiri-gif)
- LinkedIn: [Hatem Fkiri](https://www.linkedin.com/in/hatem-fkiri-b27226428/)
