Feature: Account API

  Background:
    * url baseUrl
    * def auth = callonce read('auth.feature')
    * def token = auth.token
    * header Authorization = 'Bearer ' + token


  Scenario: Criar usuário com sucesso
    * def random = java.util.UUID.randomUUID().toString()
    * def userName = 'user_' + random

    Given path '/Account/v1/User'
    And request
  """
  {
    "userName": "#(userName)",
    "password": "Password@123"
  }
  """
    When method POST
    Then assert responseStatus == 201 || responseStatus == 200
    And match response contains { userID: '#string' }

    * def userId = response.userID


  Scenario: Criar usuário com falha (senha fraca)
    Given path '/Account/v1/User'
    And request
  """
  {
    "userName": "userFail",
    "password": "123"
  }
  """
    When method POST
    Then assert responseStatus == 401 || responseStatus == 404

  Scenario: Deletar usuário inexistente (falha)
    Given path '/Account/v1/User/11111111-1111-1111-1111-111111111111'
    When method DELETE
    Then match responseStatus !=201

