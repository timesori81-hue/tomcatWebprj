package com.human.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

// 요청경로 매핑
// localhost:8080/list
// get방식, post방식
@WebServlet("/list")
public class UserController extends HttpServlet {
    // get방식으로 요청시 호출되는 메서드
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // super.doGet(req, resp);
        // servlet : java코드를 기반으로 html코드가 들어갈 수있다
        resp.setContentType("text/html;charset=UTF-8");
        resp.getWriter().print("<h1>학생목록</h1>");

        // 사용자의 요청정보가 요청객체에 담겨서 전달 된다
        // 서비스를 호출해서 학생목록 조회
        // 화면으로 데이터를 전달

        String id = req.getParameter("id");
        String pw = req.getParameter("pw");
        // 사용자의 요청정보에 넘어온 데이터를 콘솔창에 출력
        System.out.println(id + "/" + pw);

        // jsp화면을 사용자에게 전달
        req.getRequestDispatcher("list.jsp").forward(req, resp);

    }
}
