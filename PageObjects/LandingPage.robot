*** Settings ***
Documentation    All page objects and keywords of landing page
Library    SeleniumLibrary
Resource    Base.robot

*** Variables ***
${user_name}    rahulshettyacademy
${valid_password}    learning
${invalid_password}    1234
${login_error_message}    css:.alert-danger
${click_user_option}    css:input[value='user']
${user_pop_up}    css:.modal-body


*** Keywords ***
Enter credentials
    [Arguments]     ${username}    ${password}
    Input Text      id=username     ${username}
    Input Password  id=password     ${password}
    Click Button    id=signInBtn

#Enter credentials and signin
#    Enter credentials
    
Wait Until Element Is Visible in the page
    Wait Until element passed Is located in the page    ${login_error_message}

Verify the error message is correct
    ${Result}=  Get Text    ${login_error_message}
    Should Be Equal As Strings  ${Result}    Incorrect username/password.

Enter credentials and switch to user option
    Enter Credentials
    Click Element    ${click_user_option}
    Wait Until Element Is Visible in the page
    Click Button    id:okayBtn
    Click Button    id:okayBtn
    Select From List By Value    css:select.form-control    teach
    Select Checkbox    terms
    Checkbox Should Be Selected    terms
    Sleep    10s

Select the link of child window
    Click Element    css:.blinkingText
    Sleep    5s

Verify the user is switched to child window
     Switch Window    NEW
     Element Text Should Be    css:h1    DOCUMENTS REQUEST


Grab the email id if in child window
    ${text}=    Get Text    css:.red
    @{words1}=    Split String    ${text}    at
    ${text_split}=    Get From List    ${words1}    1
    Log    ${text_split}
    @{words2}=    Split String    ${text_split}
    ${email}=    Get From List    ${words2}    0
    Set Global Variable    ${email}

Switch to parent window and enter the email
    Switch Window    MAIN
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    Input Text      id=username     ${email}
    Sleep    5s