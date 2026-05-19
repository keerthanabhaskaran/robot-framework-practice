*** settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../resources/common.robot
Suite Setup  Setup Session

*** Test Cases ***
delete new user 
    ${response}=    DELETE On Session    jsonplaceholder    /users/1
    Should Be Equal As Numbers    ${response.status_code}    200
    log    ${response.json()}