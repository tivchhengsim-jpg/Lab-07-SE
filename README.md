# Lab 07 — UML and Use Case Diagrams

## Project

**Student:** TIV Chhengsim - SAY Ratanakpanha - VONG Bunly - SENG Monika - SAMRETH Sreysoth

**System:** ITC Campus Library System

**Course:** Software Engineering — Chapter 07

**Diagram tool:** PlantUML 1.2026.10

**Java:** JDK 25

## Project Structure

```text
Lab-07-SE/
├── README.md
├── actors.md
├── tools/
│   └── plantuml.jar
├── diagrams/
│   ├── hello.puml
│   ├── hello.png
│   ├── context.puml
│   ├── context.png
│   ├── library-v1.puml
│   └── library-v1.png
└── specs/
```

## How to Render Diagrams

From the repository root, run:

```bash
java -jar tools/plantuml.jar -Playout=smetana -tpng diagrams/hello.puml
```

To render another diagram, replace `hello.puml` with the desired PlantUML source file.

For example:

```bash
java -jar tools/plantuml.jar -Playout=smetana -tpng diagrams/context.puml
```

This generates the corresponding PNG image in the `diagrams/` directory.

---

## Task 0 — Setup

- Verified Java 25.
- Downloaded and verified PlantUML.
- Created the required project folders.
- Created `hello.puml`.
- Successfully generated `hello.png`.

---

## Task 1 — Actors and System Boundary

Identified the actors who interact with the ITC Campus Library System and defined the system boundary.

### Actors Identified

| ID | Actor | Kind | Classification |
|---|---|---|---|
| A1 | Member (Student, Staff) | Person | Primary |
| A2 | Librarian | Person | Primary |
| A3 | Visitor (anonymous) | Person | Primary |
| A4 | University IdP | System | Supporting |
| A5 | CampusPay | System | Supporting |
| A6 | Mail relay | System | Supporting |

### System Boundary

The system boundary is named **Campus Library System**.

**Inside the system:**
- Book catalogue and copy management.
- Borrowing and returning books.
- Loan management and due dates.
- Book reservations and reservation holds.
- Fine calculation and fine management.
- Fine payment coordination.
- Loan extensions and fine waivers.
- Email notification logic.
- Member account information and catalogue search.

**Out of scope:**
- Managing University IdP accounts.
- Processing refunds inside CampusPay.
- Purchasing new book titles.
- Delivering emails through the university mail relay.
- Managing kiosk hardware.

### Actor Classification Decisions

- **Self-service kiosk:** Not an actor because it is an access channel or user interface, not an independent user role.
- **Time:** Not an actor because due-date reminders are triggered automatically by the system's internal schedule.
- **Anonymous visitor:** A primary actor because visitors can search the catalogue without authentication.

### Deliverables

| File | Description |
|---|---|
| `actors.md` | Actor identification, classification, system boundary, and scope |
| `diagrams/context.puml` | PlantUML source for the context diagram |
| `diagrams/context.png` | Exported context diagram |

---

## Task 2 — First Use Case Diagram

The first use case diagram identifies the main user goals of the Campus Library System. It contains 10 use cases derived from requirements R1–R10.

### Use Case Catalogue

| ID | Use Case Name | Primary Actor | Goal | Requirements |
|---|---|---|---|---|
| UC-01 | Borrow book | Member | Borrow an available book using a university card at a desk terminal or self-service kiosk. | R1, R4, R10 |
| UC-02 | Return book | Member | Return a borrowed book and close the loan immediately. | R2, R10 |
| UC-03 | Reserve book | Member | Reserve a book that is currently on loan and receive a notification when it becomes available. | R3, R10 |
| UC-04 | Pay fine | Member | Pay outstanding library fines online through CampusPay. | R4, R5, R10 |
| UC-05 | Search catalogue | Member, Visitor | Search the library catalogue for books and their availability. | R9 |
| UC-06 | View my account | Member | View current loans, reservations, and outstanding fines. | R9, R10 |
| UC-07 | Manage catalogue | Librarian | Add titles and copies, update book details, and withdraw damaged copies. | R6 |
| UC-08 | Extend loan | Librarian | Extend a member's loan period and record the reason. | R7 |
| UC-09 | Waive fine | Librarian | Waive a member's fine and record the reason. | R7 |
| UC-10 | Send due-date reminders | System-triggered | Automatically send members email reminders two days before their loan due dates. | R8 |

### Supporting Actors

- **University IdP:** Authenticates members through their university cards.
- **CampusPay:** Processes online fine payments.
- **Mail relay:** Delivers reservation and due-date notification emails.

### Diagram Design

The first use case diagram uses:
- A system boundary named Campus Library System.
- Primary actors positioned on the left.
- Supporting actors positioned on the right.
- Use cases named using verb + object.
- Plain associations between actors and use cases.

Only associations are used in this first version. Relationships such as `<<include>>`, `<<extend>>`, and actor generalization will be introduced in Task 3.

### Deliverables

| File | Description |
|---|---|
| `diagrams/library-v1.puml` | PlantUML source for the first use case diagram |
| `diagrams/library-v1.png` | Exported first use case diagram |

---

## Task 3 — Include, Extend and Generalization

The updated use case diagram is in [PlantUML source](diagrams/library-v2.puml) and [PNG](diagrams/library-v2.png).

Student and Staff inherit Member's six associations because R1–R10 give both roles the same library services. Visitor retains its own association with Search catalogue, which is available without authentication. The five member workflows that require authentication share Authenticate. University IdP supports that use case directly.

Return book closes the loan independently of payment. If a fine is outstanding, Pay fine may be invoked at the `fine outstanding` extension point. Member can also pay a fine later through the direct Pay fine association.

| Relationship | From → To | Reason | Alternative considered |
|---|---|---|---|
| `<<include>>` | Borrow book → Authenticate | The system verifies the member who will hold the loan. | A direct University IdP association would repeat the authentication dependency. |
| `<<include>>` | Return book → Authenticate | The system verifies the member returning the borrowed item. | Inline authentication would duplicate the shared behavior. |
| `<<include>>` | Reserve book → Authenticate | The reservation must belong to a verified member so the system can place the hold and notify them. | Guest reservation would lack a verified member account for the hold. |
| `<<include>>` | Pay fine → Authenticate | The system verifies the member before accessing outstanding fines and initiating payment through CampusPay. | A direct University IdP association would obscure the shared authentication step. |
| `<<include>>` | View my account → Authenticate | Current loans, reservations, and fines are private to the authenticated member. | Anonymous access would expose private account details. |
| `<<extend>>` | Pay fine → Return book | Payment is optional at the `fine outstanding` extension point. The return closes the loan whether or not payment occurs. | An include from Return book to Pay fine would require payment on every return. |
| Actor generalization | Student → Member | A student inherits all six member associations. | Separate direct associations for Student would duplicate the same permissions. |
| Actor generalization | Staff → Member | A staff member inherits the same six member associations. | A staff-only association would require a separate stakeholder requirement. |
| Rejected `<<include>>` | Search catalogue → Authenticate | R9 allows anonymous catalogue search. | Requiring Authenticate on every search would remove anonymous access. |
| Rejected use-case generalization | Pay online / Pay at desk → Pay fine | R5 specifies online payment through CampusPay. R1–R10 supply no desk payment workflow from which to identify shared behavior and meaningful specializations. | Use a single Pay fine use case for the payment flow defined in R5. |

---

## Task 4 — Use Case Specifications

Created detailed use case specifications for
three core workflows of the Campus Library System.

### Specifications

| ID | Use Case | Specification |
|---|---|---|
| UC-01 | Borrow book | [Specification](specs/UC-01-borrow-book.md) |
| UC-02 | Return book | [Specification](specs/UC-02-return-book.md) |
| UC-04 | Pay fine | [Specification](specs/UC-04-pay-fine.md) |

Each specification includes:

- Identification and actors.
- Preconditions.
- Trigger.
- Main success scenario.
- Alternative and exception flows.
- Postconditions.
- Business rules.
- Use case relationships.

### Gherkin Acceptance Scenarios

The [UC-01 Borrow book feature](specs/UC-01-borrow-book.feature)
contains five acceptance scenarios:

1. Successfully borrow an available book.
2. Borrowing blocked due to outstanding fines.
3. Borrowing an unavailable book.
4. Authentication fails.
5. Borrowing with fines exactly at the limit.

### Consistency with Task 3

- Borrow book, Return book, and Pay fine include Authenticate.
- Pay fine extends Return book at the "fine outstanding"
  extension point.
- Returning a book closes the loan independently of payment.
- CampusPay processes online fine payments.

---

## Tools and Technologies

- **Java:** JDK 25
- **Diagram tool:** PlantUML 1.2026.10
- **Diagram format:** PlantUML (`.puml`)
- **Export format:** PNG
- **Version control:** Git and GitHub


## Task 5 — Traceability and Review

### 1. Requirements Traceability

The requirements traceability matrix is documented in [traceability.md](traceability.md).

It maps requirements R1–R10 to use cases UC-01–UC-11 and identifies existing and planned acceptance tests.

### 2. UML Diagram Review

The UML review is documented in [review.md](review.md).

It identifies 13 issues in the flawed use-case diagram, including incorrect actors, relationships, arrow directions, and system boundaries, with proposed corrections.

### 3. Final Use-Case Diagram

The final use-case diagram is available in:

- [PlantUML source](diagrams/library-final.puml)
- [Rendered PNG](diagrams/library-final.png)

The diagram includes 11 use cases, actor generalization, authentication relationships, and the conditional fine-payment extension.

### 4. Validation

The UML diagrams are written in PlantUML (`.puml`) and exported as PNG images.

**Requirements:**
- Visual Studio Code
- PlantUML extension (jebbs)

**To generate and validate a diagram:**
1. Open a `.puml` file in VS Code.
2. Press `Alt + D` to preview the diagram.
3. Open the Command Palette (`Ctrl + Shift + P`).
4. Select **PlantUML: Export Current Diagram**.
5. Choose PNG format.

**Validation result:** The final diagram was successfully rendered and syntax-checked without errors.

The generated diagrams are available in the `diagrams/` folder. The local `tools/plantuml.jar` file is not required when using the VS Code PlantUML extension.