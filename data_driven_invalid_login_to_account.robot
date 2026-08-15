*** Settings ***
Resource    shopping.resource
Test Setup    web.Precondition: Open Browser And Maximize    ${AUTOMATIONEXERCISE_URL}    ${BROWSER_CHROME}
Test Teardown    web.Postcondition: Close Browser


*** Test Cases ***
Data Driven Invalid Login
    [Documentation]    Авторизация с невалидными данными
    [Template]    Invalid Login
    # 1.Валидный логин и невалидный пароль
    ${LOGIN}    ivnalid_password
    # 2.Невалидный логин и валидный пароль
    invalid_login@gmail.com    ${PASSWORD}
    # 3.Невалидный логин и невалидный пароль
    invalid_login@gmail.com    ivnalid_password

*** Keywords ***
Invalid Login
    [Documentation]    Авторизация с невалидными данными
    [Arguments]    ${login}    ${password}
    shopping.Accept Cookie    # принимаем куки если они есть
    shopping.Open Singup/Login    # Переходим на страницу авторизации с главной
    shopping.Arguments Enter Login and Password
    ...    ${login}
    ...    ${password}
    shopping.Invalid Login Check
