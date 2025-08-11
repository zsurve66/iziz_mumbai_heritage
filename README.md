# Mumbai Heritage Walk - Mini Tour Flutter App

This Flutter app delivers a guided tour experience for the **Mumbai Heritage Walk – Fort Precinct** using the izi.TRAVEL public API.

---

## Features Completed

- Fetch and display **tour metadata** and detailed information.
- Search tours by name and list multiple tour results.
- Display a **scrollable list of stops** with images, titles, and short descriptions.
- Show a **detail screen** for each full descriptions, gallery images, and audio playback for narrations.
- Implement **audio player** with play/pause controls.
- Clean architecture with clear separation between **Data**, **Domain**, and **Presentation** layers.
- State management using **Provider**.
- Included **unit tests** for API and provider logic.
- Included **widget tests** for core UI components.
- Attractive, user-friendly **UI/UX** focusing on usability and responsiveness.
- Proper **error handling** and loading indicators.

## Project Structure & Architecture

The app follows a modular and maintainable architecture with clear separation of concerns:

- **API Client (`ApiClient`)**  
  Handles HTTP requests with headers, timeout, and response processing.

- **Repository (`TourRepositoryImpl`)**  
  Wraps the API client to perform tour-related data operations, including search by name and fetching tour details.

- **Provider (`SearchProvider`)**  
  Manages app state for searching tours, handles loading and errors, and provides navigation to detail screens.

- **UI Layer**  
  Composed of Flutter widgets and screens that present search UI, tour list, and detailed stop views, including audio playback.

This architecture supports scalability, easier testing, and code reuse.


---

## **📌 Author**
👤 **[Ziyad Surve]**  
📧 [zsurve16@gmail.com]
---

## **⭐ Contributing**
Contributions are welcome! Feel free to **fork** this repository and submit a **pull request**.
