Feature: UC-01 Borrow book
  As a library member
  I want to borrow an available book
  So that I can use library resources

  Background:
    Given the member has a valid university card

  Scenario: Successfully borrow an available book
    Given the member has outstanding fines of 0.00
    And the book copy is available
    When the member authenticates successfully
    And requests to borrow the book copy
    Then the system creates a new loan
    And the due date is 28 days after the borrowing date
    And the book copy is marked as on loan
    And the system displays a borrowing confirmation

  Scenario: Borrowing blocked due to outstanding fines
    Given the member has outstanding fines of 12.00
    And the book copy is available
    When the member authenticates successfully
    And requests to borrow the book copy
    Then the system rejects the borrowing request
    And informs the member about the outstanding fines
    And no loan is created
    And the book copy remains available

  Scenario: Borrowing an unavailable book
    Given the member has outstanding fines of 0.00
    And the book copy is already on loan
    When the member authenticates successfully
    And requests to borrow the book copy
    Then the system rejects the borrowing request
    And informs the member that the book is unavailable
    And no new loan is created

  Scenario: Authentication fails
    Given the book copy is available
    When the member attempts to authenticate
    And the University IdP rejects authentication
    Then the system displays an authentication error
    And the borrowing request is rejected
    And no loan is created

  Scenario: Borrowing with fines exactly at the limit
    Given the member has outstanding fines of 10.00
    And the book copy is available
    When the member authenticates successfully
    And requests to borrow the book copy
    Then the system creates a new loan
    And the due date is 28 days after the borrowing date
    And the book copy is marked as on loan
