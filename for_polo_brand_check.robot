*** Settings ***
Resource    shopping.resource
Test Setup    web.Precondition: Open Browser And Maximize    ${AUTOMATIONEXERCISE_URL}    ${BROWSER_CHROME}
Test Teardown    web.Postcondition: Close Browser


*** Test Cases ***
Brand Check
    [Documentation]    Проверка соответсвия бренда в карточке шмотки бренду в фильтре
    
    shopping.Accept Cookie    # принимаем куки если они есть
    shopping.Open Products   # Заходим в магизин

    @{brands}=    Get WebElements    locator=//ul[contains(@class,"nav-stacked")]//a    #список брендов в филььтре
    
    FOR    ${brand}    IN    @{brands}    # бренд в списке брендов
        ${brand_name}=    Get Text    ${brand}    # взять название бренда из текста в локаторе бренда в фильтре
        Click Link    locator=${brand}    modifier=COMMAND    # открыть каждый бренд в новом окне через фильтр
        Switch Window    NEW    # перехожу в новое окно с отсортированным по брендам списку
        Wait Until Element Is Visible    locator=//div[@class="breadcrumbs"]//li[@class="active"]    #жду пока не отобразится название бренда в хеддере
        ${block_brand_name}=    Get Text    locator=//div[@class="breadcrumbs"]//li[@class="active"]    #беру назвиние бренда их хеддера
        Should Contain    ${brand_name}     ${block_brand_name}    ignore_case=True    #сравниваю название бренда из названия в списка и из хежжара игнорируя регистр

        @{features_items}=    Get WebElements    locator=//a[contains(@href,"/product_details")]    #список шмоток в бренде
        FOR    ${item}    IN    @{features_items}    #шмотки в списке шмоток брендов
            ${item_brand_name}=    Get Text    locator=//div[@class="breadcrumbs"]//li[@class="active"]    #взять название бренда из хеддера
            Click Link    ${item}    #открываю карточку шмотки
            Wait Until Element Is Visible    locator=//div[contains(@class,"product-information")]    #жду пока не загрузится название бренда в карточке
            ${brand_name_in_card}    Get Text    locator=//div[contains(@class,"product-information")]        #беру название из карточки
            Should Contain    ${brand_name_in_card}    ${item_brand_name}    ignore_case=True  #сравниваю названия их хеддера и из карточки
            Go Back
        END
        
        Switch Window    MAIN  
    END
    