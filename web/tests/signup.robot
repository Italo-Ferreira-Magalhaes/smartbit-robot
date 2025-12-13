*** Settings ***
Documentation    Cenários de teste de pré-cadastro de clientes


Resource    ../resources/Base.resource

Test Setup        Start session
Test Teardown     Take Screenshot


*** Test Cases ***
# Deve iniciar o cadastro do cliente

#     ${account}    Get Fake Account

#     Submit signup form    ${account}
#     Verify welcome message

Deve iniciar o cadastro do cliente fixo
    ${data}    Get Json fixture    memberships    create

    # ${account}    Create Dictionary
    # ...    name=Jedi Prime
    # ...    email=Jedieusou@yahoo.com
    # ...    cpf=45430095095

    Delete Account By Email    ${data}[account][email]

    Submit signup form valid    ${data}
    Verify welcome message

# Campo nome deve ser obrigatório
#     [Tags]    required

#     ${account}    Create Dictionary
#     ...    name=${EMPTY}
#     ...    email=italo@test.com.brbr
#     ...    cpf=15621416007

#     Submit signup form    ${account}
#     Notice should be    Por favor informe o seu nome completo

# Campo email deve ser obrigatório
#     [Tags]    required

#     ${account}    Create Dictionary
#     ...    name=Italo Ferreira
#     ...    email=${EMPTY}
#     ...    cpf=15621416007

#     Submit signup form    ${account}
#     Notice should be    Por favor, informe o seu melhor e-mail

# Campo cpf deve ser obrigatório
#     [Tags]    required

#     ${account}    Create Dictionary
#     ...    name=Italo Ferreira
#     ...    email=italo@test.com.brbr
#     ...    cpf=${EMPTY}

#     Submit signup form    ${account}
#     Notice should be    Por favor, informe o seu CPF

# Email no formato incorreto
#     [Tags]    inv

#     ${account}    Create Dictionary
#     ...    name=Italo Ferreira
#     ...    email=italo#test.com.brbr
#     ...    cpf=15621416007

#     Submit signup form    ${account}
#     Notice should be    Oops! O email informado é inválido

# CPF no formato incorreto
#     [Tags]    inv

#     ${account}    Create Dictionary
#     ...    name=Italo Ferreira
#     ...    email=italo@test.com.brbr
#     ...    cpf=1485695708a

#     Submit signup form    ${account}
#     Notice should be    Oops! O CPF informado é inválido

Tentativa de pré-cadastro
    [Template]        Attempt signup
    
    ${EMPTY}          papito@gmail.com       15621416007     Por favor informe o seu nome completo
    Italo Ferreira    ${EMPTY}               15621416007     Por favor, informe o seu melhor e-mail
    Italo Ferreira    papito@gmail.com       ${EMPTY}        Por favor, informe o seu CPF
    Italo Ferreira    italo#test.com.brbr    15621416007     Oops! O email informado é inválido
    Italo Ferreira    papito@gmail.com       1485695708a     Oops! O CPF informado é inválido



*** Keywords ***
Attempt signup
    [Arguments]    ${name}    ${email}    ${cpf}    ${output_message}

    ${account}    Create Dictionary
    ...    name=${name}
    ...    email=${email}
    ...    cpf=${cpf}

    Submit signup form invalid   ${account}
    Notice should be    ${output_message}
    Take Screenshot