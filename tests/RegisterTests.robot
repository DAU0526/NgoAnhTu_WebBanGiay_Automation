*** Settings ***
Documentation     Test Suite: Đăng ký tài khoản
...               TC_REG_01, TC_REG_02, TC_REG_03
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/RegisterPage.resource

Variables         ../resources/environment.variables.yml

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure


*** Test Cases ***
TC_REG_01 - Đăng ký thành công với thông tin hợp lệ
    [Documentation]    Nhập đầy đủ thông tin hợp lệ → tài khoản được tạo,
    ...                hệ thống redirect về trang đăng nhập
    [Tags]    register    smoke
    Submit Register Form
    ...    ${NEW_USERNAME}
    ...    ${NEW_EMAIL}
    ...    ${NEW_FIRSTNAME}
    ...    ${NEW_LASTNAME}
    ...    ${NEW_PASSWORD}
    Verify Register Success

TC_REG_02 - Đăng ký thất bại khi để trống username
    [Documentation]    Để trống trường username → hệ thống hiển thị lỗi
    ...                "This field is required.", không tạo tài khoản
    [Tags]    register    negative
    Submit Register Form
    ...    ${EMPTY}
    ...    user02@gmail.com
    ...    Thu
    ...    Hai
    ...    ${NEW_PASSWORD}
    Verify Register Failed With Error    This field is required.

TC_REG_03 - Đăng ký thất bại khi username đã tồn tại
    [Documentation]    Nhập username đã có trong hệ thống → hiển thị lỗi
    ...                "A user with that username already exists."
    [Tags]    register    negative
    Submit Register Form
    ...    ${EXIST_USERNAME}
    ...    exist@gmail.com
    ...    Tu
    ...    Ngo
    ...    ${NEW_PASSWORD}
    Verify Register Failed With Error    A user with that username already exists.
