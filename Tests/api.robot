*** Settings ***
Library    Collections
Library    RequestsLibrary

*** Variables ***
${base_url}    http://216.10.245.166
${book_id}
${book_name}    RobotFramework

*** Test Cases ***
Play around Dictionary
    [Tags]    API
    &{data}=    Create Dictionary    name=pravin    course=robot    email=pravin@gmail.com
    log    ${data}
    Dictionary Should Contain Key    ${data}    name
    Log    ${data}[name]
    ${email}=    Get From Dictionary    ${data}    email
    Log    ${email}
    
Add Book into library database
    [Tags]    API
    &{req_body}=    Create Dictionary    name=${book_name}    isbn=1361    aisle=11132    author=John foe
    ${response}=    POST    ${base_url}/Library/Addbook.php    json=&{req_body}    expected_status=200
    Log    ${response.json()}
    Dictionary Should Contain Key    ${response.json()}    ID       
    ${book_id}=    Get From Dictionary    ${response.json()}    ID
    Log    ${book_id}
    Set Global Variable    ${book_id}
    Should Be Equal As Strings    successfully added    ${response.json()}[Msg]
    Status Should Be    200    ${response}

Get the created book the details
    [Tags]    API
    ${get_response}=    GET    ${base_url}/Library/GetBook.php    params=ID=${book_id}    expected_status=200
    log    ${get_response.json()}
    Should Be Equal As Strings    ${get_response.json()}[0][book_name]    ${book_name}

Delete the book created
    [Tags]    API
    ${delete_request}=    Create Dictionary    ID=${book_id}
    ${delete_response}=     POST    ${base_url}/Library/DeleteBook.php    json=${delete_request}    expected_status=200  
    log    ${delete_response.json()}
    Should Be Equal As Strings    book is successfully deleted    ${delete_response.json()}[msg]