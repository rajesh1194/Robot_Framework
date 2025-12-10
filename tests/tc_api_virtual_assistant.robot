
*** Settings ***
Library     RequestsLibrary
Library     Collections
Library     OperatingSystem
Library     BuiltIn
Library     ../libraries/ReadCSV.py
Resource    ../resources/api.robot

*** Variables ***
${csv}    tests/test_data/api_data.csv
*** Test Cases ***

Question about OVEL vacuum generator
    ${DATA}    Get Credentials    ${csv}
    api.Post_With_Token     ${DATA[1]['base_url']}     ${DATA[1]['endpoint']}    ${DATA[1]['access_token']}    ${DATA[1]['json_file']}