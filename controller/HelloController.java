package com.example.helloworld.controller;

import com.example.helloworld.entity.Message;
import com.example.helloworld.repository.MessageRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class HelloController {
    
    @Autowired
    private MessageRepository messageRepository;
    
    @GetMapping("/hello")
    public String hello() {
        return "Hello World from Kubernetes!";
    }
    
    @GetMapping("/messages")
    public List<Message> getAllMessages() {
        return messageRepository.findAll();
    }
    
    @PostMapping("/messages")
    public Message createMessage(@RequestBody Message message) {
        return messageRepository.save(message);
    }
}