package com.driveguardian.backend.dto;

public class AlertResponse {

    private Long id;
    private String violationType;
    private String status;
    private String date;
    private String time;
    private String location;
    private String snapshotUrl;
    private String message;
    private Long userId;
    private String userName;

    public AlertResponse() {
    }

    public AlertResponse(Long id, String violationType, String status, String date, String time,
                         String location, String snapshotUrl, String message,
                         Long userId, String userName) {
        this.id = id;
        this.violationType = violationType;
        this.status = status;
        this.date = date;
        this.time = time;
        this.location = location;
        this.snapshotUrl = snapshotUrl;
        this.message = message;
        this.userId = userId;
        this.userName = userName;
    }

    public Long getId() {
        return id;
    }

    public String getViolationType() {
        return violationType;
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

    public String getMessage() {
        return message;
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

    public void setViolationType(String violationType) {
        this.violationType = violationType;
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

    public void setMessage(String message) {
        this.message = message;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }
}