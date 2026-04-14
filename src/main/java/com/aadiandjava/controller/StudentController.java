package com.aadiandjava.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.aadiandjava.DTO.StudentDTO;
import com.aadiandjava.Repository.StudentRepository;
import com.aadiandjava.entity.Student;
import com.aadiandjava.service.StudnetService;

@Controller
public class StudentController {

   StudentRepository studentRepository;
	
	@Autowired
	StudnetService service;

	@GetMapping("/enrollment-form") //localhost:8080
	public String enrollmentForm(Model model)
	{
		Student s1=new Student();
		//s1.setName("Arti");
		//s1.setEmail("arti@gmail.com");
		//System.err.println(s1.getName());
		
		model.addAttribute("student", s1);
		return "enrollment-form";
	}
	
	@GetMapping("/home")
	public String homepage()
	{
		return "home";
	}
	
	@GetMapping("/student-list")
	public String getAllStudents(Model model)
	{
		List<StudentDTO> students=service.getAll();
	    model.addAttribute("students",students);
	    return "student-list";
	
	}
	
	@GetMapping("/edit")
	public String editForm(@RequestParam int id,Model  model)
	{
		Student student=service.getStudentById(id);
//		Student s1=new Student();
		model.addAttribute("student",student);
		return "edit-student";
	}
	
	
	
	@PostMapping("/update")
	public String updateStudent(Student student,Model model)
	{
		service.saveStudent(student);
		model.addAttribute("msg","Update Successfully");
		List<StudentDTO> students=service.getAll();
	    model.addAttribute("students",students);
		
		return "student-list";
	}
	
	@PostMapping("/save")
	public String saveStudent(Student student,Model model)
	{
		String msg=service.saveStudent(student);
		//System.err.println(student);
		model.addAttribute("msg", msg);
		return "enrollment-form";
	}
	
	@GetMapping("/delete")
	public String delete(@RequestParam int id,Model model)
	{
		service.deleteById(id);
		List<StudentDTO> students=service.getAll();
	    model.addAttribute("students",students);
		return "student-list";
	}
}
