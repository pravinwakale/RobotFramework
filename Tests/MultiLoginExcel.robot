*** Settings ***
Documentation  To validate the Login form
Library  SeleniumLibrary
Library    Collections
Library    String
Library    DataDriver    file=../Resources/data.csv    encoding=utf_8    dialect=unix
Test Setup    Launch the browser and navigate to url
Test Template    Validate UnSuccessful Login
Resource    ../PageObjects/LandingPage.robot
Resource    ../PageObjects/Base.robot


*** Test Cases ***
Login with user ${username} and password ${password}    xyx    xyx

*** Keywords ***
Validate UnSuccessful Login
    [Arguments]    ${username}    ${password}
    LandingPage.Enter credentials     ${user_name}    ${invalid_password}
    LandingPage.Wait Until Element Is Visible in the page
    Verify the error message is correct
