*** Settings ***
Documentation    Ações e elementos da tela de Login

Library    AppiumLibrary

*** Keywords ***
Signin with document
    [Arguments]    ${cpf}

    Input Text       xpath=//android.widget.EditText[@resource-id="ipAddress"]
    ...    172.17.240.1

    Input Text       xpath=//android.widget.EditText[@resource-id="cpf"]
    ...    ${cpf}
    
    Click Element    xpath=//android.widget.TextView[@text="Entrar"]