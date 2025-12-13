*** Settings ***
Documentation    Ações e Elementos do componente de caixa de notificação

Library    Browser

*** Keywords ***

Notice should be
    [Arguments]    ${target}

    ${element}    Set Variable    css=form .notice

    Wait For Elements State
    ...    ${element}
    ...    visible    3s

    Get Text
    ...    ${element}
    ...    equal    ${target}