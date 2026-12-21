# Kalkulasi Pro Blueprint

## Overview

Kalkulasi Pro is a versatile Flutter application designed to simplify complex financial calculations for vehicle financing. It started with a refund calculator and has now expanded to include a powerful credit simulation tool. The app provides user-friendly interfaces for inputting various parameters and generates detailed, shareable breakdowns of the results.

## Features

- **Credit Simulation:** Accurately calculates credit simulations including monthly installments, total down payment (TDP), and other related costs.
- **Refund Calculation:** Provides a comprehensive breakdown of refund amounts based on various financing parameters.
- **Shareable Results:** Generates visually appealing summary cards as images that can be easily shared.
- **User-friendly Interface:** Clean and intuitive interfaces for easy data entry and clear presentation of results.
- **Customizable Parameters:** Users can input various parameters such as OTR, DP, tenor, insurance types, and more.
- **Modern Design:** The app features a modern design with a clean layout, custom fonts, and a visually appealing color scheme.

## Style and Design

- **Typography:** The app uses the Poppins font from Google Fonts for a modern and readable typography.
- **Color Scheme:** The app utilizes a blue color scheme, with gradient backgrounds and visually appealing contrasts for key information.
- **Icons:** Material Design icons are used to enhance usability and provide an intuitive user experience.
- **Layout:** The app features a clean and organized layout with ample spacing and padding for a visually balanced design.
- **Cards:** The app uses cards with rounded corners and shadows to create a sense of depth and hierarchy, separating different sections of information.

---

## Completed Task: Credit Simulation Bug Fix & UI/UX Refinement

This task focused on fixing a critical calculation bug in the credit simulation feature and significantly improving the user experience of the results screen based on direct feedback.

**Initial Problem:**

1.  A bug was identified in `SimulationProvider` where `pokokHutang` (principal debt) was calculated incorrectly, leading to inaccurate simulation results.
2.  The results screen layout was confusing. The detailed calculation table was hidden within a popup, while a less-detailed summary card was displayed on the main screen, which was counter-intuitive for the user.

**Resolution Steps:**

1.  **Bug Fix:** The formula in `SimulationProvider` was corrected. `pokokHutang` is now accurately calculated by subtracting `dpMurni` from `otr`.
2.  **UI/UX Overhaul:** The `SimulasiKreditResultsScreen` was restructured to improve clarity and usability.
3.  **Layout Swap:** The detailed calculation table (`_buildOriginalTable`) is now the primary content on the results screen, providing immediate and comprehensive information to the user.
4.  **Enhanced Sharing:** The visually appealing and colorful summary card (`ShareableResultCard`) was moved into the "Share Preview" popup. This ensures that the shared image is concise, attractive, and perfect for communication.
5.  **Code Modernization:** Ran `flutter analyze` and resolved all identified issues. Specifically, deprecated `.withOpacity()` calls were replaced with the modern and recommended `.withAlpha()` method, ensuring code quality.
6.  **Finalization:** The project was cleaned using `flutter clean`, and a final release APK was built using `flutter build apk`, preparing the application for distribution.
