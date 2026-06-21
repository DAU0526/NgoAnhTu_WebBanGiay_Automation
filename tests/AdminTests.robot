*** Settings ***
Documentation     Test Suite: Quản trị Admin
...               TC_ADMIN_01, TC_ADMIN_02
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/AdminPage.resource

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Variables ***
${ADMIN_USER}    admin
${ADMIN_PASS}    123456

*** Test Cases ***
TC_ADMIN_01 - Admin thêm sản phẩm mới thành công
    [Documentation]    Đăng nhập admin → điền thông tin sản phẩm mới → lưu
    ...                → sản phẩm xuất hiện trong danh sách
    [Tags]    admin    smoke
    Login As Admin    ${ADMIN_USER}    ${ADMIN_PASS}
    Add New Product    Air Jordan 1 Low Test    3239000
    Verify Product Created    Air Jordan 1 Low Test

TC_ADMIN_02 - Admin duyệt đơn hàng thành công
    [Documentation]    Đăng nhập admin → chọn đơn hàng đầu tiên
    ...                → chọn action Duyệt → xác nhận thành công
    [Tags]    admin    smoke
    Login As Admin    ${ADMIN_USER}    ${ADMIN_PASS}
    Go To Order Admin Page
    Select First Order
    Choose Approve Action
    Verify Order Approved
