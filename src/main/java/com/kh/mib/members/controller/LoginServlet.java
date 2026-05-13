package com.kh.mib.members.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.kh.mib.members.model.dto.MemberDto;
import com.kh.mib.members.model.service.MemberService;

@WebServlet("/member/login.do")
public class LoginServlet extends HttpServlet {

    private MemberService memberService = new MemberService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/members/login.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String memberId  = req.getParameter("memberId");
        String memberPwd = req.getParameter("memberPwd");

        MemberDto member = new MemberDto();
        member.setMemberId(memberId);
        member.setMemberPwd(memberPwd);

        MemberDto loginUser = memberService.login(member);

        if (loginUser != null) {
            HttpSession session = req.getSession();
            session.setAttribute("loginUser", loginUser);
            resp.sendRedirect(req.getContextPath() + "/");
        } else {
            req.setAttribute("errorMsg", "아이디 또는 비밀번호가 올바르지 않습니다.");
            req.getRequestDispatcher("/WEB-INF/views/members/login.jsp")
               .forward(req, resp);
        }
    }
}