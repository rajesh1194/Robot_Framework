*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    OperatingSystem
Library    BuiltIn

*** Variables ***


*** Keywords ***
Post_With_Token
    [Arguments]    ${base_url}    ${endpoint}    ${access_token}   ${json_body_file}

    Create Session    my_session    ${base_url}    verify=False
    &{headers}=    Create Dictionary
    ...    Authorization=${access_token}
    ...    Content-Type=application/json
    ...    Accept=application/json
    ${json_string}=    Get File    tests/test_data/body/${json_body_file}.txt
    ${req_body}=       Evaluate    json.loads("""${json_string}""")    json
    ${response}=       POST On Session    my_session    ${endpoint}    json=${req_body}    headers=${headers}
    Status Should Be    200    ${response}
    Log    ${response.reason}
    Should Be Equal As Strings  OK  ${response.reason}
    ${json_response}=    Evaluate    json.dumps(${response.json()}, indent=2)    json
    Create File    results/api_response_${json_body_file}.json    ${json_response}
