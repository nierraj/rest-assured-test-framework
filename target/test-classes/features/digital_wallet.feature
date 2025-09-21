Feature: Digital Wallet API Testing

  @smoke @wallet
  Scenario: Check wallet balance
    Given I have the API endpoint "/wallet/balance"
    When I send a "GET" request
    Then the response status code should be 200
    And the response should match JSON file "wallet_balance_response.json"
    And the response time should be less than 2000 ms

  @regression @wallet
  Scenario: Add money to wallet
    Given I have the API endpoint "/wallet/add-money"
    When I send a "POST" request with JSON file "add_money.json"
    Then the response status code should be 200
    And the response should match JSON file "add_money_response.json"

  @regression @wallet
  Scenario: Transfer money between wallets
    Given I have the API endpoint "/wallet/transfer"
    When I send a "POST" request with JSON file "transfer_money.json"
    Then the response status code should be 200
    And the response should match JSON file "transfer_money_response.json"

  @regression @wallet
  Scenario: Get transaction history
    Given I have the API endpoint "/wallet/transactions"
    When I send a "GET" request
    Then the response status code should be 200
    And the response should match JSON file "transactions_response.json"
    And the response time should be less than 3000 ms

  @regression @wallet
  Scenario: Withdraw money from wallet
    Given I have the API endpoint "/wallet/withdraw"
    When I send a "POST" request with JSON file "withdraw_money.json"
    Then the response status code should be 200
    And the response should match JSON file "withdraw_money_response.json"