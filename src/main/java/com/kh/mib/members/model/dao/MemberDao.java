package com.kh.mib.members.model.dao;

import org.apache.ibatis.session.SqlSession;

import com.kh.mib.members.model.dto.MemberDto;

public class MemberDao {

    // 회원가입
    public int insertMember(SqlSession sqlSession, MemberDto member) {
        return sqlSession.insert("memberMapper.insertMember", member);
    }

    // 로그인
    public MemberDto login(SqlSession sqlSession, MemberDto member) {
        return sqlSession.selectOne("memberMapper.login", member);
    }
}