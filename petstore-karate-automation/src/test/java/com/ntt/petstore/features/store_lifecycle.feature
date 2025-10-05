@Store
Feature: Ciclo de Vida Completo de Órdenes en PetStore
  Como automatizador de NTT
  Quiero validar el ciclo completo de una orden (Crear, Consultar, Eliminar, Validar Eliminación)
  Para garantizar el correcto funcionamiento del API Store

  Background:
    * url 'https://petstore.swagger.io/v2'

  @CicloCompleto
  Scenario: Ciclo de vida completo de una orden
    # 1. CREAR LA ORDEN (POST)
    Given path 'store/order'
    And request
      """
      {
        "id": 0,
        "petId": 15,
        "quantity": 3,
        "shipDate": "2025-10-20T12:00:00.000Z",
        "status": "placed",
        "complete": true
      }
      """
    When method POST
    Then status 200
    And match response.id == '#present'
    And match response.id == '#number'
    And match response.status == 'placed'
    And match response.petId == 15
    And match response.quantity == 3
    * def orderId = response.id
    * print 'Orden creada con ID:', orderId

    # 2. VALIDAR LA ORDEN CREADA (GET)
    Given path 'store/order', orderId
    When method GET
    Then status 200
    And match response.id == orderId
    And match response.status == 'placed'
    And match response.petId == 15
    And match response.quantity == 3
    And match response.complete == true
    * print 'Orden consultada exitosamente con ID:', orderId

    # 3. ELIMINAR LA ORDEN (DELETE)
    Given path 'store/order', orderId
    When method DELETE
    Then status 200
    * print 'Orden eliminada con ID:', orderId

    # 4. VALIDAR QUE LA ORDEN FUE ELIMINADA (GET - debe retornar 404)
    Given path 'store/order', orderId
    When method GET
    Then status 404
    * print 'Validación exitosa: La orden', orderId, 'no existe (404)'