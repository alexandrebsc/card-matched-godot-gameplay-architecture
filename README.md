# CardMatched — Screen-Driven Game Architecture in Godot

CardMatched is a cross-platform 2D puzzle game built with Godot, structured around a screen-driven architecture and designed to handle multiple gameplay modes, UI flows, and progression rules without devolving into monolithic scripts.

Although the domain is a matching puzzle game, the project’s main value lies in its software architecture: scene composition, separation of concerns, reusable components, and state-driven navigation.

> ℹ️ Visual and audio assets were partially removed to keep the repository lightweight.  
> The focus of this project is code organization, architecture, and flow, not visual polish.

## 🚀 Deployment

This project has been deployed and is publicly accessible at:

https://peculiardotdev.itch.io/card-matched

The deployment allows users to interact with the application and validate the core functionality without requiring a local setup.
It serves as a proof of completion and demonstrates the project in a real execution environment.

## 🎯 Project Goals

- Screen-based application architecture  
- Clean navigation and lifecycle management  
- Separation between UI, gameplay logic, and configuration  
- Extensible challenge/gameplay modes  
- Reusable UI and utility components  
- Maintainability as the number of features grows  

## 🧠 Design Constraints & Architectural Decisions

This project is implemented using **Godot Engine and GDScript**, which imposes different architectural constraints compared to ecosystems that provide stronger compile-time or static-analysis guarantees (e.g. Java, C++, or Python with static type checking tools).

### Runtime-Oriented Design

GDScript does not provide:
- Interfaces or abstract classes
- Compile-time enforcement of contracts
- Advanced static analysis tooling

As a result, **many design validations necessarily occur at runtime rather than compile time**.


### How These Constraints Are Addressed

- **Explicit documentation of intent**  
  Key variables and behaviors that must be provided by child scenes or subclasses are clearly documented via comments, indicating:
  - when values must be set
  - who is responsible for setting them
  - how they affect gameplay flow

- **Fail-fast runtime validation**  
  Required configurations (e.g. challenge-related parameters) are validated early using runtime assertions, ensuring:
  - incorrect setups fail immediately
  - errors are loud and easy to diagnose
  - invalid states do not silently propagate

- **Intentional centralization of responsibilities**  
  Gameplay orchestration, async flow control, and UI coordination are centralized in a single controller to:
  - reduce complexity during iteration
  - simplify debugging of asynchronous behavior
  - keep gameplay logic deterministic and predictable

  In a larger or long-lived project, these responsibilities would be further decomposed into specialized controllers.

- **Serialized asynchronous execution**  
  To prevent race conditions and inconsistent state transitions, asynchronous gameplay actions are queued and executed in a controlled, sequential manner. This design prioritizes correctness and stability over maximal parallelism.

### Trade-offs

This approach favors:
- clarity over strict abstraction
- runtime safety over compile-time guarantees
- predictable execution over architectural purity

These trade-offs are **intentional** and aligned with best practices for medium-sized Godot projects, particularly those involving complex asynchronous gameplay flows.


## 🧠 High-Level Architecture

The application is organized around:
- A single application entry point  
- Multiple independent screens, each responsible for one concern  
- Shared utility and UI components  
- Challenge-specific gameplay logic implemented via composition  

Navigation and state progression are handled via explicit scene transitions.

## 🚀 Application Entry Point

**scenes/main/main.tscn**  
**scenes/main/main.gd**

Responsibilities:
- Bootstraps the game
- Initializes global systems (audio, configuration)
- Loads the initial screen (main menu)
- Acts as the parent for all subsequent screen transitions

No gameplay or UI logic lives here.

## 🖥️ Screen System

**scenes/screens/screen.tscn**  
**scenes/screens/screen.gd**

Defines the base screen abstraction.  
Each screen encapsulates its own UI and logic and represents a single application state.

## 📂 Main Screens

- Main Menu  
- Challenge Selection  
- Gameplay  
- Settings  
- Wiki  
- Points  
- Donation  

Each screen is implemented as its own scene and script pair.

## 🎮 Gameplay Architecture

### Base Gameplay

**gameplay_screen.gd** defines shared behavior:
- Board initialization
- Card setup
- Match evaluation
- Score and move tracking

### Challenge Implementations

Each challenge mode has its own gameplay script:
- Classic Rush
- Every Move Counts
- Remember It All

This avoids branching logic and allows new modes to be added independently.

## 🃏 Card System

Key files:
- **card_sprite.gd** — card behavior and state
- **random_card_sprite.gd** — animation/background cards
- **cards_constants.gd** — card configuration

Cards emit events; higher-level systems decide outcomes.

## 🔁 Match Flow

1. Player selects a card  
2. Card emits a selection signal  
3. Gameplay screen processes the selection  
4. Match logic is evaluated  
5. State and UI are updated  

Cards never directly manipulate other cards or UI elements.

## 🎚️ UI & Reusable Components

Reusable UI elements and popups are shared across screens and contain no gameplay logic.

## 🔊 Audio System

Centralized audio controller:
- Background music
- Sound effects
- Global audio state

## 📚 Tutorials & Progress Tracking

Tutorial constants and save data ensure onboarding is shown only when needed.

## ⚠️ Limitations

- Basic test scripts are present, but test coverage is limited and not production-grade
- No analytics
- Assets partially removed
- Architecture optimized for clarity over performance

## 🔮 Possible Improvements

- Add production-grade tests
- Introduce analytics
- Explicit state machine
- Performance profiling

## 📄 License

This project is licensed under the **MIT License**.  
Feel free to explore, modify, and learn from it.

## 👤 Author

Developed by Alexandre as a demonstration of software architecture, component design, and complexity management in an interactive system.
