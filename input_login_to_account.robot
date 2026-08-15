*** Settings ***
Resource    shopping.resource
Test Setup    web.Precondition: Open Browser And Maximize    ${AUTOMATIONEXERCISE_URL}    ${BROWSER_CHROME}
Test Teardown    web.Postcondition: Close Browser



*** Test Cases ***
Login To Account
    [Documentation]    Обычная авторизация c валидными логином и поралем

    shopping.Accept Cookie    # Принимаем куки если они есть
    shopping.Open Singup/Login    # Переходим на страницу авторизации с главной
    shopping.Enter Login    # Вводим логин
    shopping.Enter Password    # Вводим пароль
    shopping.Login Check    # Нажимае кнопку залогиниться и проверяем, сто авторизация