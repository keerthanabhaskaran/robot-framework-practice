*** settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../resources/common.robot
Suite Setup  Setup Session

*** Test Cases ***
Get single user 
    ${response}=    GET On Session    jsonplaceholder    /users/1
    Should Be Equal As Numbers    ${response.status_code}    200