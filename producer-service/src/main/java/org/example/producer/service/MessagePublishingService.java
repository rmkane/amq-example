package org.example.producer.service;

import org.example.common.MessagePayload;
import org.example.common.JmsNames;
import org.springframework.jms.core.JmsTemplate;
import org.springframework.stereotype.Service;

@Service
public class MessagePublishingService {
    private static final int MAX_MESSAGES = 100;
    
    private final JmsTemplate jmsTemplate;
    
    public MessagePublishingService(JmsTemplate jmsTemplate) {
        this.jmsTemplate = jmsTemplate;
    }
    
    public int publishMessages(int count) {
        if (count <= 0) {
            return 0;
        }
        
        // Limit maximum messages to prevent abuse
        int actualCount = Math.min(count, MAX_MESSAGES);
        
        // Publish messages
        for (int i = 1; i <= actualCount; i++) {
            jmsTemplate.convertAndSend(JmsNames.WORK_QUEUE, new MessagePayload(i, "hello " + i));
        }
        
        return actualCount;
    }
}
