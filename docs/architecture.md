# SmartLab AI Ultimate — Architecture

## Clean Architecture Layers

### Presentation
- Pages (UI screens)
- Widgets (reusable UI components)
- Theme (Cyberpunk Material 3)
- Navigation (sidebar-based)

### Domain
- Models (Mosfet, Resistor, Capacitor, etc.)
- UseCases (business logic)
- Repository Interfaces

### Data
- SQLite (local persistence)
- Datasheet Parser
- AI Engine
- Inventory Manager

### Core
- Math Engine (expressions, root finding, DFT)
- Unit Converter
- Image Cache
- Graph Engine (SOA, Bode, Nyquist, Thermal)
- PDF Generator
- Plugin Loader

## Dependency Rule
Inner layers must not depend on outer layers.
