*** Settings ***
Documentation     Page Object - Trang Đăng ký (/register/)
Resource          ../common_keywords.resource
Variables         ../locators/RegisterPageLocators.py

*** Keywords ***
Go To Register Page
    [Documentation]    Điều hướng đến trang đăng ký
    Go To URL    /register/
    Wait Until Element Is Visible    ${REG_USERNAME_INPUT}    timeout=${TIMEOUT}

Input Register Username
    [Arguments]    ${username}
    Input Text    ${REG_USERNAME_INPUT}    ${username}

Input Register Email
    [Arguments]    ${email}
    Input Text    ${REG_EMAIL_INPUT}    ${email}

Input Register Firstname
    [Arguments]    ${firstname}
    Input Text    ${REG_FIRSTNAME_INPUT}    ${firstname}

Input Register Lastname
    [Arguments]    ${lastname}
    Input Text    ${REG_LASTNAME_INPUT}    ${lastname}

Input Register Password
    [Arguments]    ${password}
    Input Text    ${REG_PASSWORD1_INPUT}    ${password}
    Input Text    ${REG_PASSWORD2_INPUT}    ${password}

Click Register Button
    Click Button    ${REG_SUBMIT_BTN}

Fill Register Form
    [Documentation]    Điền đầy đủ thông tin vào form đăng ký
    [Arguments]    ${username}    ${email}    ${firstname}    ${lastname}    ${password}
    Input Register Username     ${username}
    Input Register Email        ${email}
    Input Register Firstname    ${firstname}
    Input Register Lastname     ${lastname}
    Input Register Password     ${password}

Submit Register Form
    [Documentation]    Điền form và bấm nút tạo tài khoản
    [Arguments]    ${username}    ${email}    ${firstname}    ${lastname}    ${password}
    Go To Register Page
    Fill Register Form    ${username}    ${email}    ${firstname}    ${lastname}    ${password}
    Click Register Button

Verify Register Success
    [Documentation]    Xác nhận đăng ký thành công, redirect về trang login
    Wait Until Location Contains    /login/    timeout=${TIMEOUT}
    Location Should Contain    /login/

Verify Register Failed With Error
    [Documentation]    Xác nhận đăng ký thất bại và hiển thị thông báo lỗi
    [Arguments]    ${expected_error}
    Location Should Contain    /register/
    Page Should Contain    ${expected_error}
