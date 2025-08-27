package com.springmvc.controller;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class HomeController {
	
	@RequestMapping("/first")
	public String home() {
		System.out.println("Working");
		return "index";
	}
	
	@RequestMapping("/about")
	public String about() {
		return "about";
	}
	
	
	@RequestMapping("/controller-to-view2")
	public ModelAndView ControllerToView2() {
		
		// we can set the view name while creating ModelAndView object as wel
//		ModelAndView modelAndView = new ModelAndView("ControllerToView");
		
		ModelAndView modelAndView = new ModelAndView();
		
//		setting view 
		modelAndView.setViewName("ControllerToView");
		
		modelAndView.addObject("name","Waheed");
		modelAndView.addObject("age",22);

		modelAndView.addObject("age",22);

		HashMap<String, String> qualifications = new HashMap<String, String>();
		qualifications.put("HSC", "Completed");
		qualifications.put("SSC", "Completed");
		qualifications.put("Graduation", "Completed");

		qualifications.put("Post Graduation", "Pursuing");
		
		modelAndView.addObject("qualifications" , qualifications);
		
		List<String> friends = new ArrayList<String>();
		friends.add("ABC");
		friends.add("XYZ");
		friends.add("LMNOP");
		
		modelAndView.addObject("friends",friends);
		
		return modelAndView;
		
	}
	
	@RequestMapping("/controller-to-view")
	public String ControllerToViewData(Model model) {
		model.addAttribute("name" , "Ammar Ansari");
		model.addAttribute("age",19);
		
		HashMap<String, String> qualifications = new HashMap<String, String>();
		qualifications.put("HSC", "Completed");
		qualifications.put("SSC", "Completed");
		qualifications.put("Graduation", "Pursuing");

		model.addAttribute("qualifications" , qualifications);
		
		List<String> friends = new ArrayList<String>();
		friends.add("ABC");
		friends.add("XYZ");
		friends.add("LMNOP");
		
		model.addAttribute("friends",friends);
		return "ControllerToView";
	}
	
	@RequestMapping("/exp-lang-jstl")
	public String ExpLangAndJSTL(Model model) {
		
		model.addAttribute("name","ammar");
		model.addAttribute("age",20);
		
		List<String> friends = new ArrayList<String>();
		friends.add("XYZ");
		friends.add("ABC");
		friends.add("something");
		
		model.addAttribute("friends",friends);
		
		return "ExpLangAndJSTL";
	}
	
}
