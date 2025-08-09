*** Settings ***
Documentation  To validate the Login form
Library  SeleniumLibrary
Library    Collections
Library    String
Test Setup    Launch the browser and navigate to url
#Test Teardown    Close Browser Session
Resource    ../PageObjects/LandingPage.robot
Resource    ../PageObjects/ShopPage.robot
Resource    ../PageObjects/Base.robot

*** Test Cases ***
Validate UnSuccessful Login
    [Tags]    smoke
    LandingPage.Enter credentials     ${user_name}    ${invalid_password}
    LandingPage.Wait Until Element Is Visible in the page
    LandingPage.Verify the error message is correct

Validate Cards display in the shopping page
    LandingPage.Enter credentials     ${user_name}    ${valid_password}
    ShopPage.Wait Until Element Is Visible in the page
    ShopPage.Verify Card Titles in The Page
#    Select the card    Nokia Edge
#
#Validate User options
#    LandingPage.Enter credentials and switch to user option

Validate child window Functionality
    Select the link of child window
    Verify the user is switched to child window
    Grab the email id if in child window
    Switch to parent window and enter the email