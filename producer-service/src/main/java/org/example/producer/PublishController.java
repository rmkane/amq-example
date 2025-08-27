package org.example.producer;

import static org.example.common.JmsNames.WORK_QUEUE;

import java.util.Map;
import org.example.common.MessagePayload;
import org.springframework.jms.core.JmsTemplate;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class PublishController {
    private final JmsTemplate jmsTemplate;

    public PublishController(JmsTemplate jms) { this.jmsTemplate = jms; }

    @PostMapping("/publish")
    public Map<String, Object> publish(@RequestParam(name = "count", defaultValue = "1") int count) {
        if (count <= 0) return Map.of("queued", 0, "queue", WORK_QUEUE);
        for (int i = 1; i <= count; i++) {
            jmsTemplate.convertAndSend(WORK_QUEUE, new MessagePayload(i, "hello " + i));
        }
        return Map.of("queued", count, "queue", WORK_QUEUE);
    }
}
