package com.driveguardian.backend.dto;

public class ViolationResponse {

    private Long id;
    private String type;
    private String status;
    private String date;
    private String time;
    private String location;
    private String snapshotUrl;
    private Double confidence;
    private String notes;
    private Boolean alertGenerated;
    private Long userId;
    private String userName;

    public ViolationResponse() {
    }

    public ViolationResponse(Long id, String type, String status, String date, String time,
                             String location, String snapshotUrl, Double confidence,
                             String notes, Boolean alertGenerated, Long userId, String userName) {
        this.id = id;
        this.type = type;
        this.status = status;
        this.date = date;
        this.time = time;
        this.location = location;
        this.snapshotUrl = snapshotUrl;
        this.confidence = confidence;
        this.notes = notes;
        this.alertGenerated = alertGenerated;
        this.userId = userId;
        this.userName = userName;
    }

    public Long getId() {
        return id;
    }

    public String getType() {
        return type;
    }

    public String getStatus() {
        return status;
    }

    public String getDate() {
        return date;
    }

    public String getTime() {
        return time;
    }

    public String getLocation() {
        return location;
    }

    public String getSnapshotUrl() {
        return snapshotUrl;
    }

    public Double getConfidence() {
        return confidence;
    }

    public String getNotes() {
        return notes;
    }

    public Boolean getAlertGenerated() {
        return alertGenerated;
    }

    public Long getUserId() {
        return userId;
    }

    public String getUserName() {
        return userName;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setType(String type) {
        this.type = type;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setDate(String date) {
        this.date = date;
    }

    public void setTime(String time) {
        this.time = time;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public void setSnapshotUrl(String snapshotUrl) {
        this.snapshotUrl = snapshotUrl;
    }

    public void setConfidence(Double confidence) {
        this.confidence = confidence;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    public void setAlertGenerated(Boolean alertGenerated) {
        this.alertGenerated = alertGenerated;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }
}