<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.kh.mib.members.model.dto.MemberDto" %>
<%
    MemberDto loginUser = (MemberDto) session.getAttribute("loginUser");
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Message in a Bottle</title>
<style>
    main {
        flex: 1;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 80px 40px;
        gap: 60px;
    }

    .hero {
        text-align: center;
        max-width: 600px;
    }

    .hero .emoji {
        font-size: 4rem;
        display: block;
        margin-bottom: 24px;
        animation: float 3s ease-in-out infinite;
    }

    @keyframes float {
        0%, 100% { transform: translateY(0); }
        50%       { transform: translateY(-12px); }
    }

    .hero h2 {
        font-family: 'Playfair Display', serif;
        font-size: 2.4rem;
        color: var(--deep);
        margin-bottom: 16px;
        line-height: 1.3;
    }

    .hero p {
        font-size: 1rem;
        color: #666;
        line-height: 1.9;
        font-weight: 300;
    }

    .cards {
        display: flex;
        gap: 28px;
        flex-wrap: wrap;
        justify-content: center;
        flex-direction: column; 
    }

    .card {
        background: #fff;
        border: 1px solid rgba(200, 169, 110, 0.25);
        border-radius: 4px;
        padding: 48px 44px;
        width: 260px;
        text-align: center;
        text-decoration: none;
        color: var(--text);
        transition: all 0.3s ease;
        box-shadow: 0 2px 16px rgba(42, 107, 138, 0.08);
        position: relative;
        overflow: hidden;
    }

    .card::before {
        content: '';
        position: absolute;
        top: 0; left: 0; right: 0;
        height: 3px;
        background: linear-gradient(90deg, var(--ocean), var(--gold));
        transform: scaleX(0);
        transition: transform 0.3s ease;
    }

    .card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 36px rgba(42, 107, 138, 0.18);
        border-color: var(--gold);
    }

    .card:hover::before { transform: scaleX(1); }

    .card .icon {
        font-size: 2.8rem;
        display: block;
        margin-bottom: 20px;
    }

    .card h3 {
        font-family: 'Playfair Display', serif;
        font-size: 1.3rem;
        color: var(--deep);
        margin-bottom: 10px;
    }

    .card p {
        font-size: 0.85rem;
        color: #888;
        line-height: 1.7;
        font-weight: 300;
    }
    
    .username {
        color: var(--gold);
        font-size: 0.85rem;
        margin-right: 4px;
    }
    
</style>
</head>
<body>

    <jsp:include page="/WEB-INF/views/include/header.jsp" />

    <main>
        <% if (loginUser == null) { %>

            <span>로그인 후 이용해주세요.</span>

        <% } else { %>

            <span class="username"><%= loginUser.getMemberName() %>님 환영합니다.</span>
            <div class="cards">
                <a href="${pageContext.request.contextPath}/message/read.do" class="card">
                    <h3>🫙</h3>
                </a>
                <a href="${pageContext.request.contextPath}/message/write.do" class="card">
                    <h3>📝</h3>
                </a>
            </div>

        <% } %>
    </main>

    <jsp:include page="/WEB-INF/views/include/footer.jsp" />

</body>
</html>

<!-- 
		➡️코드를 수정하거나 새로운 파일을 만든 뒤에는 이 세 가지만 반복하세요.
		
		cd C:/260312/dynamic-workspace/00_MIBProject
		
		git add . 
		
		git commit -m "commit: 숙제(5/13까지) = 공지사항 목록 조회 구현 -> 화면, 테이블, 페이징 처리" 
		
		git push origin main 

		
		➡️새로운 레포짓 생성 시

		# 1. 작업 디렉토리로 이동
		cd C:/260312/dynamic-workspace/00_MIBProject
		
		# 2. 현재 폴더를 Git 저장소로 초기화 (두 번째엔 생략)
		git init
		
		# 3. 폴더 내의 모든 파일을 업로드 대기 상태(Stage)로 추가
		git add .
		
		# 4. 첫 번째 커밋 메시지 작성
		git commit -m "First commit: 프로젝트 생성함."
		
		# 5. 메인 브랜치 이름을 'main'으로 설정 (최신 관례)
		git branch -M main
		
		# 6. GitHub 저장소 주소 연결 (두 번째엔 생략)
		git remote add origin https://github.com/hydrocoloid/mib
		
		# 7. 로컬의 main 브랜치 내용을 원격 저장소(origin)로 업로드
		git push -u origin main
		
				
		
	 
	  -->