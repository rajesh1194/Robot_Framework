*** Settings ***
Documentation     All the page objects and keywords of login page
Library           Browser
Library           SeleniumLibrary
Variables         locators/locators.py
Resource          winsec_popup_handler.robot

*** Variables ***
${EDGE_DRIVER_PATH}    C:/Program Files/Leapwork/Studio/msedgedriver.exe

*** Keywords ***
Login_FestoVirtualAssistant 
    [Arguments]    ${username}    ${password}    ${browser}   ${url}    ${headless}
    
    IF    ${headless}
    # Headless: use Browser library
        New Browser    chromium    headless=${headless}
        New Context
        New Page   ${url}   wait_until=load
        Sleep    3

        ${is_visible}=    Run Keyword And Return Status    Browser.Wait For Elements State    ${CookiesPopupAcceptButton}    visible    timeout=10
        IF    ${is_visible}
            Browser.Click    ${CookiesPopupAcceptButton}
        END
        Browser.Wait For Elements State    ${LoginSSOButton}     visible    timeout=10
        Browser.Take Screenshot
        Browser.Click    ${LoginSSOButton}
        Sleep    3

        Browser.Wait For Elements State    ${LoginUserIdInputBox}     visible    timeout=20
        Browser.Click    ${LoginUserIdInputBox}
        Browser.Fill Text    ${LoginUserIdInputBox}    ${username}@festo.net
        Browser.Take Screenshot
        Browser.Click    ${LoginNextButton}

        ${is_visible}=    Run Keyword And Return Status    Browser.Wait For Elements State    ${LinuxPasswordInputBox}    visible    timeout=20
        IF    ${is_visible}
            Browser.Click    ${LinuxPasswordInputBox}
            Browser.Fill Text    ${LinuxPasswordInputBox}    ${password}
            Browser.Click    ${LinuxSubmitButton}
        END

        Browser.Wait For Elements State    ${UserProfileButton}     visible    timeout=20
        Browser.Take Screenshot
    ELSE
        # Non-headless: use Selenium/Edge and handle Windows Security popup
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].EdgeOptions()    sys, selenium.webdriver
        Call Method    ${options}    add_argument    --inprivate
        SeleniumLibrary.Open Browser    ${url}    Edge    options=${options}    executable_path=${EDGE_DRIVER_PATH}
        Maximize Browser Window

        ${is_visible}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${CookiesPopupAcceptButton}    10s
        IF    ${is_visible}
            SeleniumLibrary.Click Element    ${CookiesPopupAcceptButton}
        END

        SeleniumLibrary.Wait Until Element Is Visible    ${LoginSSOButton}    10s
        SeleniumLibrary.Capture Page Screenshot
        SeleniumLibrary.Click Element    ${LoginSSOButton}

        SeleniumLibrary.Wait Until Element Is Visible    ${LoginUserIdInputBox}    20s
        SeleniumLibrary.Click Element    ${LoginUserIdInputBox}
        SeleniumLibrary.Input Text    ${LoginUserIdInputBox}    ${username}@festo.net
        SeleniumLibrary.Capture Page Screenshot
        SeleniumLibrary.Click Element    ${LoginNextButton}

        Sleep    5
        Handle Windows Security Popup    ${username}    ${password}
    END

