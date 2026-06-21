*** Settings ***
Documentation     Test Suite: Đăng ký tài khoản
...               TC_REG_01, TC_REG_02, TC_REG_03
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/RegisterPage.resource

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Variables ***
${NEW_USER}       user_reg_01
${NEW_EMAIL}      user_reg_01@gmail.com
${NEW_FIRST}      Nguyen
${NEW_LAST}       Test
${NEW_PASS}       Pass@1234
${EXIST_USER}     admin

*** Test Cases ***
TC_REG_01 - Đăng ký thành công với thông tin hợp lệ
    [Documentation]    Nhập đầy đủ thông tin hợp lệ → tài khoản được tạo,
    ...                hệ thống redirect về trang đăng nhập
    [Tags]    register    smoke
    Submit Register Form
    ...    ${NEW_USER}
    ...    ${NEW_EMAIL}
    ...    ${NEW_FIRST}
    ...    ${NEW_LAST}
    ...    ${NEW_PASS}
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
    ...    ${NEW_PASS}
    Verify Register Failed With Error    This field is required.

TC_REG_03 - Đăng ký thất bại khi username đã tồn tại
    [Documentation]    Nhập username đã có trong hệ thống → hiển thị lỗi
    ...                "A user with that username already exists."
    [Tags]    register    negative
    Submit Register Form
    ...    ${EXIST_USER}
    ...    exist@gmail.com
    ...    Tu
    ...    Ngo
    ...    ${NEW_PASS}
    Verify Register Failed With Error    A user with that username already exists.
