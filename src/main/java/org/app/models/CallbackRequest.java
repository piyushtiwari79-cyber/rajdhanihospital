package org.app.models;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "callback_request")
public class CallbackRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(length = 150)
    private String fullName;
    @Column(length = 20)
    private String mobile;
    @Column(length = 40)
    private String preferredTime;
    @Column(length = 60)
    private String topic;
    @Column(length = 1000)
    private String message;
    private boolean consent;
    @Column(length = 20)
    private String status;

    private LocalDateTime createdAt = LocalDateTime.now();

    public CallbackRequest() {
    }

    @Transient
    public String getReference() {
        return "CB-" + String.format("%05d", id == null ? 0 : id);
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }
    public String getPreferredTime() { return preferredTime; }
    public void setPreferredTime(String preferredTime) { this.preferredTime = preferredTime; }
    public String getTopic() { return topic; }
    public void setTopic(String topic) { this.topic = topic; }
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    public boolean isConsent() { return consent; }
    public void setConsent(boolean consent) { this.consent = consent; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}
