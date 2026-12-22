# UC-02 — Return book

## 1. Identification

- ID: UC-02
- Name: Return book
- Primary actor: Member (Student, Staff)
- Supporting actor: University IdP
- Scope: Campus Library System
- Level: User goal
- Requirements: R2, R3, R4, R10

## 2. Preconditions

- The member has a valid university card.
- The book copy has an active loan.

## 3. Trigger

The member requests to return a borrowed book.

## 4. Main Success Scenario

1. The member initiates a return request.
2. The system performs the included Authenticate
   use case through the University IdP.
3. The member scans or identifies the book copy.
4. The system retrieves the active loan.
5. The system checks the return date against
   the loan due date.
6. The system closes the loan immediately.
7. The system updates the book copy's availability.
8. The system displays the return confirmation.

## 5. Alternative and Exception Flows

### 2a. Authentication fails

1. The system informs the member that
   authentication failed.
2. The return request is rejected.
3. The loan remains unchanged.

### 4a. No active loan found

1. The system informs the member that no active
   loan exists for the identified book copy.
2. The return request is rejected.

### 5a. Book returned late

1. The system calculates the number of overdue days.
2. The system calculates the fine at 0.50 per day.
3. The system records the fine in the member's account.
4. The flow continues at step 6.

### 7a. Pending reservation exists

1. The system holds the returned book for the
   eligible reservation.
2. The reservation hold period is 3 days.
3. The flow continues at step 8.

### 8a. Fine outstanding

1. The system displays the outstanding fine balance.
2. The member may choose to pay the fine.
3. If the member chooses to pay, UC-04 Pay fine
   is invoked.
4. Otherwise, the return process ends successfully.

## 6. Postconditions

### Success guarantee

- The active loan is closed.
- The book copy's availability is updated.
- Any applicable late-return fine is recorded.

### Minimal guarantee

- If the return fails before the loan is closed,
  the existing loan remains unchanged.
- Failure or cancellation of fine payment does
  not reopen a successfully closed loan.

## 7. Business Rules

- The member must be authenticated.
- Late returns incur a fine of 0.50 per day.
- Returning a book closes the loan immediately.
- Fine payment is optional during the return process.
- Reserved books are held for 3 days.

## 8. Relationships

- UC-02 includes Authenticate.
- UC-04 extends UC-02 at the extension point
  "fine outstanding".
- Student and Staff inherit the Member actor's
  association with UC-02.
