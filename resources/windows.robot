*** Settings ***
Documentation     All the page objects and keywords of Windows Security Popup
Library           ../libraries/XYGUIInteractionHelper.py

*** Variables ***

*** Keywords ***

Handle Windows Security With Credentials for Edge
    [arguments]     ${username}     ${password}
    Sleep   5
    Click At         810    615
    Sleep   2
    Click At         877    665
    Sleep   2
    Move Mouse To    822    583
    Click At         822    583
    Type Text    ${username} 
    Sleep   2
    #Move Mouse To    758    601
    #Click At         758    601
    XYGUIInteractionHelper.Press_Key   Tab
    Type Text    ${password}
    Sleep   2 
    XYGUIInteractionHelper.Press_Key   Enter
    Sleep   2

Handle Windows Security With Credentials for Chrome
    [arguments]     ${username}     ${password}
    Sleep   4
    Move Mouse To    906    184
    Click At         906    184
    Type Text    ${username} 
    Sleep   2
    #Move Mouse To    908    232
    #Click At         908    232
    #Type Text    ${password}
    #Sleep   2
    #Move Mouse To    977    296
    #Click At         977    296
    #Sleep   2
    XYGUIInteractionHelper.Press_Key   Tab
    Type Text    ${password}
    Sleep   2
    XYGUIInteractionHelper.Press_Key   Enter
    Sleep   2

Handle Windows Security With Credentials for Firefox
    [arguments]     ${username}     ${password}
    Sleep   4
    Move Mouse To    841    226
    Click At         841    226
    Click At         857    204
    Type Text    ${username} 
    Sleep   2
    #Move Mouse To    874    301
    #Click At         874    301
    #Click At         856    277
    #Type Text    ${password}
    #Sleep   2
    #Move Mouse To    1012    351
    #Click At         1012    351
    #Click At         1009    328
    #Sleep   3
    XYGUIInteractionHelper.Press_Key   Tab
    Type Text    ${password}
    Sleep   2
    XYGUIInteractionHelper.Press_Key   Enter
    Sleep   2
