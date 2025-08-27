package com.springmvc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.springmvc.entities.Student;

@Controller
public class ContactController {
	
	@RequestMapping("/student")
	public String student() {
		return "student";
	}
	
	@RequestMapping(path="/student",method=RequestMethod.POST)
	public String studentData(@ModelAttribute Student student, Model model) {
		
		model.addAttribute("name",student.getName());
		model.addAttribute("email",student.getEmail());
		model.addAttribute("password",student.getPassword());
		
		return "success";
	}

	@RequestMapping("/contact")
	public String contact() {
		return "contact";
	}

	@RequestMapping(path = "/contact", method = RequestMethod.POST)
	public String ViewToController(
			@RequestParam("name") String name,
			@RequestParam("email") String email,
			@RequestParam("password") String password,
			@RequestParam(name ="gender",required = false) String gender,
			Model model
			) {

		model.addAttribute("name",name);
		model.addAttribute("email",email);
		model.addAttribute("password",password);
		model.addAttribute("gender",gender);
		
		return "success";
	}

}
