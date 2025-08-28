package org.example.producer.controller;

import java.util.Map;
import org.example.producer.dto.PublishResponse;
import org.example.producer.dto.ErrorResponse;
import org.example.producer.service.MessagePublishingService;
import org.springframework.web.bind.annotation.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.ExampleObject;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;

@RestController
@RequestMapping("/api")
@Tag(name = "Message Publishing", description = "APIs for publishing messages to ActiveMQ queues")
public class PublishController {
    private static final Logger logger = LoggerFactory.getLogger(PublishController.class);
    
    private final MessagePublishingService messagePublishingService;

    public PublishController(MessagePublishingService messagePublishingService) {
        this.messagePublishingService = messagePublishingService;
    }

    @Operation(
        summary = "Publish messages to queue",
        description = "Publishes the specified number of messages to the work queue. Each message contains a unique ID and greeting text."
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Messages published successfully",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = PublishResponse.class),
                examples = @ExampleObject(
                    name = "Success Example",
                    value = "{\"queued\": 5, \"queue\": \"work.queue\"}"
                )
            )
        ),
        @ApiResponse(
            responseCode = "500",
            description = "Internal server error",
            content = @Content(
                mediaType = "application/json",
                schema = @Schema(implementation = ErrorResponse.class)
            )
        )
    })
    @PostMapping("/publish")
    public Map<String, Object> publish(
        @Parameter(
            description = "Number of messages to publish (default: 1, max: 100)",
            example = "5",
            required = false
        )
        @RequestParam(name = "count", defaultValue = "1") int count
    ) {
        logger.info("Received request to publish {} messages", count);
        
        try {
            int queuedCount = messagePublishingService.publishMessages(count);
            logger.info("Successfully published {} messages, returning response", queuedCount);
            return Map.of("queued", queuedCount, "queue", "work.queue");
        } catch (Exception e) {
            logger.error("Failed to publish messages - count: {}, error: {}", count, e.getMessage(), e);
            throw e;
        }
    }
}
