*** Settings ***
Resource    shopping.resource
Test Setup    web.Precondition: Open Browser And Maximize    ${AUTOMATIONEXERCISE_URL}    ${BROWSER_CHROME}
Test Teardown    web.Postcondition: Close Browser


*** Test Cases ***
Shopping
    [Documentation]    Проверяем типичный пользовательский сценарий добавления товара

    shopping.Accept Cookie
    shopping.Open Products
    shopping.View First Product
    shopping.Add To Cart
    shopping.View Cart