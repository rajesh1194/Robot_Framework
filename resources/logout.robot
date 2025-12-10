*** Settings ***
Documentation     All the page objects and keywords of logout page
Library           Browser
Variables         locators/locators.py

*** Variables ***

*** Keywords ***
Logout_FestoVirtualAssistant 
    Wait For Elements State    ${UserProfileButton}     visible    timeout=10
    Click      ${UserProfileButton}
    Sleep    1
    Take Screenshot
    Click      ${LogoutButton}
    Wait For Elements State    ${LoginSSOButton}     visible    timeout=30
    Take Screenshot