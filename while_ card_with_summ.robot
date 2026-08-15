*** Settings ***
Resource    shopping.resource
Test Setup    web.Precondition: Open Browser And Maximize    ${AUTOMATIONEXERCISE_URL}    ${BROWSER_CHROME}
Test Teardown    web.Postcondition: Close Browser
Library    String

*** Test Cases ***
Card Summ
    [Documentation]    Набираем рандомные шмотки пока сумма в корзине не превысит лимит

    shopping.Accept Cookie    # принимаем куки если они есть
    shopping.Open Products    #открываем каталог со всеми шмотками
    
        ${sum_card}=    Set Variable    0

        WHILE    ${sum_card} < 2000
            @{items}=    Get WebElements    locator=//a[contains(@href,"/product_details/")]
            ${random_item}=    Evaluate    random.choice($items)    modules=random
            Scroll Element Into View    ${random_item}
            Sleep    5s
            Click Element    locator=${random_item}
            Sleep    5s
            Click Element    locator=${ADD_TO_CART_BTN}
            Wait Until Element Is Visible    locator=${MODAL_WINDOW}
            Click Element    locator=${VIEW_CART_BTN}
            
            Wait Until Element Is Visible    locator=//p[@class="cart_total_price"]
            @{prices}=    Get WebElements    locator=//p[@class="cart_total_price"]
            ${count}=    Get Length    ${prices}
            ${i}=    Set Variable    0
            ${sum_card}=    Set Variable    0

            WHILE    ${i}<${count}
                ${price_text}=    Get Text    ${prices}[${i}]
                ${price}=    Remove String Using Regexp    ${price_text}    \\D
                ${sum_card}=    Evaluate        ${sum_card} + ${price}
                ${i}=    Evaluate    ${i} + 1 
            END
            shopping.Open Products
        END
    Log To Console    Финальная сумма корзины: ${sum_card}