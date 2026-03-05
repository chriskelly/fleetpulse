# FleetPulse

FleetPulse is a Flutter demo application for monitoring the health and expected performance of an electric truck fleet's batteries. It provides a fleet-wide dashboard plus a detailed battery view for exploring how operating conditions and battery specs affect projected outcomes.

## Highlights

- Fleet overview dashboard with quick battery-by-battery health, range, and lifecycle visibility.
- Drill-down battery screen for tuning operating conditions like health, payload, temperature, and daily mileage.
- Editable battery specifications and planning targets, including capacity, efficiency, and minimum acceptable range.
- Calculated results for estimated range, remaining useful miles, estimated years remaining, and replacement readiness.
- Status-driven prioritization to quickly identify batteries that are safe, near threshold, or need replacement planning.

## Running Locally

1. Install Flutter and confirm your environment with `flutter doctor`.
2. Fetch dependencies with `flutter pub get`.
3. Start the app with `flutter run`.

## Notes

- The app currently uses a mock repository with hard-coded demo battery data.
- Range and lifecycle values are illustrative placeholders intended for UI and workflow exploration.
