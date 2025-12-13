*** Settings ***
Documentation    Ações e elementos da tela Minha Cont

Library    AppiumLibrary

*** Keywords ***
User is logged in
    ${element}    Set Variable    xpath=//android.widget.TextView[@resource-id="myAccountTitle"]
    
    Wait Until Element Is Visible    ${element}    10s
    Element Text Should Be           ${element}    Sua transformação começa aqui!