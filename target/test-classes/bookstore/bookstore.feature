Feature: BookStore API

  Background:
    * url baseUrl
    * def auth = callonce read('auth.feature')
    * def token = auth.token
    * header Authorization = 'Bearer ' + token


  Scenario: Listar livros
    Given path '/BookStore/v1/Books'
    When method GET
    Then status 200
    And match response.books != null


  Scenario: Buscar livro por ISBN
    Given path '/BookStore/v1/Books'
    When method GET
    Then status 200
    * def isbn = response.books[0].isbn

    Given path '/BookStore/v1/Book'
    And param ISBN = isbn
    When method GET
    Then status 200
    And match response.isbn == isbn
