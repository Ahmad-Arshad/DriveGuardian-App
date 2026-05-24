package com.driveguardian.backend.entity;

import com.driveguardian.backend.enums.AlertStatus;
import com.driveguardian.backend.enums.ViolationType;
import jakarta.persistence.*;

@Entity
@Table(name = "alerts")
public class AppAlert {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Enumerated(EnumType.STRING)
    private ViolationType violationType;

    @Enumerated(EnumType.STRING)
    private AlertStatus status;

    private String date;
    private String time;
    private String location;
    private String snapshotUrl;
    private String message;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    public AppAlert() {}

    public Long getId() { return id; }

    public ViolationType getViolationType() { return violationType; }
    public void setViolationType(ViolationType violationType) { this.violationType = violationType; }

    public AlertStatus getStatus() { return status; }
    public void setStatus(AlertStatus status) { this.status = status; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getTime() { return time; }
    public void setTime(String time) { this.time = time; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getSnapshotUrl() { return snapshotUrl; }
    public void setSnapshotUrl(String snapshotUrl) { this.snapshotUrl = snapshotUrl; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
}