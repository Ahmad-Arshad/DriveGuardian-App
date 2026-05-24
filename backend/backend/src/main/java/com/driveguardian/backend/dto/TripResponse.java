package com.driveguardian.backend.dto;

public class TripResponse {

    private Long id;
    private String date;
    private String startTime;
    private String endTime;
    private String duration;
    private String startLocation;
    private String endLocation;
    private Integer totalViolations;
    private Integer totalAlerts;
    private Double safetyScore;
    private Boolean active;
    private Long userId;
    private String userName;

    public TripResponse() {
    }

    public TripResponse(Long id, String date, String startTime, String endTime, String duration,
                        String startLocation, String endLocation, Integer totalViolations,
                        Integer totalAlerts, Double safetyScore, Boolean active,
                        Long userId, String userName) {
        this.id = id;
        this.date = date;
        this.startTime = startTime;
        this.endTime = endTime;
        this.duration = duration;
        this.startLocation = startLocation;
        this.endLocation = endLocation;
        this.totalViolations = totalViolations;
        this.totalAlerts = totalAlerts;
        this.safetyScore = safetyScore;
        this.active = active;
        this.userId = userId;
        this.userName = userName;
    }

    public Long getId() {
        return id;
    }

    public String getDate() {
        return date;
    }

    public String getStartTime() {
        return startTime;
    }

    public String getEndTime() {
        return endTime;
    }

    public String getDuration() {
        return duration;
    }

    public String getStartLocation() {
        return startLocation;
    }

    public String getEndLocation() {
        return endLocation;
    }

    public Integer getTotalViolations() {
        return totalViolations;
    }

    public Integer getTotalAlerts() {
        return totalAlerts;
    }

    public Double getSafetyScore() {
        return safetyScore;
    }

    public Boolean getActive() {
        return active;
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

    public void setDate(String date) {
        this.date = date;
    }

    public void setStartTime(String startTime) {
        this.startTime = startTime;
    }

    public void setEndTime(String endTime) {
        this.endTime = endTime;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public void setStartLocation(String startLocation) {
        this.startLocation = startLocation;
    }

    public void setEndLocation(String endLocation) {
        this.endLocation = endLocation;
    }

    public void setTotalViolations(Integer totalViolations) {
        this.totalViolations = totalViolations;
    }

    public void setTotalAlerts(Integer totalAlerts) {
        this.totalAlerts = totalAlerts;
    }

    public void setSafetyScore(Double safetyScore) {
        this.safetyScore = safetyScore;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }
}