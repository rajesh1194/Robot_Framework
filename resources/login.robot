*** Settings ***
Documentation     All the page objects and keywords of login page
Library           Browser
Variables         locators/locators.py

*** Variables ***

*** Keywords ***
Login_FestoVirtualAssistant 
    [Arguments]    ${username}    ${password}    ${browser}   ${url}    ${headless}
    
    New Browser    chromium    headless=${headless}
    New Context
    New Page   ${url}   wait_until=load
    Sleep    3

    ${is_visible}=    Run Keyword And Return Status    Wait For Elements State    ${CookiesPopupAcceptButton}    visible    timeout=10
    IF  ${is_visible}
        Click    ${CookiesPopupAcceptButton}
    END
    Wait For Elements State    ${LoginSSOButton}     visible    timeout=10
    Take Screenshot
    Click    ${LoginSSOButton}   
    Sleep    3
    
    Wait For Elements State    ${LoginUserIdInputBox}     visible    timeout=20
    Click    ${LoginUserIdInputBox}
    Fill Text    ${LoginUserIdInputBox}    ${username}@festo.net
    Take Screenshot
    Click    ${LoginNextButton}

    ${is_visible}=    Run Keyword And Return Status    Wait For Elements State    ${LinuxPasswordInputBox}    visible    timeout=20
    IF  ${is_visible}
        Click    ${LinuxPasswordInputBox}
        Fill Text    ${LinuxPasswordInputBox}    ${password}
        Click    ${LinuxSubmitButton}
    END
    
    Wait For Elements State    ${UserProfileButton}     visible    timeout=20
    Take Screenshot



Login_Denodo 
    [Arguments]    ${username}    ${password}    ${browser}   ${url}    ${headless}

    New Browser    chromium    headless=${headless}
    New Context
    New Page   ${url}   wait_until=load
    Sleep    3
    Wait For Elements State    ${DenodoLoginUserIdInputBox}    visible    timeout=10
    Sleep    2
    Click    ${DenodoLoginUserIdInputBox}
    Fill Text    ${DenodoLoginUserIdInputBox}    ${username}
    Fill Text    ${DenodoLoginPasswordIdInputBox}    ${password}
    Take Screenshot
    Click    ${DenodoSignInButton}
    Wait For Elements State    ${DenodoUserProfileButton}     visible    timeout=40
    Take Screenshot