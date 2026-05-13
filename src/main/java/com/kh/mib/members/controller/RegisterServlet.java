package com.kh.mib.members.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.kh.mib.members.model.dto.MemberDto;
import com.kh.mib.members.model.service.MemberService;

@WebServlet("/member/register.do")
public class RegisterServlet extends HttpServlet {

    private MemberService memberService = new MemberService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/members/register.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String memberId   = req.getParameter("memberId");
        String memberPwd  = req.getParameter("memberPwd");
        String memberName = req.getParameter("memberName");

        MemberDto member = new MemberDto(memberId, memberPwd, memberName);
        int result = memberService.insertMember(member);

        if (result > 0) {
            resp.sendRedirect(req.getContextPath() + "/member/login.do");
        } else {
            req.setAttribute("errorMsg", "회원가입에 실패했습니다. 다시 시도해주세요.");
            req.getRequestDispatcher("/WEB-INF/views/members/register.jsp")
               .forward(req, resp);
        }
    }
}