# UC-01 — Borrow book

## 1. Identification

- ID: UC-01
- Name: Borrow book
- Primary actor: Member (Student, Staff)
- Supporting actor: University IdP
- Scope: Campus Library System
- Level: User goal
- Requirements: R1, R4, R10

## 2. Preconditions

- The member has a valid university card.
- The book copy is registered in the library catalogue.

## 3. Trigger

The member requests to borrow a book at a desk terminal or self-service kiosk.

## 4. Main Success Scenario

1. The member initiates a borrowing request.
2. The system performs the included Authenticate use case through the University IdP.
3. The member scans or identifies the book copy.
4. The system checks the member's outstanding fines.
5. The system verifies that the book copy is available for borrowing.
6. The system creates a new loan for the member.
7. The system assigns a due date 28 days after the borrowing date.
8. The system marks the book copy as on loan.
9. The system displays the borrowing confirmation and due date.

## 5. Alternative and Exception Flows

### 2a. Authentication fails

1. The system informs the member that authentication failed.
2. The borrowing request is rejected.
3. No loan is created.

### 4a. Outstanding fines exceed 10.00

1. The system informs the member that borrowing is blocked.
2. The member must reduce the outstanding fine balance to 10.00 or below before borrowing.
3. No loan is created.

### 5a. Book copy is unavailable

1. The system informs the member that the book copy is unavailable.
2. The borrowing request is rejected.
3. No loan is created.

## 6. Postconditions

### Success guarantee

- A new loan is associated with the member and book copy.
- The loan due date is recorded.
- The book copy is marked as on loan.

### Minimal guarantee

- No new loan is created if borrowing fails.
- Existing loan and book availability records remain unchanged.

## 7. Business Rules

- The member must be authenticated through the University IdP.
- Borrowing is blocked when outstanding fines exceed 10.00.
- Only available book copies may be borrowed.
- The standard loan duration is 28 days.

## 8. Relationships

- UC-01 includes Authenticate.
- Student and Staff inherit the Member actor's association with UC-01.
