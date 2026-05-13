<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.kh.mib.members.model.dto.MemberDto" %>
<%
    MemberDto loginUser = (MemberDto) session.getAttribute("loginUser");
%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.kh.mib.members.model.dto.MemberDto" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;1,400&family=Noto+Serif+KR:wght@300;400&display=swap');

    :root {
        --sand:  #f5efe6;
        --ocean: #2a6b8a;
        --deep:  #14374a;
        --foam:  #d4eaf5;
        --gold:  #c8a96e;
        --text:  #2c2c2c;
    }

    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
        font-family: 'Noto Serif KR', serif;
        background-color: var(--sand);
        color: var(--text);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        background-image:
            radial-gradient(ellipse at 80% 0%, #d4eaf5 0%, transparent 60%),
            radial-gradient(ellipse at 10% 90%, #c8e6f5 0%, transparent 50%);
    }

	header {
	    background-color: var(--deep);
	    padding: 28px 60px;
	    display: flex;
	    flex-direction: column; 
	    align-items: center;    
	    gap: 16px;              
	    box-shadow: 0 2px 20px rgba(20, 55, 74, 0.3);
	}
	
	header h1 {
	    position: static; 
	    transform: none;
	    margin: 0;
	}
	
	header h1 a {
	    font-family: 'Playfair Display', serif;
	    font-style: italic;
	    font-size: 2rem;
	    color: var(--gold);
	    text-decoration: none;
	}
	
	nav {
	    display: flex;
	    gap: 12px;
	    align-items: center;
	    z-index: 10;
	    flex-direction: column;
	}

    nav a {
        text-decoration: none;
        font-size: 0.9rem;
        color: var(--foam);
        padding: 8px 20px;
        border: 1px solid rgba(212, 234, 245, 0.3);
        border-radius: 2px;
        transition: all 0.25s ease;
    }

    nav a:hover { background-color: var(--gold); color: var(--deep); border-color: var(--gold); }
    nav a.primary { background-color: var(--ocean); border-color: var(--ocean); }
    nav a.primary:hover { background-color: var(--gold); border-color: var(--gold); color: var(--deep); }

    nav {
	    display: flex;
	    flex-direction: column;
	    align-items: center;
	    gap: 8px;
	}
	
	.nav-buttons {
	    display: flex;
	    gap: 12px;
	    align-items: center;
	}

    footer {
        background-color: var(--deep);
        text-align: center;
        padding: 20px;
        font-size: 0.8rem;
        color: rgba(212, 234, 245, 0.5);
        margin-top: auto;
    }
</style>

<header>
    <h1><a href="${pageContext.request.contextPath}/">message in a bottle</a></h1>
    <nav>
	    <nav>
		    <% if (loginUser == null) { %>
		        <div class="nav-buttons">
		            <a href="<c:url value='/member/register.do'/>">회원가입</a>
		            <a href="<c:url value='/member/login.do'/>" class="primary">로그인</a>
		        </div>
		    <% } else { %>
		        <div class="nav-buttons">
		            <a href="<c:url value='/member/info.do'/>">회원정보</a>
		            <a href="<c:url value='/member/logout.do'/>" class="primary">로그아웃</a>
		        </div>
		    <% } %>
		</nav>
	</nav>
</header>
