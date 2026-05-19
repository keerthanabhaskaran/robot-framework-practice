*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
failed login
    Open Browser    https://the-internet.herokuapp.com/login    chrome
    Title Should Be    The Internet
    Input Text    id=username    tomsmith123
    Input Text    id=password    SuperSecretPassword!123
    Click Button    xpath=//button[@type='submit']
    Element Should Be Visible    xpath=//div[@class='flash error']
    Close Browser