*** Settings ***
Documentation     Test Suite: Chatbot
...               TC_CHAT_01, TC_CHAT_02
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/ChatbotPage.resource

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***
TC_CHAT_01 - Chatbot phản hồi khi hỏi về sản phẩm
    [Documentation]    Gửi câu hỏi liên quan đến sản phẩm → chatbot có phản hồi
    ...                Thực tế: chatbot trả về toàn bộ danh sách thay vì lọc theo yêu cầu (BUG-003)
    [Tags]    chatbot    known_issue
    Go To Chatbot Page
    Send Message To Chatbot    Tôi muốn tìm giày nam
    Verify Chatbot Has Replied

TC_CHAT_02 - Chatbot xử lý câu hỏi ngoài chủ đề
    [Documentation]    Gửi câu hỏi không liên quan đến mua sắm → kỳ vọng chatbot
    ...                hướng về chủ đề cửa hàng
    ...                Thực tế: chatbot phản hồi cứng nhắc, không nhận diện chủ đề (BUG-004)
    [Tags]    chatbot    known_issue
    Go To Chatbot Page
    Send Message To Chatbot    Thời tiết hôm nay thế nào?
    Verify Chatbot Has Replied
