*** Settings ***
Documentation     Test Suite: Sản phẩm
...               TC_PROD_01, TC_PROD_02, TC_PROD_03
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/HomePage.resource
Resource          ../resources/page_objects/ProductPage.resource

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***
TC_PROD_01 - Xem danh sách sản phẩm trên trang chủ
    [Documentation]    Trang chủ hiển thị đầy đủ banner, danh sách sản phẩm
    ...                với hình ảnh, tên và giá
    [Tags]    product    smoke
    Go To Home Page
    Verify Home Page Loaded
    Verify Banner Is Displayed
    ${count}=    Verify Product Grid Is Displayed
    Log    Số sản phẩm hiển thị: ${count}

TC_PROD_02 - Xem chi tiết sản phẩm
    [Documentation]    Bấm vào sản phẩm bất kỳ → hiển thị trang chi tiết
    ...                với hình ảnh, tên, giá và nút Thêm vào giỏ hàng
    [Tags]    product    smoke
    Go To Home Page
    Click First Product
    Verify Product Detail Page Loaded
    Verify Product Image Is Displayed

TC_PROD_03 - Lọc sản phẩm theo danh mục
    [Documentation]    Chọn danh mục "converse" → chỉ hiển thị sản phẩm
    ...                thuộc danh mục đó, không có lỗi server
    [Tags]    product    filter
    Filter By Category    converse
    Verify Category Page Loaded
