package com.kh.mib.members.model.service;

import org.apache.ibatis.session.SqlSession;

import com.kh.mib.common.Template;
import com.kh.mib.members.model.dao.MemberDao;
import com.kh.mib.members.model.dto.MemberDto;

public class MemberService {

    private MemberDao memberDao = new MemberDao();

    // 회원가입
    public int insertMember(MemberDto member) {
        SqlSession sqlSession = Template.getSqlSession();
        int result = 0;

        try {
            result = memberDao.insertMember(sqlSession, member);
            sqlSession.commit();
        } catch (Exception e) {
            sqlSession.rollback();
            e.printStackTrace();
        } finally {
            sqlSession.close();
        }
        return result;
    }

    // 로그인
    public MemberDto login(MemberDto member) {
        SqlSession sqlSession = Template.getSqlSession();
        MemberDto loginUser = null;

        try {
            loginUser = memberDao.login(sqlSession, member);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            sqlSession.close();
        }
        return loginUser;
    }
}