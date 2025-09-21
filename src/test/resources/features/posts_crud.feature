Feature: Posts CRUD Operations

  @regression @posts
  Scenario: Delete a post
    Given I have the API endpoint "/posts/1"
    When I send a "DELETE" request
    Then the response status code should be 200
    And the response should match JSON file "delete_response.json"

  @regression @posts
  Scenario: Update post with PATCH
    Given I have the API endpoint "/posts/1"
    When I send a "PATCH" request with JSON file "patch_post.json"
    Then the response status code should be 200
    And the response should match JSON file "patch_post_response.json"