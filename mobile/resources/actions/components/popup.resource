*** Settings ***
Documentation    Ações e Elementos do componente Pop Up

Library    AppiumLibrary

*** Keywords ***
Popup have text
    [Arguments]    ${target}
    ${element}    Set Variable    xpath=//android.widget.TextView[@resource-id="android:id/message"]

    Wait Until Element Is Visible    ${element}    5s
    Element Text Should Be    ${element}    ${target}