# Actors and boundary - Campus Library System

## Candidates

| Noun from R1-R10 | Actor / inside / not an actor | Reason |
|---|---|---|
| Student | Actor | Students interact with the system to borrow, return, reserve books, pay fines, and view their accounts. |
| Staff | Actor | Staff members use the same library services as students. |
| Librarian | Actor | Librarians manage the catalogue, extend loans, and waive fines. |
| Book | Inside | Books and their copies are managed by the Campus Library System. |
| Loan | Inside | The system creates, tracks, and closes loans. |
| Fine | Inside | The system calculates and manages fines. |
| Reservation | Inside | The system manages book reservations and their status. |
| Kiosk | Not an actor | A kiosk is an interface or access channel, not an independent user role or external system. |
| Database | Inside | The database stores information managed by the system. |
| University IdP | Actor | An external system that authenticates members using their university cards. |
| CampusPay | Actor | An external system that processes online fine payments. |
| Mail relay | Actor | An external system that delivers notification emails. |
| Library director | Not an actor | The director is a stakeholder but does not directly interact with the system. |
| Anonymous visitor | Actor | Visitors can search the catalogue without authentication. |

## Actors

| Id | Actor | Kind (person/system) | Primary / supporting | Goals or service | From |
|---|---|---|---|---|---|
| A1 | Member (Student, Staff) | person | primary | Borrow books, return books, reserve books, pay fines, and view loans, reservations, and fines. | R1-R5, R9 |
| A2 | Librarian | person | primary | Manage catalogue, extend loans, and waive fines. | R6, R7 |
| A3 | Visitor (anonymous) | person | primary | Search the catalogue without authentication. | R9 |
| A4 | University IdP | system | supporting | Authenticate members using their university cards through OpenID Connect. | R1, R10 |
| A5 | CampusPay | system | supporting | Process online fine payments. | R5 |
| A6 | Mail relay | system | supporting | Deliver notification emails. | R8 |

## Boundary: "Campus Library System"

### Inside
- Member authentication integration logic.
- Book catalogue and copy management.
- Borrowing and returning books.
- Loan management and due dates.
- Book reservations and reservation holds.
- Fine calculation and fine management.
- Fine payment coordination.
- Loan extension and fine waiver management.
- Email notification logic.
- Member account information and search functionality.

### Out of scope (with reason)

1. **Managing University IdP accounts:** The university identity provider manages user accounts and authentication credentials, not the library system.
2. **Processing refunds inside CampusPay:** CampusPay is an external payment provider responsible for payment processing.
3. **Purchasing new book titles:** Purchasing decisions and procurement are library administrative activities outside the system.
4. **Delivering emails:** The university mail relay is responsible for actual email delivery; the library system only prepares and sends notification requests.
5. **Managing kiosk hardware:** Kiosks are access devices and their hardware maintenance is outside the Campus Library System.


## Actor Classification Decisions

### Is the self-service kiosk an actor?

No. The self-service kiosk is an access channel or user interface through which members interact with the Campus Library System. It does not have its own independent goal or provide an external service. Therefore, the Member is the actor, not the kiosk.

### Is Time an actor?

No. Time is not a person or an external system that interacts with the Campus Library System. The due-date reminder is triggered automatically based on the system's internal schedule. Therefore, Time is not an actor.

### Is the anonymous visitor an actor?

Yes. An anonymous visitor is a primary actor because they interact with the Campus Library System to search the catalogue. Authentication is not required for this functionality.
