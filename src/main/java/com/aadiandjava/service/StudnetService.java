package com.aadiandjava.service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.aadiandjava.DTO.StudentDTO;
import com.aadiandjava.Repository.StudentRepository;
import com.aadiandjava.entity.Student;

@Service
public class StudnetService {
	
	@Autowired
	StudentRepository studentRepository;
	
	public String saveStudent(Student student)
	{
		if(student.getCourse().equals("Full stack java" ) || student.getCourse().equals("Full stack python") || student.getCourse().equals("Data Analyst") || student.getCourse().equals("Data Science" ))
		{
			student.setCourseDuration("6 Months");
		}
		
		else if(student.getCourse().equals("Core java" ) || student.getCourse().equals("Core python"))
		{
			student.setCourseDuration("1 Months");

		}
		
		
		
		else
		{
			student.setCourseDuration("2 Months");

		}
		
//		StudentDTO dto=new StudentDTO();
//		BeanUtils.copyProperties(student, dto);
//		dto.setTimings(Arrays.toString(student.getTimings()));
//		
//		BeanUtils.copyProperties(dto, student);

	     studentRepository.save(student);
	     return "student saved successfully";
	}
	
	public List<StudentDTO> getAll()
	{
		List<Student> students=studentRepository.findAll();
		List<StudentDTO> dtostudents=new ArrayList<>(); 
		for(Student student:students)
		{
			StudentDTO dto=new StudentDTO();
			
//			Arrays.toString(s1.getTimings());
			BeanUtils.copyProperties(student, dto);
			dto.setTimings(Arrays.toString(student.getTimings()));
			dtostudents.add(dto);
		}
	    return dtostudents;
	
	}
	
	public Student getStudentById(int id)
	{
		Student student=null;
		Optional<Student> op= studentRepository.findById(id);
        if(op.isPresent())
        {
        	
        	  student=op.get();
        }
	      return student;
	}
	
	
	public void deleteById(int id)
	{
		studentRepository.deleteById(id);
	}

}
