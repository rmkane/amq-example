package org.example.worker.service;

import static org.example.common.JmsNames.WORK_QUEUE;

import org.example.common.MessagePayload;
import org.springframework.jms.annotation.JmsListener;
import org.springframework.stereotype.Component;

@Component
public class Worker {
    @JmsListener(destination = WORK_QUEUE, concurrency = "${worker.concurrency:2}")
    public void handle(MessagePayload payload) {
        System.out.printf("[Worker %s] processing: %s%n",
                System.getenv().getOrDefault("HOSTNAME", "local"), payload);
        // do work...
    }
}
