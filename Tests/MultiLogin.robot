*** Settings ***
Documentation  To validate the Login form
Library  SeleniumLibrary
Library    Collections
Library    String
Test Setup    Launch the browser and navigate to url
Test Template    Validate UnSuccessful Login
Resource    ../PageObjects/LandingPage.robot
Resource    ../PageObjects/Base.robot

*** Test Cases ***                      username    password
Validate Login with invalid username    dashed    learning
Validate Login with invalid password    rahulshettyacademy    ploudfg
Validate Login with special characters    !@@*    learning

*** Keywords ***
Validate UnSuccessful Login
    [Arguments]    ${username}    ${password}
    LandingPage.Enter credentials     ${user_name}    ${invalid_password}
    LandingPage.Wait Until Element Is Visible in the page
    LandingPage.Verify the error message is correct
