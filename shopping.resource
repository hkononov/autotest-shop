*** Settings ***
Documentation       Кейворды для automationexercise.com

Resource            ../web.resource
Resource            ../../locators/shopping_locators.resource


*** Keywords ***
Accept Cookie
    [Documentation]    Принять куки

    Run Keyword And Ignore Error    Wait Until Element Is Visible    locator=${ACCEPT_COOKIE_BTN}
    Run Keyword And Ignore Error    Click Element    locator=${ACCEPT_COOKIE_BTN}

Open Products
    [Documentation]    Открыть список товаров и проверить, что он открыт

    Wait Until Element Is Visible    locator=${PRODUCTS_BTN}
    Click Element    locator=${PRODUCTS_BTN}
    Wait Until Element Is Visible    locator=${FEATURES_ITEMS}
    Element Should Be Visible    locator=${FEATURES_ITEMS}

View First Product
    [Documentation]    Открыть карточку первого товара и проверить, что карточка открылась

    Wait Until Element Is Visible    locator=${VIEW_PRODUCT_1}
    Scroll Element Into View    locator=${VIEW_PRODUCT_1}
    Click Element    locator=${VIEW_PRODUCT_1}
    Wait Until Element Is Visible    locator=${PRODUCT_INFORMATION}
    Element Should Be Visible    locator=${PRODUCT_INFORMATION}

Add To Cart
    [Documentation]    Добавить товар в корзину и проверить, что отобразилось модально окно

    Wait Until Element Is Visible    locator=${ADD_TO_CART_BTN}
    Element Should Be Visible    ${ADD_TO_CART_BTN}
    Click Element    locator=${ADD_TO_CART_BTN}
    Wait Until Element Is Visible    locator=${MODAL_WINDOW}
    Element Should Be Visible    locator=${MODAL_WINDOW}

View Cart
    [Documentation]    Открыть корзину через модальное окно и проверить содержимое

    Wait Until Element Is Visible    locator=${MODAL_WINDOW}
    Click Element    locator=${VIEW_CART_BTN}

    Location Should Contain    /view_cart
    Title Should Be    Automation Exercise - Checkout

    Element Should Be Visible    locator=${TABLE_RESPONSIVE}
    Element Should Be Visible    locator=${PRODUCT_DETAILS_IN_TABLE_RESPONSIVE}
    Element Text Should Be    locator=${QUANTITY_IN_TABLE_RESPONSIVE}    expected=1

Open Singup/Login
    [Documentation]    Открыть форму авторизации с главной

    Wait Until Element Is Visible    locator=${SINGAP_LOGIN}
    Click Element    locator=${SINGAP_LOGIN}    # Переходим на страницу авторизации с главной

Enter Login
    [Documentation]    Ввести логин
    Wait Until Element Is Visible    ${INPUT_LOGIN}
    Input Text    locator=${INPUT_LOGIN}   text=${LOGIN}

Enter Password
    [Documentation]    Ввести пароль
    Wait Until Element Is Visible    ${INPUT_PASSWORD}
    Input Password    locator=${INPUT_PASSWORD}    password=${PASSWORD}

Login Check
    [Documentation]    Нажать кнопку login и проверить, что авторизация прошла  
    Click Element    locator=${LOGIN_BUTTON}
    Element Should Be Visible    locator=${FA_USER}

Arguments Enter Login and Password
    [Documentation]    Ввести пары логин и пароль
    [Arguments]    ${login}    ${password}
    Wait Until Element Is Visible    ${INPUT_LOGIN}
    Input Text    locator=${INPUT_LOGIN}    text=${login}
    Input Password    locator=${INPUT_PASSWORD}    password=${password}

Invalid Login Check
    [Documentation]    Нажать Login и проверить, что отображено сообщение, что логин или пароль неверны
    Click Element    locator=${LOGIN_BUTTON}
    Wait Until Element Is Visible    locator=${MESSAGE_INCORRECT}
    Element Should Be Visible    locator=${MESSAGE_INCORRECT}