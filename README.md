# Lab 07 — UML and Use Case Diagrams

## Project
**Student:** TIV Chhengsim - SAY Ratanakpanha - VONG Bunly - SENG Monika - SAMRETH Sreysoth

**System:** ITC Campus Library System

**Course:** Software Engineering — Chapter 07

**Diagram tool:** PlantUML 1.2026.10

**Java:** JDK 25

## Project Structure

- `tools/` — PlantUML JAR
- `diagrams/` — UML source files (`.puml`) and exported images (`.png`)
- `specs/` — Use case specifications and Gherkin scenarios

## How to Render Diagrams

From the repository root, run:

```bash
java -jar tools/plantuml.jar -Playout=smetana -tpng diagrams/hello.puml
```

This generates `diagrams/hello.png`.

## Task 0 — Setup

- Verified Java 25.
- Downloaded and verified PlantUML.
- Created the required project folders.
- Created `hello.puml`.
- Successfully generated `hello.png`.
