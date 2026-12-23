# Lab-07 — Task 5: Requirements Traceability and Review

**System:** ITC Campus Library System
**Sources reviewed:** `README.md` (Task 2 use-case catalogue and Task 3 relationships), `diagrams/library-v2.puml`, `specs/UC-01-borrow-book.md`, `specs/UC-02-return-book.md`, `specs/UC-04-pay-fine.md`, and `specs/UC-01-borrow-book.feature`.

> **Reading the matrix:** `x` means that the use case supports the requirement. `UC11` is **Authenticate**, the shared supporting use case in `library-v2.puml`. An empty cell means there is no documented mapping. Test class names below are **proposed JUnit 6 classes**, not existing executable tests. The only existing acceptance-test artifact found is the UC-01 Gherkin `.feature` file.

## 1. Forward traceability: Requirement → Use Case → Test

| Req | UC01 | UC02 | UC03 | UC04 | UC05 | UC06 | UC07 | UC08 | UC09 | UC10 | UC11 | Test class (JUnit 6, planned) |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| R1 | x | | | | | | | | | | | `BorrowBookTest` |
| R2 | | x | | | | | | | | | | `ReturnBookTest` |
| R3 | | x (7a) | x | | | | | | | | | `ReserveBookTest`, `ReturnBookTest` |
| R4 | x (4a) | x (5a) | | x | | | | | | | | `BorrowBookTest`, `ReturnBookTest`, `PayFineTest` |
| R5 | | | | x | | | | | | | | `PayFineTest` |
| R6 | | | | | | | x | | | | | `ManageCatalogueTest` |
| R7 | | | | | | | | x | x | | | `ExtendLoanTest`, `WaiveFineTest` |
| R8 | | | | | | | | | | x | | `DueDateReminderTest` |
| R9 | | | | | x | x | | | | | | `SearchCatalogueTest`, `ViewAccountTest` |
| R10 | x | x | x | x | | x | | | | | x | `AuthenticationTest`, protected-use-case tests |

### Requirement summaries and evidence

These summaries come from the **project's use-case catalogue and specifications**; they are not represented as verbatim quotations from the original teacher requirements.

| Req | Requirement summary | Supporting evidence |
|---|---|---|
| R1 | Borrow an available book using a university card; the standard due date is 28 days later. | `README.md` UC-01; `specs/UC-01-borrow-book.md` steps 3–9 |
| R2 | Return a borrowed copy, close its active loan, and update availability. | `README.md` UC-02; `specs/UC-02-return-book.md` |
| R3 | Reserve unavailable books; a returned reserved copy is held for three days. | `README.md` UC-03; `specs/UC-02-return-book.md` extension 7a |
| R4 | Charge 0.50 per overdue day and block borrowing when outstanding fines exceed 10.00. | UC-01 extension 4a; UC-02 extension 5a; UC-04 specification |
| R5 | Pay fines online through CampusPay and update the balance only after confirmed payment. | `README.md` UC-04; `specs/UC-04-pay-fine.md` |
| R6 | Maintain catalogue titles and copies; withdraw damaged copies. | `README.md` UC-07 |
| R7 | Allow a librarian to extend loans and waive fines, recording a reason. | `README.md` UC-08, UC-09 |
| R8 | Send due-date email reminders two days before the due date. | `README.md` UC-10 |
| R9 | Search the catalogue (including anonymously) and view a member's account. | `README.md` UC-05, UC-06 |
| R10 | Authenticate protected member workflows through University IdP. | `library-v2.puml` includes to UC11; `README.md` Task 3 |

## 2. Backward traceability: Use Case → Requirement

| Use case | Supporting requirement(s) | Existing specification / scenarios |
|---|---|---|
| UC-01 Borrow book | R1, R4, R10 | Detailed specification **and** five Gherkin scenarios |
| UC-02 Return book | R2, R3, R4, R10 | Detailed specification; no separate `.feature` file |
| UC-03 Reserve book | R3, R10 | Diagram/catalogue only; no detailed specification or `.feature` file |
| UC-04 Pay fine | R4, R5, R10 | Detailed specification; no separate `.feature` file |
| UC-05 Search catalogue | R9 | Diagram/catalogue only |
| UC-06 View my account | R9, R10 | Diagram/catalogue only |
| UC-07 Manage catalogue | R6 | Diagram/catalogue only |
| UC-08 Extend loan | R7 | Diagram/catalogue only |
| UC-09 Waive fine | R7 | Diagram/catalogue only |
| UC-10 Send due-date reminders | R8 | Diagram/catalogue only |
| UC-11 Authenticate | R10 | Supporting use case in `library-v2.puml`; no independent specification/test |

## 3. Use Case → Test: proposed JUnit 6 scenario methods

**Status key:** `Gherkin written` = textual acceptance scenario exists in `.feature`; `TODO` = proposed test method has not been implemented as JUnit 6 code. No Java test suite was present in the supplied archive.

| Test class | Planned scenario methods | Current evidence |
|---|---|---|
| `BorrowBookTest` | `mainSuccessScenario`, `ext2aCardRejected`, `ext4aFineAboveLimit`, `ext5aCopyUnavailable`, `fineExactlyAtLimitAllowed` | **Gherkin written** for these five behaviors; **JUnit TODO** |
| `ReturnBookTest` | `mainSuccessScenario`, `ext4aNoActiveLoan`, `ext5aLateReturnCreatesFine`, `ext7aReservationHeldThreeDays`, `returnWithoutFinePaymentStillClosesLoan` | Specified in `UC-02-return-book.md`; **JUnit TODO** |
| `ReserveBookTest` | `reserveUnavailableBook`, `notifyWhenBookAvailable`, `holdExpiresAfterThreeDays` | **TODO** |
| `PayFineTest` | `confirmedPaymentReducesBalance`, `failedPaymentPreservesBalance`, `paymentCancellationDoesNotReopenReturn` | Specified in UC-04; **JUnit TODO** |
| `SearchCatalogueTest` | `visitorCanSearchWithoutLogin`, `memberCanSeeAvailability` | **TODO** |
| `ViewAccountTest` | `memberSeesLoansReservationsAndFines`, `anonymousAccessRejected` | **TODO** |
| `ManageCatalogueTest` | `librarianAddsAndUpdatesCopy`, `damagedCopyIsWithdrawn` | **TODO** |
| `ExtendLoanTest` | `librarianExtendsLoanWithReason`, `unauthorizedExtensionRejected` | **TODO** |
| `WaiveFineTest` | `librarianWaivesFineWithReason`, `unauthorizedWaiverRejected` | **TODO** |
| `DueDateReminderTest` | `sendsReminderTwoDaysBeforeDueDate`, `doesNotSendEarlyReminder`, `handlesMailRelayFailure` | **TODO**; use a fixed `Clock` to control time |
| `AuthenticationTest` | `validUniversityIdpAuthentication`, `rejectedCardBlocksProtectedAction` | Failure behavior in UC-01 `.feature`; **JUnit TODO** |

## 4. Findings: completeness checks

### Forward (R → UC)

- **R1–R10 each have at least one documented supporting use case.** There is no confirmed forward-traceability gap in the files reviewed.
- **R3:** The reservation hold is supported by UC-03 and also the **7a pending-reservation** alternative flow of UC-02. This is why both cells are marked.
- **R4:** Borrowing blocks on excess fines (UC-01), returning can create a fine (UC-02), and paying a fine is UC-04.

### Backward (UC → R)

- **UC-01 through UC-10 have supporting requirements** in the project's Task 2 catalogue. **UC-11 Authenticate** is justified by R10 and the Task 3 include relationships.
- No ungrounded use case was identified in `library-v2.puml`. This conclusion concerns the **team's current diagram**, not the teacher's deliberately flawed `library-draft` example.

### UC → Test

- The supplied project has **one Gherkin feature file**, `specs/UC-01-borrow-book.feature`, with **five scenarios**. These are written acceptance scenarios, **not executed JUnit 6 tests**.
- **UC-02–UC-11 do not have separate acceptance feature files or implemented JUnit tests in the supplied archive.** Their test methods above are proposed work, so do not report them as passed.
- Specific gaps include an **on-time return without a fine** (UC-02), **three-day reservation hold** (UC-03/UC-02), **confirmed versus failed payment** (UC-04), **anonymous catalogue search** (UC-05), and **reminder timing** (UC-10).

## 5. Review outcome

The requirements-to-use-cases mapping is documented, and every use case has a supporting requirement. The main outstanding gap is **test specification / implementation coverage outside UC-01**. This matrix lists **planned JUnit 6 test classes and methods**, as requested by the Task 5 starter; implementing/running those tests is a separate activity and is **not claimed here**.
