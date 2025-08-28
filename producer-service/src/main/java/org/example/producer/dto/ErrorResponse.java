package org.example.producer.dto;

import io.swagger.v3.oas.annotations.media.Schema;

@Schema(description = "Error response from the API")
public class ErrorResponse {
    
    @Schema(description = "Timestamp when the error occurred", example = "2025-08-27T23:30:00.000+00:00")
    private String timestamp;
    
    @Schema(description = "HTTP status code", example = "500")
    private int status;
    
    @Schema(description = "Error message", example = "Internal Server Error")
    private String error;
    
    @Schema(description = "Request path that caused the error", example = "/api/publish")
    private String path;
    
    public ErrorResponse() {}
    
    public ErrorResponse(String timestamp, int status, String error, String path) {
        this.timestamp = timestamp;
        this.status = status;
        this.error = error;
        this.path = path;
    }
    
    public String getTimestamp() {
        return timestamp;
    }
    
    public void setTimestamp(String timestamp) {
        this.timestamp = timestamp;
    }
    
    public int getStatus() {
        return status;
    }
    
    public void setStatus(int status) {
        this.status = status;
    }
    
    public String getError() {
        return error;
    }
    
    public void setError(String error) {
        this.error = error;
    }
    
    public String getPath() {
        return path;
    }
    
    public void setPath(String path) {
        this.path = path;
    }
}
