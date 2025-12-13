*** Settings ***
Documentation    Ações e elementos do componente Modal

Library    Browser

*** Keywords ***

Confirm removal
    Wait For Elements State    css=#swal2-title >> text=Confirma a exclusão?
    Click    css=.swal2-confirm
    Wait For Elements State    css=#swal2-title >> text=Confirma a exclusão?
    ...    detached    5s