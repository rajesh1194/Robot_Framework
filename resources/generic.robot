*** Settings ***
Documentation   To Validate the Login form
Library    SeleniumLibrary
Test Teardown  Close Browser
*** Variables ***
${URL}                 https://loginpage/

*** Keywords ***
Open the browser     
    Create Webdriver   Edge
    Go To    ${URL}

Close Browser Session
    Close Browser