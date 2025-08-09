*** Settings ***
Documentation    All page objects and keywords of shop page
Library    SeleniumLibrary
Resource    Base.robot

*** Variables ***
${shop_page_load}    css:.nav-link

*** Keywords ***
Wait Until Element Is Visible in the page
    Wait Until element passed Is located in the page    ${shop_page_load}

Select the card
    [Arguments]    ${cardName}
    ${elements}    Get Webelements    css:.card-title
    ${index}=    Set Variable    1
    FOR    ${element}    IN    @{elements}
        Exit For Loop If    '${cardName}' == '${element.text}'
        ${index}=    Evaluate    ${index} + 1
    END
    Click Button    xpath:(//div[@class='card-footer']/button)[${index}]
    Sleep    10s


Verify Card titles in the page
    @{expectedList}=    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements}    Get Webelements    css:.card-title
    @{actualList}=    Create List
    FOR    ${element}    IN    @{elements}
        Log    ${element.text}
        Append To List    ${actualList}    ${element.text}
    END
    Lists Should Be Equal    ${expectedList}    ${actualList}