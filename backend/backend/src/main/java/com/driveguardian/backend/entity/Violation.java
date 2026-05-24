package com.driveguardian.backend.entity;

import com.driveguardian.backend.enums.ViolationStatus;
import com.driveguardian.backend.enums.ViolationType;
import jakarta.persistence.*;

@Entity
@Table(name = "violations")
public class Violation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    private ViolationType type;

    @Enumerated(EnumType.STRING)
    private ViolationStatus status;

    private String date;
    private String time;
    private String location;
    private String snapshotUrl;
    private Double confidence;
    private String notes;
    private Boolean alertGenerated;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    public Violation() {}

    public Long getId() { return id; }

    public ViolationType getType() { return type; }
    public void setType(ViolationType type) { this.type = type; }

    public ViolationStatus getStatus() { return status; }
    public void setStatus(ViolationStatus status) { this.status = status; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getTime() { return time; }
    public void setTime(String time) { this.time = time; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getSnapshotUrl() { return snapshotUrl; }
    public void setSnapshotUrl(String snapshotUrl) { this.snapshotUrl = snapshotUrl; }

    public Double getConfidence() { return confidence; }
    public void setConfidence(Double confidence) { this.confidence = confidence; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public Boolean getAlertGenerated() { return alertGenerated; }
    public void setAlertGenerated(Boolean alertGenerated) { this.alertGenerated = alertGenerated; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
}