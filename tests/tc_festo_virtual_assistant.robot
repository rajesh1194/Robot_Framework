*** Settings ***
Library    ../libraries/ReadCSV.py
Resource   ../resources/login.robot
Resource   ../resources/logout.robot
Resource   ../resources/home.robot
Resource   ../resources/advanced_login.robot


*** Variables ***
${csv}    tests/test_data/data.csv

*** Test Cases ***
Find Product PDF Details using Festo Virtual Assistant
   ${DATA}    Get Credentials    ${csv}
   advanced_login.Login_FestoVirtualAssistant    ${DATA[0]['Username']}    ${DATA[0]['Password']}   ${DATA[0]['Browser']}   ${DATA[0]['Url']}    False
  # login.Login_FestoVirtualAssistant    ${DATA[0]['Username']}    ${DATA[0]['Password']}   ${DATA[0]['Browser']}   ${DATA[0]['Url']}    False
  # home.VirtualAssistant_Search_In_AskYourQuestionsHereBox_DisplaysResults    ${DATA[0]['Question']} 
  # home.VirtualAssistant_Search_ClickLastResultLink
  # logout.Logout_FestoVirtualAssistant