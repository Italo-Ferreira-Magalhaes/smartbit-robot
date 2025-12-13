*** Settings ***
Documentation    Ações e elementos da tela My Body

Library    AppiumLibrary

*** Keywords ***
Send weigth and heigth
    [Arguments]    ${account}

    Wait Until Page Contains    Registre ou atualize suas medidas                       5s

    Input Text       xpath=//android.widget.EditText[@resource-id="weight"]             ${account}[weight]
    Input Text       xpath=//android.widget.EditText[@resource-id="height"]             ${account}[height]
    Click Element    xpath=//android.widget.TextView[@text="Enviar minhas medidas"]