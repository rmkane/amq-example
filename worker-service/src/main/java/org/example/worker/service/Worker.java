package org.example.worker.service;

import static org.example.common.JmsNames.WORK_QUEUE;

import org.example.common.MessagePayload;
import org.springframework.jms.annotation.JmsListener;
import org.springframework.stereotype.Component;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Component
public class Worker {
    private static final Logger logger = LoggerFactory.getLogger(Worker.class);
    
    @JmsListener(destination = WORK_QUEUE, concurrency = "${worker.concurrency:2}")
    public void handle(MessagePayload payload) {
        String workerId = System.getenv().getOrDefault("HOSTNAME", "local");
        
        logger.info("Worker {} starting to process message: {}", workerId, payload);
        
        try {
            // Simulate some work
            Thread.sleep(100);
            
            logger.info("Worker {} successfully processed message ID: {}", workerId, payload.id());
            
        } catch (InterruptedException e) {
            logger.warn("Worker {} was interrupted while processing message ID: {}", workerId, payload.id());
            Thread.currentThread().interrupt();
        } catch (Exception e) {
            logger.error("Worker {} encountered error processing message ID: {} - Error: {}", 
                workerId, payload.id(), e.getMessage(), e);
            throw e; // Re-throw to trigger JMS retry mechanism
        }
    }
}
