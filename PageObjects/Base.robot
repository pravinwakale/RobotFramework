*** Settings ***
Documentation    reusable keywords and variables
Library  SeleniumLibrary

*** Variables ***
${url}    https://rahulshettyacademy.com/loginpagePractise/
${browser_name}    Chrome

*** Keywords ***
Launch the browser and navigate to url
    Create Webdriver    Chrome  executable_path=/Users/drivers/chromedriver
    Go To   ${url}

Launch the specific browser
    Create Webdriver    ${browser_name}  executable_path=../Resources/${browser_name}
    Go To   ${url}

Close Browser Session
    Close Browser

Wait Until element passed Is located in the page
    [Arguments]    ${page_locator}
    Wait Until Element Is Visible    ${page_locator}