*** Settings ***
Documentation     All the page objects and keywords of login page
Library    SeleniumLibrary
Library    RPA.Windows
Library    RPA.Desktop


*** Variables ***
${URL}    https://adextr00.de.festo.net/XTimer/Prod
${CHROME_DRIVER_PATH}    resources/driver/chromedriver.exe
${PASSWORD}    !FestoAugust202508
${USERNAME}    LT4T7014

*** Test Cases ***
Login_FestoVirtualAssistant 
    
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}     add_argument    --incognito
    ${service}=    Evaluate    sys.modules['selenium.webdriver'].chrome.service.Service(executable_path=r"""${CHROME_DRIVER_PATH}""")    sys, selenium.webdriver
    Create WebDriver    Chrome    options=${options}    service=${service}
    Sleep   3
    Go To    ${URL}
    Sleep    3
    Control Window	Sign in
    RPA.Windows.Send Keys    name:Username    keys=${USERNAME}
    RPA.Windows.Send Keys    keys={TAB}
    RPA.Windows.Send Keys    name:Password   keys=${PASSWORD}
    RPA.Windows.Send Keys    keys={ENTER}
    
    Sleep   5