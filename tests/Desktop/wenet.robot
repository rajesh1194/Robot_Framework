*** Settings ***
Library    SeleniumLibrary
Library    RPA.Windows
Library    RPA.Desktop
Resource   ../../resources/winsec_popup_handler.robot


*** Variables ***
${EDGE_DRIVER_PATH}    C:/Program Files/Leapwork/Studio/msedgedriver.exe
${URL}                 https://adextr00.de.festo.net/XTimer/Prod
${PASSWORD}    !FestoAugust202508
${USERNAME}    LT4T7014


*** Test Cases ***
Open Edge In Incognito
    [Documentation]    Open Microsoft Edge in incognito mode using SeleniumLibrary
    # Create Edge options
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].EdgeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --inprivate
    # Open Edge browser
    Open Browser    ${URL}    Edge    options=${options}    executable_path=${EDGE_DRIVER_PATH}
    Maximize Browser Window
    Sleep    5
    winsec_popup_handler.Handle Windows Security Popup    ${USERNAME}    ${PASSWORD}


