*** Settings ***
Documentation    Suite de testes de login

Resource    ../resources/Base.resource

Test Setup       Start session
Test Teardown    Finish session

*** Test Cases ***
Deve logar com o CPF e IP

    ${data}    Get Json fixture    login

    Insert Membership    ${data}

    Signin with document    ${data}[account][cpf]
    User is logged in
    
Não deve logar com cpf não cadastrado
    Signin with document    86423583005
    Popup have text    Acesso não autorizado! Entre em contato com a central de atendimento

Não deve logar com cpf inválido
    Signin with document    86423583001
    Popup have text    CPF inválido, tente novamente

Não deve logar sem informar CPF
    Signin with document    ${EMPTY}
    Popup have text    Informe o número do seu CPF

