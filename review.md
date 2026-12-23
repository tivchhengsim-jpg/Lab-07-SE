# Lab-07 — Task 5: Review of `library-draft`

## Review basis

The teacher describes a colleague's flawed `library-draft.puml` in the Task 5 instructions. This review assesses **that described draft**, not the teammates' `library-v2.puml`. Since the flawed diagram is supplied as a **text description**, the findings below refer to the described elements and relationships; they do not claim to have inspected a rendered original file.

## UML review findings

| # | Mistake in the flawed diagram | UML / use-case rule broken | Concrete fix |
|---|---|---|---|
| 1 | **Database** appears as an actor even though it is part of the system's internal implementation. | Actors represent **external roles/systems** that interact with the subject, not internal storage components (actor checklist, slide 3). | Remove `Database` as an actor. Model persistent storage in the implementation design, not the use-case diagram. |
| 2 | **Kiosk** is drawn as an actor, although it is a channel/terminal through which a member uses the library. | Actors model user or external-system **roles**, not interaction channels (slide 3). | Remove `Kiosk` as an actor; capture desk/kiosk as access channels in the use-case specifications. |
| 3 | **Bob (head librarian)** is drawn as a separate actor from the librarian role. | Use-case actors describe **roles rather than named people** (slide 3). | Replace `Bob (head librarian)` with the appropriate role, such as `Librarian`, unless an independently justified role is required. |
| 4 | **Student** and **Staff** are unrelated actors; the stated design gives no shared **Member** parent. | Actor generalization should represent shared behavior, with the hollow triangle directed toward the **general actor** (slide 4). | Add `Member` as the general actor, and generalize `Student` and `Staff` to `Member` with triangles pointing to `Member`. |
| 5 | **Login** uses `<<include>>` arrows to all other use cases, including Borrow and Return, even though the intended shared behavior is **Authenticate**. | An `<<include>>` arrow points **from the base use case to the included use case**; shared mandatory functionality should be modeled once (slide 4). | Represent the shared function as `Authenticate` and point only relevant base use cases **to** it, e.g., `Borrow book ..> Authenticate : <<include>>`. |
| 6 | **Borrow book** points to **Scan card** using `<<extend>>`, treating a required step as an optional extension. | `<<extend>>` models conditional/optional behavior, not ordinary required workflow steps (slide 4). | Record card scanning/authentication as a step of Borrow or use `Borrow book ..> Authenticate : <<include>>` when authentication is mandatory. |
| 7 | **Return book** uses `<<include>>` to **Pay fine**, implying every return requires payment. | `<<include>>` represents behavior always required by its base use case; overdue fines are conditional (slide 4). | If included in scope, model an overdue/fine extension, with the extension **pointing to** `Return book` and an extension condition; keep `Pay fine` as a separately initiated member goal. |
| 8 | **Pay fine → Calculate fine → Update loan table → Send email** are connected as a chain of `<<include>>` relationships to show chronological order. | A use-case diagram expresses **user goals and reusable behavior**, not activity ordering or low-level functional decomposition (slides 2 and 4). | Keep `Pay fine` as the user goal; move calculation, database updates and notification ordering into the use-case scenario or an activity diagram. |
| 9 | **Click borrow**, **Print receipt**, **Update loan table**, and **Send email** appear as separate goal-level use cases. | Use cases should describe a meaningful **actor goal**, not every UI or implementation step (slide 2). | Put these operations in the appropriate Borrow, Return, or notification scenarios, unless one is independently requested as a user goal. |
| 10 | The draft draws a generalization triangle at **Student** instead of the shared **Member** role. | In UML generalization, the hollow triangle points to the **parent/generalized actor** (slide 4). | Reverse the triangle to point at `Member` (from both Student and Staff). |
| 11 | There is **no properly named system boundary**; a dashed rectangle labelled `Version 3` is used instead. | Use cases belong inside a clearly named **system boundary** (slide 1). | Draw a solid system rectangle named `Campus Library System`, with use cases inside and external actors outside. |
| 12 | **Search** is not connected to any actor, while **Email Server** is placed on the left and connected to **Student**. | Primary actors must be connected to the goals they initiate; supporting systems should connect to the relevant use case, not directly to another actor (slides 3 and 5). | Connect `Member` or `Visitor` to `Search catalogue`; place `Email Server` as a supporting external actor and connect it to the notification-related use case (if in scope). |
| 13 | The draft contains **14 ellipses and 21 arrows**, with no use-case IDs. | Diagrams should be **readable at a glance**, avoid needless detail, and identify use cases consistently (slides 5–6). | Remove implementation-step ellipses and excess arrows, assign IDs such as `UC-01`, and keep only justified relationships. |

## Summary of corrections to carry into the final diagram

- Keep the subject boundary named **Campus Library System** and model actors as **external roles**.
- Use a **Member** parent when Student and Staff share behavior; point generalization arrows at the parent.
- Ensure `<<include>>` is used only for mandatory shared behavior and `<<extend>>` only for conditional extensions, with the correct direction.
- Keep use cases at the **actor-goal** level; move implementation details and sequencing into specifications.
- Connect each relevant initiating actor to its goal, label use cases consistently, and keep the diagram readable.

## Source

Lab-07 instructions, Task 5: **“The flawed diagram to review (described in text)”** and the teacher's **“Expected output (excerpt of review.md)”**. The listed slide numbers follow that provided review checklist.
a