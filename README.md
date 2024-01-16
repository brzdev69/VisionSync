# VisionSync

A powerful framework designed for orchestrating graphical rendering, system state management, and structured data handling across complex applications. VisionSync provides a unified system for interfacing with the operating system, managing visual states, and processing external data streams within a unified, high-performance environment.

## Features

**Graphical Orchestration & Rendering**
*   **Engine-Based Rendering:** Utilizes a core rendering engine (`graphics/engine_renderer.swift`) paired with structured state management (`graphics/graphics_state.swift`) to handle all visual output.
*   **Screen Processing:** Allows for granular inspection of system states, including low-level screen parsing (`screen_parser.swift`) and snapshot tools (`graphics/engine_png_dump.swift`).
*   **Menu Bar Integration:** Direct interaction with operating system interfaces through views like `menu_bar_view.swift`.

**System State and Credential Management**
*   **AppState Management:** Centralized management of complex system states through the core `app_state.swift`.
*   **Credential Services:** Secure abstraction for handling login data and sensitive information via `credential_provider.swift`.
*   **Power Management:** Integration agents (`powermate_agent.swift`) designed for optimizing system power states.

**Structured Data Handling**
*   **Data Persistence:** Tools for defining and retrieving structured historical data, including snapshot timelines (`db/snapshot_timeline_provider.swift`) and shared location data (`db/shared_location_data.swift`).
*   **Workflow Management:** Structured state workflows (`utils/phase_3_workflow.swift`) for complex application processes.
*   **Inspection Tools:** Utilities like a simplified file tree viewer (`utils/ls_tree.swift`) and binary reading extensions.

**Debug and Utility Functions**
*   **Debugging Tools:** Comprehensive utilities for debugging, logging, and operational checks (`utils/johnny_debug.swift`, `utils/johnny_debug_app.swift`).
*   **Language Selection:** Utilities for user interface configuration, such as language selection (`utils/language_selection_editor.swift`).
*   **External Integration:** Modular components for system interaction, such as login scripts (`network/browser_login_scripts.swift`) and external agent processes.

## Setup

VisionSync is built around Swift, leveraging modern development tooling and Docker for environment setup.

**Prerequisites**
*   Swift Compiler environment (e.g., Xcode tools).
*   Docker (for containerized environment setup).

**Installation and Build**

1.  **Clone the Repository:**
    ```bash
    git clone https://github.com/brzdev69/VisionSync.git
    cd VisionSync
    ```

2.  **Build Environment (Docker):**
    The project uses a Dockerfile to ensure a consistent runtime environment.
    ```bash
    docker build -t visionsync .
    ```

3.  **Setup and Run (Example)**
    Dependencies are defined by `pyproject.toml`. Execute the system setup via the main entry point:
    ```bash
    docker run visionsync
    ```

## Project Structure Guide

The framework modules are organized into Core systems, Graphical/Screen utilities, Data layers, Network components, and specialized Utilities.

*   `src/core/`: Contains the fundamental system architecture and state management.
*   `src/graphics/`: Hosts modules responsible for visual rendering and hardware interaction.
*   `src/db/`: Manages all structured, persisted data and timeline providers.
*   `src/network/`: Handles external communications and scripting operations (e.g., browser logins).
*   `src/utils/`: Provides generalized helper functions, data calculators, debugging tools, and workflow orchestration.
*   `tests/`: Includes automated tests spanning data parsing, rendering logic, system interactions, and functional correctness.
*   `dockerfile`, `pyproject.toml`, `project.pbxproj`: System setup and configuration files guiding the development and deployment environment.