package org.example.producer.service;

import org.example.common.MessagePayload;
import org.example.common.JmsNames;
import org.springframework.jms.core.JmsTemplate;
import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Service
public class MessagePublishingService {
    private static final Logger logger = LoggerFactory.getLogger(MessagePublishingService.class);
    private static final int MAX_MESSAGES = 100;
    
    private final JmsTemplate jmsTemplate;
    
    public MessagePublishingService(JmsTemplate jmsTemplate) {
        this.jmsTemplate = jmsTemplate;
    }
    
    public int publishMessages(int count) {
        logger.info("Starting message publishing process - requested count: {}", count);
        
        if (count <= 0) {
            logger.warn("Invalid message count requested: {} - returning 0", count);
            return 0;
        }
        
        // Limit maximum messages to prevent abuse
        int actualCount = Math.min(count, MAX_MESSAGES);
        if (actualCount < count) {
            logger.warn("Requested count {} exceeds maximum limit {}, limiting to {}", count, MAX_MESSAGES, actualCount);
        }
        
        logger.info("Publishing {} messages to queue: {}", actualCount, JmsNames.WORK_QUEUE);
        
        // Publish messages
        for (int i = 1; i <= actualCount; i++) {
            MessagePayload payload = new MessagePayload(i, "hello " + i);
            jmsTemplate.convertAndSend(JmsNames.WORK_QUEUE, payload, message -> {
                message.setStringProperty("_type", "org.example.common.MessagePayload");
                return message;
            });
            logger.debug("Published message {}: {}", i, payload);
        }
        
        logger.info("Successfully published {} messages to queue: {}", actualCount, JmsNames.WORK_QUEUE);
        return actualCount;
    }
}
