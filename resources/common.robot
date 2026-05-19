*** settings ***
Library    RequestsLibrary
Library    collections

*** Variables ***
${baseurl}    https://jsonplaceholder.typicode.com 

*** Keywords ***
setup session
    create Session    jsonplaceholder    ${baseurl}    verify=${False}    disable_warnings=${True}
