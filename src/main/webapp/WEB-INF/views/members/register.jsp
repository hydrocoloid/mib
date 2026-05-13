<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>회원가입 · Message in a Bottle</title>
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
        max-width: 460px;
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
        letter-spacing: 0.3px;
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

    .error-msg {
        color: #c0392b;
        font-size: 0.8rem;
        margin-top: 6px;
        display: none;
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

    .server-error {
        background-color: #fdf0f0;
        border: 1px solid #e8b4b4;
        color: #c0392b;
        padding: 12px 16px;
        border-radius: 2px;
        font-size: 0.85rem;
        margin-bottom: 20px;
        text-align: center;
    }
</style>
</head>
<body>

    <jsp:include page="/WEB-INF/views/include/header.jsp" />

    <main>
        <div class="form-box">
            <h2>회원가입</h2>

            <!-- 서버 에러 메시지 -->
            <% if (request.getAttribute("errorMsg") != null) { %>
                <div class="server-error">${errorMsg}</div>
            <% } %>

            <form action="${pageContext.request.contextPath}/member/register.do"
                  method="post" id="registerForm">

                <div class="field">
                    <label for="memberId">아이디</label>
                    <input type="text" id="memberId" name="memberId"
                           maxlength="20" placeholder="영문/숫자 20자 이내">
                    <p class="error-msg" id="idError">아이디를 입력해주세요.</p>
                </div>

                <div class="field">
                    <label for="memberPwd">비밀번호</label>
                    <input type="password" id="memberPwd" name="memberPwd"
                           maxlength="20" placeholder="20자 이내">
                    <p class="error-msg" id="pwdError">비밀번호를 입력해주세요.</p>
                </div>

                <div class="field">
                    <label for="memberPwdCheck">비밀번호 확인</label>
                    <input type="password" id="memberPwdCheck"
                           maxlength="20" placeholder="비밀번호를 다시 입력해주세요">
                    <p class="error-msg" id="pwdCheckError">비밀번호가 일치하지 않습니다.</p>
                </div>

                <div class="field">
                    <label for="memberName">이름</label>
                    <input type="text" id="memberName" name="memberName"
                           maxlength="20" placeholder="이름을 입력해주세요">
                    <p class="error-msg" id="nameError">이름을 입력해주세요.</p>
                </div>

                <button type="submit" class="submit-btn">가입하기</button>
            </form>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/include/footer.jsp" />

<script>
    document.getElementById('registerForm').addEventListener('submit', function(e) {
        let valid = true;

        const id    = document.getElementById('memberId');
        const pwd   = document.getElementById('memberPwd');
        const pwd2  = document.getElementById('memberPwdCheck');
        const name  = document.getElementById('memberName');

        // 초기화
        document.querySelectorAll('.error-msg').forEach(el => el.style.display = 'none');

        if (!id.value.trim()) {
            document.getElementById('idError').style.display = 'block';
            valid = false;
        }
        if (!pwd.value.trim()) {
            document.getElementById('pwdError').style.display = 'block';
            valid = false;
        }
        if (pwd.value !== pwd2.value) {
            document.getElementById('pwdCheckError').style.display = 'block';
            valid = false;
        }
        if (!name.value.trim()) {
            document.getElementById('nameError').style.display = 'block';
            valid = false;
        }

        if (!valid) e.preventDefault();
    });
</script>
</body>
</html>