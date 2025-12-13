*** Settings ***
Documentation    Ações e Elementos da Login Page

Variables    ../Env.py

Library    Browser

*** Keywords ***
Go to login page

    Go To    url=${BASE_URL}/login


Submit login form
    [Arguments]    ${email}    ${password}

    Fill Text    css=input[name=email]       ${email}
    Fill Text    css=input[name=password]    ${password}

    Click        css=button[type=submit]
    #Click        css=button >> text=Entrar