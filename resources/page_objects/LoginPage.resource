*** Settings ***
Documentation     Page Object - Trang Đăng nhập (/login/)
Resource          ../common_keywords.resource
Variables         ../locators/LoginPageLocators.py

*** Keywords ***
Go To Login Page
    [Documentation]    Điều hướng đến trang đăng nhập
    Go To URL    /login/
    Wait Until Element Is Visible    ${LOGIN_USERNAME_INPUT}    timeout=${TIMEOUT}

Input Username
    [Arguments]    ${username}
    Input Text    ${LOGIN_USERNAME_INPUT}    ${username}

Input Password
    [Arguments]    ${password}
    Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Click Login Button
    Click Button    ${LOGIN_SUBMIT_BTN}

Login As User
    [Documentation]    Thực hiện toàn bộ luồng đăng nhập
    [Arguments]    ${username}    ${password}
    Go To Login Page
    Input Username    ${username}
    Input Password    ${password}
    Click Login Button

Verify Login Success
    [Documentation]    Xác nhận đăng nhập thành công, redirect về trang chủ
    Wait Until Location Is    ${BASE_URL}/    timeout=${TIMEOUT}
    Location Should Be    ${BASE_URL}/

Verify Login Failed
    [Documentation]    Xác nhận đăng nhập thất bại, hiển thị thông báo lỗi
    Location Should Contain    /login/
    Page Should Contain    user or password not correct

Logout
    [Documentation]    Thực hiện đăng xuất
    Go To URL    /logout/
    Wait Until Location Contains    /login/    timeout=${TIMEOUT}

Verify Logout Success
    [Documentation]    Xác nhận đăng xuất thành công
    Location Should Contain    /login/
