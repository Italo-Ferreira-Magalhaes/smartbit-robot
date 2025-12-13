*** Settings ***
Documentation    Cenários de Testes de Login SAC

Resource    ../resources/Base.resource

Test Setup        Start session
Test Teardown     Take Screenshot

*** Test Cases ***
Deve logar como Gestor de Academia
    [Tags]    temp
    Go to login page
    Submit login form    sac@smartbit.com    pwd123
    User is logged in    sac@smartbit.com

Não deve logar com senha incorreta
    Go to login page
    Submit login form    sac@smartbit.com    abc123
    Toast should be      As credenciais de acesso fornecidas são inválidas. Tente novamente!

Não deve logar com usuário não cadastrado
    Go to login page
    Submit login form    404@smartbit.com    pwd123
    Toast should be      As credenciais de acesso fornecidas são inválidas. Tente novamente!

Tentativa de login com dados incorretos
    [Template]    Login with verify notice
    
    ${EMPTY}              ${EMPTY}    Os campos email e senha são obrigatórios.
    admin@smartbit.com    ${EMPTY}    Os campos email e senha são obrigatórios.
    ${EMPTY}              pwd123      Os campos email e senha são obrigatórios.
    www.teste.com.br      pwd123      Oops! O email informado é inválido
    admin#smartbit.com    pwd123      Oops! O email informado é inválido
    adminsmartbit         pwd123      Oops! O email informado é inválido
    admin3847djdf         pwd123      Oops! O email informado é inválido
    @smartbit.com         pwd123      Oops! O email informado é inválido
    admin.fhgj@smart      pwd123      Oops! O email informado é inválido



*** Keywords ***
Login with verify notice
    [Arguments]    ${email}    ${password}    ${output_message}

    Go to login page
    Submit login form    ${email}    ${password}
    Notice should be    ${output_message}