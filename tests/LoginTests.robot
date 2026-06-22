*** Settings ***
Documentation     Test Suite: Đăng nhập và Đăng xuất
...               TC_LOGIN_01, TC_LOGIN_02, TC_LOGIN_03
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/LoginPage.resource

Variables         ../resources/environment.variables.yml

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***
TC_LOGIN_01 - Đăng nhập thành công với tài khoản hợp lệ
    [Documentation]    Nhập đúng username và password → redirect về trang chủ
    [Tags]    login    smoke
    Login As User    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Login Success

TC_LOGIN_02 - Đăng nhập thất bại với mật khẩu sai
    [Documentation]    Nhập sai mật khẩu → ở lại trang login,
    ...                hiển thị thông báo "user or password not correct"
    [Tags]    login    negative
    Login As User    ${VALID_USERNAME}    ${INVALID_PASSWORD}
    Verify Login Failed

TC_LOGIN_03 - Đăng xuất thành công
    [Documentation]    Sau khi đăng nhập, thực hiện đăng xuất
    ...                → redirect về trang login, session bị xóa
    [Tags]    login    logout    smoke
    Login As User    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Login Success
    Logout
    Verify Logout Success
