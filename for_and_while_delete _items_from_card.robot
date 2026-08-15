*** Settings ***
Resource    shopping.resource
Test Setup    web.Precondition: Open Browser And Maximize    ${AUTOMATIONEXERCISE_URL}    ${BROWSER_CHROME}
Test Teardown    web.Postcondition: Close Browser

*** Variables ***

*** Test Cases ***
Delete Items From Card
    [Documentation]    удаляем товары из корзины, пока она не опустеет

    shopping.Accept Cookie    # принимаем куки если они есть
    shopping.Open Products   # Заходим в магизин


    FOR    ${i}    IN RANGE    50
        @{items}=    Get WebElements    locator=//a[contains(@href,"/product_details/")]
        ${random_item}=    Evaluate    random.choice($items)    modules=random
        Click Element    locator=${random_item}
        shopping.Add To Cart
        Wait Until Element Is Visible    locator=${MODAL_WINDOW}
        Click Element    locator=//button[@class="btn btn-success close-modal btn-block"]
        shopping.Open Products
    END
    Sleep    2s
    Click Element    locator=//a[@href="/view_cart"]
    
    ${delete_button}=    Set Variable    ${True}
    WHILE    ${delete_button}
        Click Element    locator=//a[contains(@class,"cart_quantity_delete")]
        Sleep    0.2s
        ${delete_button}=    Run Keyword And Return Status
        ...    Element Should Be Visible    
        ...    locator=//a[contains(@class,"cart_quantity_delete")]
    END
    
    Element Should Be Visible    locator=//*[contains(text(),"Cart is empty!")]
    Sleep    2s
    

    


