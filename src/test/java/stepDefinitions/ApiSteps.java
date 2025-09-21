package stepDefinitions;

import io.cucumber.java.en.*;
import io.restassured.RestAssured;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;
import org.junit.Assert;
import utils.ConfigReader;
import java.nio.file.Files;
import java.nio.file.Paths;

public class ApiSteps {
    private RequestSpecification request;
    private Response response;
    private String endpoint;

    @Given("I have the API endpoint {string}")
    public void setEndpoint(String endpoint) {
        this.endpoint = ConfigReader.getProperty("base.url") + endpoint;
        request = RestAssured.given().header("Content-Type", "application/json");
    }

    @When("I send a POST request with JSON file {string}")
    public void sendPostRequest(String jsonFile) throws Exception {
        String requestBody = new String(Files.readAllBytes(
            Paths.get(ConfigReader.getProperty("test.data.path") + jsonFile)));
        response = request.body(requestBody).post(endpoint);
    }

    @When("I send a GET request")
    public void sendGetRequest() {
        response = request.get(endpoint);
    }

    @When("I send a PUT request with JSON file {string}")
    public void sendPutRequest(String jsonFile) throws Exception {
        String requestBody = new String(Files.readAllBytes(
            Paths.get(ConfigReader.getProperty("test.data.path") + jsonFile)));
        response = request.body(requestBody).put(endpoint);
    }

    @When("I send a DELETE request")
    public void sendDeleteRequest() {
        response = request.delete(endpoint);
    }

    @When("I send a {string} request")
    public void sendRequest(String method) {
        switch(method.toUpperCase()) {
            case "GET": response = request.get(endpoint); break;
            case "DELETE": response = request.delete(endpoint); break;
            default: throw new IllegalArgumentException("Unsupported method: " + method);
        }
    }

    @When("I send a {string} request with JSON file {string}")
    public void sendRequestWithBody(String method, String jsonFile) throws Exception {
        String requestBody = new String(Files.readAllBytes(
            Paths.get(ConfigReader.getProperty("test.data.path") + jsonFile)));
        switch(method.toUpperCase()) {
            case "POST": response = request.body(requestBody).post(endpoint); break;
            case "PUT": response = request.body(requestBody).put(endpoint); break;
            case "PATCH": response = request.body(requestBody).patch(endpoint); break;
            default: throw new IllegalArgumentException("Unsupported method: " + method);
        }
    }

    @Then("the response should match JSON file {string}")
    public void validateResponse(String expectedFile) throws Exception {
        String expectedResponse = new String(Files.readAllBytes(
            Paths.get(ConfigReader.getProperty("test.data.path") + expectedFile)));
        Assert.assertEquals(expectedResponse.trim(), response.getBody().asString().trim());
    }

    @Then("the response should contain {string}")
    public void validateResponseContains(String expectedText) {
        Assert.assertTrue(response.getBody().asString().contains(expectedText));
    }

    @Then("the response should have field {string} with value {string}")
    public void validateResponseField(String field, String value) {
        Assert.assertEquals(value, response.jsonPath().getString(field));
    }

    @And("the response status code should be {int}")
    public void validateStatusCode(int statusCode) {
        Assert.assertEquals(statusCode, response.getStatusCode());
    }

    @And("the response time should be less than {int} ms")
    public void validateResponseTime(int maxTime) {
        Assert.assertTrue(response.getTime() < maxTime);
    }
}