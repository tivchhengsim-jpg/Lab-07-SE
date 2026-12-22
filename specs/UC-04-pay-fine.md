# UC-04 — Pay fine

## 1. Identification

- ID: UC-04
- Name: Pay fine
- Primary actor: Member (Student, Staff)
- Supporting actors: University IdP, CampusPay
- Scope: Campus Library System
- Level: User goal
- Requirements: R4, R5, R10

## 2. Preconditions

- The member has a valid university card.
- The member has an outstanding fine.

## 3. Trigger

The member chooses to pay an outstanding fine
online or during the book return process.

## 4. Main Success Scenario

1. The member initiates a fine payment request.
2. The system performs the included Authenticate
   use case through the University IdP.
3. The system retrieves and displays the
   outstanding fine balance.
4. The member confirms the payment.
5. The system sends the payment request to CampusPay.
6. The member completes the payment through CampusPay.
7. CampusPay confirms the successful payment.
8. The system records the payment and updates
   the outstanding fine balance.
9. The system displays the payment confirmation.

## 5. Alternative and Exception Flows

### 2a. Authentication fails

1. The system informs the member that
   authentication failed.
2. The payment request is rejected.
3. The fine balance remains unchanged.

### 3a. No outstanding fine

1. The system informs the member that there
   is no outstanding fine to pay.
2. The use case ends without a payment.

### 4a. Member cancels payment

1. The system cancels the payment request.
2. The fine balance remains unchanged.

### 7a. Payment fails

1. CampusPay reports an unsuccessful payment.
2. The system informs the member that payment failed.
3. The fine balance remains unchanged.
4. The member may initiate another payment request.

### 7b. CampusPay is unavailable

1. The system informs the member that the payment
   service is temporarily unavailable.
2. The payment cannot be confirmed.
3. The fine balance remains unchanged until
   successful payment is confirmed.

## 6. Postconditions

### Success guarantee

- The successful payment is recorded.
- The outstanding fine balance is updated.
- The borrowing restriction is removed if the
  outstanding balance is 10.00 or below.

### Minimal guarantee

- The fine balance is not reduced without
  successful payment confirmation from CampusPay.
- A previously closed loan remains closed
  regardless of the payment result.

## 7. Business Rules

- The member must be authenticated.
- Online fine payments are processed by CampusPay.
- Borrowing is blocked when outstanding fines
  exceed 10.00.
- Fine payment is optional during book returns.
- A fine balance is updated only after successful
  payment confirmation.

## 8. Relationships

- UC-04 includes Authenticate.
- UC-04 extends UC-02 Return book at the
  extension point "fine outstanding".
- CampusPay supports UC-04.
- Student and Staff inherit the Member actor's
  association with UC-04.
  
