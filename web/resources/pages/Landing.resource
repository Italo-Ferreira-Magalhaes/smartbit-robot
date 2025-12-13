*** Settings ***
Documentation    Ações e Elementos da Landing Page

Library    Browser

*** Keywords ***

Submit signup form valid

    [Arguments]    ${data}

    Get Text
    ...    css=#signup h2
    ...    equal
    ...    Faça seu cadastro e venha para a Smartbit!

    Fill Text    id=name         ${data}[account][name]
    Fill Text    id=email        ${data}[account][email]
    Fill Text    id=cpf          ${data}[account][cpf]

    #Click        xpath=//button[text()="Cadastrar"]
    Click        css=button >> text=Cadastrar

Submit signup form invalid

    [Arguments]    ${account}

    Get Text
    ...    css=#signup h2
    ...    equal
    ...    Faça seu cadastro e venha para a Smartbit!

    Fill Text    id=name         ${account}[name]
    Fill Text    id=email        ${account}[email]
    Fill Text    id=cpf          ${account}[cpf]

    #Click        xpath=//button[text()="Cadastrar"]
    Click        css=button >> text=Cadastrar