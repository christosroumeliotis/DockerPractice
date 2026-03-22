package com.example.demo;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
public class HelloController {

    @Autowired
    StudentRepo studentRepo;

    @RequestMapping("/")
    public String greet(){
        return "Hello World!";
    }

    @RequestMapping("/getStudents")
    public List<Student> getStudents(){
        return studentRepo.findAll();
    }

    @RequestMapping("/add")
    public void addStudent(){
        Student s = new Student();
        s.setAge(35);
        s.setName("Nikos");
        studentRepo.save(s);
    }
}
