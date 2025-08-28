package org.example.producer.dto;

import io.swagger.v3.oas.annotations.media.Schema;

@Schema(description = "Response from publishing messages to the queue")
public class PublishResponse {
    
    @Schema(description = "Number of messages successfully queued", example = "5")
    private int queued;
    
    @Schema(description = "Name of the queue where messages were sent", example = "work.queue")
    private String queue;
    
    public PublishResponse() {}
    
    public PublishResponse(int queued, String queue) {
        this.queued = queued;
        this.queue = queue;
    }
    
    public int getQueued() {
        return queued;
    }
    
    public void setQueued(int queued) {
        this.queued = queued;
    }
    
    public String getQueue() {
        return queue;
    }
    
    public void setQueue(String queue) {
        this.queue = queue;
    }
}
