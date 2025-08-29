package org.example.producer.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.example.producer.service.MessagePublishingService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import io.swagger.v3.oas.annotations.Hidden;

@Controller
@Hidden
public class WebController {
    private static final Logger logger = LoggerFactory.getLogger(WebController.class);
    
    private final MessagePublishingService messagePublishingService;

    public WebController(MessagePublishingService messagePublishingService) {
        this.messagePublishingService = messagePublishingService;
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("title", "ActiveMQ Producer Service");
        model.addAttribute("apiDocs", "/swagger-ui.html");
        model.addAttribute("healthCheck", "/actuator/health");
        model.addAttribute("containerClass", "");
        return "home";
    }

    @GetMapping("/publish-form")
    public String publishForm(Model model) {
        model.addAttribute("title", "Publish Messages");
        model.addAttribute("containerClass", "narrow");
        return "publish-form";
    }

    @PostMapping("/publish-web")
    @ResponseBody
    public String publishFromWeb(@RequestParam(name = "count", defaultValue = "1") int count) {
        try {
            int queuedCount = messagePublishingService.publishMessages(count);
            return String.format("Successfully published %d messages to work.queue", queuedCount);
        } catch (Exception e) {
            logger.error("Failed to publish messages from web interface", e);
            return "Error: " + e.getMessage();
        }
    }
}
