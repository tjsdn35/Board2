package com.green.board.users.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.users.dto.UserDto;
import com.green.board.users.mapper.UserMapper;

@Controller
@RequestMapping("/Users")
public class UserController {
	
	@Autowired
	private  UserMapper  userMapper;
	
	// /Users/WriteForm
	@RequestMapping("/WriteForm")
	public  ModelAndView  writeForm() {
		
		ModelAndView  mv  =  new ModelAndView();
		mv.setViewName("users/write");   // users/write.jsp
		return        mv;    
	}
	
	// /Users/Write
	@RequestMapping("/Write")
	public  ModelAndView  write( UserDto  userDto ) {
		// 넘어온 값 
		System.out.println("userDto:" + userDto );
		
		// db 에 저장 : insert
		userMapper.insertUser( userDto );
		
		// 조회페이지로 이동
		ModelAndView  mv  = new ModelAndView();
		mv.setViewName("redirect:/Users/List");		
		return        mv;
		
	}
	
	@RequestMapping("/List")
	public  ModelAndView   list() {
		
		List<UserDto> userList  =  userMapper.getUserList(); 
		System.out.println("userList:" + userList);
		
		ModelAndView  mv        =  new ModelAndView();
		mv.addObject("userList", userList );
		mv.setViewName("users/list");
		return        mv;
	}
	
}







