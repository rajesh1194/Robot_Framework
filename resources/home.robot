*** Settings ***
Documentation     All the page objects and keywords of Home page
Library           Browser
Variables         locators/locators.py

*** Variables ***

*** Keywords ***
VirtualAssistant_Search_In_AskYourQuestionsHereBox_DisplaysResults
    [arguments]     ${question}
    Wait For Elements State    ${SerachInput}     visible    timeout=20
    Fill Text       ${SerachInput}   ${question}
    Sleep   1
    Take Screenshot
    Click    ${SearchSendButton}
    Wait For Elements State    ${ResultFeedbackIcon}     visible    timeout=60
    Take Screenshot

VirtualAssistant_Search_ClickLastResultLink
    Hover    ${ResultLastLink}
    Click    ${ResultLastLink}
    #HyperLink
    #Take Screenshot
    #Click   ${LastSubLink}
    
    ${previous}=   Get Title
    Sleep    5
    ${previous}=    Switch Page    NEW
    Take Screenshot
   # Log    >>> Now on the new tab
   # Sleep    2s
   # ${title}=    Get Title
   # Take Screenshot

   # Switch back to the original tab
    Switch Page    ${previous}
   # Sleep    2s
    #${title}=    Get Title
   


    

   
