*** Settings ***
Documentation    All the keywords of checkout page
Library    SeleniumLibrary
Resource    Base.robot

*** Variables ***
${country_location}    xpath://a[text()='India']

*** Keywords ***
Verify items in the checkout page and proceed
    Click Element    css:.btn-success

Enter the country
    [Arguments]    ${country_name}
    input text    country    ${country_name}
#    Wait Until Element Is Visible in the page    xpath://a[text()='${country_name}']
    Sleep    10
    Click Element    xpath://a[text()='${country_name}']
    Click Element    css:.checkbox label

Purchase the product and confirm the purchase
    Click Button    css:.btn-success
    Page Should Contain    Success