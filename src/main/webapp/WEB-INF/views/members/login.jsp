<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>로그인 · Message in a Bottle</title>
<style>
    main {
        flex: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 60px 20px;
    }

    .form-box {
        background: #fff;
        border: 1px solid rgba(200, 169, 110, 0.25);
        border-radius: 4px;
        padding: 52px 48px;
        width: 100%;
        max-width: 420px;
        box-shadow: 0 2px 16px rgba(42, 107, 138, 0.08);
    }

    .form-box h2 {
        font-family: 'Playfair Display', serif;
        font-size: 1.8rem;
        color: var(--deep);
        margin-bottom: 36px;
        text-align: center;
    }

    .field { margin-bottom: 24px; }

    .field label {
        display: block;
        font-size: 0.85rem;
        color: var(--deep);
        margin-bottom: 8px;
    }

    .field input {
        width: 100%;
        height: 42px;
        padding: 0 14px;
        border: 1px solid #ddd;
        border-radius: 2px;
        font-family: 'Noto Serif KR', serif;
        font-size: 0.9rem;
        color: var(--text);
        box-sizing: border-box;
        transition: border-color 0.2s;
    }

    .field input:focus {
        outline: none;
        border-color: var(--ocean);
    }

    .submit-btn {
        width: 100%;
        height: 44px;
        background-color: var(--ocean);
        color: #fff;
        border: none;
        border-radius: 2px;
        font-family: 'Noto Serif KR', serif;
        font-size: 0.95rem;
        cursor: pointer;
        margin-top: 8px;
        transition: background-color 0.25s;
    }

    .submit-btn:hover { background-color: var(--gold); color: var(--deep); }

    .error-msg {
        background-color: #fdf0f0;
        border: 1px solid #e8b4b4;
        color: #c0392b;
        padding: 12px 16px;
        border-radius: 2px;
        font-size: 0.85rem;
        margin-bottom: 20px;
        text-align: center;
    }

    .register-link {
        text-align: center;
        margin-top: 20px;
        font-size: 0.85rem;
        color: #888;
    }

    .register-link a {
        color: var(--ocean);
        text-decoration: none;
    }

    .register-link a:hover { color: var(--gold); }
</style>
</head>
<body>

    <jsp:include page="/WEB-INF/views/include/header.jsp" />

    <main>
        <div class="form-box">
            <h2>로그인</h2>

            <% if (request.getAttribute("errorMsg") != null) { %>
                <div class="error-msg">${errorMsg}</div>
            <% } %>

            <form action="${pageContext.request.contextPath}/member/login.do" method="post">

                <div class="field">
                    <label for="memberId">아이디</label>
                    <input type="text" id="memberId" name="memberId"
                           maxlength="20" placeholder="아이디를 입력해주세요">
                </div>

                <div class="field">
                    <label for="memberPwd">비밀번호</label>
                    <input type="password" id="memberPwd" name="memberPwd"
                           maxlength="20" placeholder="비밀번호를 입력해주세요">
                </div>

                <button type="submit" class="submit-btn">로그인</button>
            </form>

            <div class="register-link">
                아직 계정이 없으신가요?
                <a href="${pageContext.request.contextPath}/member/register.do">회원가입</a>
            </div>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/include/footer.jsp" />

</body>
</html>