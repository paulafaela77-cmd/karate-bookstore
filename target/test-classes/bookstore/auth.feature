Feature: Autenticação BookStore

  Background:
    * url baseUrl

  Scenario: Gerar token
    Given path '/Account/v1/GenerateToken'
    And request
  """
  {
    "userName": "userTest123",
    "password": "Password@123"
  }
  """
    When method POST
    Then status 200
    And match response.token != null

    * def token = response.token
