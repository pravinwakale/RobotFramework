*** Settings ***
Documentation  To validate the Login form
Library  SeleniumLibrary
Library    Collections
Library    String
Library    ../CustomLibraries/Shop.py
Test Setup    Launch the specific browser
#Test Teardown    Close Browser Session
Resource    ../PageObjects/LandingPage.robot
Resource    ../PageObjects/ShopPage.robot
Resource    ../PageObjects/CheckoutPage.robot
Resource    ../PageObjects/Base.robot

*** Variables ***
@{listofProducts}    Blackberry    Nokia Edge
${Country_name}    India

*** Test Cases ***
Validate Cards display in the shopping page
#    [Tags]    smoke
    LandingPage.Enter credentials     ${user_name}    ${valid_password}
    ShopPage.Wait Until Element Is Visible in the page
    ShopPage.Verify Card Titles in The Page
    Add Items To Cart And Checkout    ${listofProducts}
    CheckoutPage.Verify items in the checkout page and proceed
    CheckoutPage.Enter The Country    ${Country_name}
    CheckoutPage.Purchase the product and confirm the purchase



