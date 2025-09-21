Feature: User Management API Testing

  @smoke @users
  Scenario: Get user details
    Given I have the API endpoint "/users/1"
    When I send a "GET" request
    Then the response status code should be 200
    And the response should match JSON file "user_response.json"
    And the response time should be less than 3000 ms

  @regression @users
  Scenario: Create new user
    Given I have the API endpoint "/users"
    When I send a "POST" request with JSON file "create_user.json"
    Then the response status code should be 201
    And the response should match JSON file "create_user_response.json"