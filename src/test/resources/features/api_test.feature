Feature: REST API Testing with JSON files

  @smoke
  Scenario: Test POST API with JSON input and response validation
    Given I have the API endpoint "/posts"
    When I send a POST request with JSON file "request.json"
    Then the response should match JSON file "response.json"
    And the response status code should be 201

  @regression
  Scenario: Test GET API
    Given I have the API endpoint "/posts/1"
    When I send a GET request
    Then the response should match JSON file "get_response.json"
    And the response status code should be 200

  @regression
  Scenario: Test PUT API with JSON input
    Given I have the API endpoint "/posts/1"
    When I send a PUT request with JSON file "put_request.json"
    Then the response should match JSON file "put_response.json"
    And the response status code should be 200