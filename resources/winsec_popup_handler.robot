*** Settings ***
Documentation    Handles Windows Security popup when accessing a secure URL in Edge browser.
Library    RPA.Windows
Library    RPA.Desktop


*** Variables ***



*** Keywords ***
Handle Windows Security Popup
    [Arguments]    ${USERNAME}    ${PASSWORD}
    
    Sleep    5s
    Control Window    Windows Security
    ${sent}=    Run Keyword And Return Status    RPA.Windows.Send Keys    name:Username    keys=${USERNAME}
    Run Keyword If    ${sent}    Run Keywords    Sleep    1s    
    ...    AND    RPA.Windows.Send Keys    name:Password and id:PasswordField_2    keys={CTRL}v    
    ...    AND    Sleep    3s    
    ...    AND    RPA.Windows.Click    name:OK

    Run Keyword If    not ${sent}    Run Keywords
    ...    RPA.Windows.Set Mouse Movement    name:Cancel and type:button
    ...    AND    RPA.Windows.Send Keys    keys={TAB}
    ...    AND    RPA.Windows.Send Keys    keys={ENTER}
    ...    AND    Sleep    2s
    ...    AND    RPA.Windows.Send Keys    keys={ENTER}
    ...    AND    RPA.Desktop.Set Clipboard Value    ${PASSWORD}
    ...    AND    Control Window    Windows Security
    ...    AND    RPA.Windows.Send Keys    name:Username    keys=${USERNAME}
    ...    AND    Sleep    1s
    ...    AND    RPA.Windows.Send Keys    name:Password and id:PasswordField_2    keys={CTRL}v
    ...    AND    Sleep    3s
    ...    AND    RPA.Windows.Click    name:OK
    Sleep    10s