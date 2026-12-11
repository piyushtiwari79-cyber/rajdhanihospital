package org.app.models;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "testimonial_consent")
public class TestimonialConsent {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(length = 150)
    private String patientName;
    @Column(length = 60)
    private String patientRef;
    @Column(length = 10)
    private String age;
    @Column(length = 20)
    private String phone;
    @Column(length = 150)
    private String email;
    @Column(length = 100)
    private String city;
    @Column(length = 300)
    private String shareTypes;
    @Column(length = 30)
    private String nameDisplay;
    @Column(length = 500)
    private String platforms;
    @Column(length = 150)
    private String otherPlatform;
    @Column(length = 300)
    private String healthInfo;
    @Column(length = 20)
    private String durationType;
    @Column(length = 10)
    private String durationYears;
    @Column(length = 300)
    private String benefitNote;
    private boolean agreed;
    @Column(length = 150)
    private String signedName;
    @Column(length = 100)
    private String place;
    @Column(length = 20)
    private String signedDate;
    @Column(length = 150)
    private String guardianName;
    @Column(length = 60)
    private String guardianRelation;
    @Column(length = 20)
    private String status;

    private LocalDateTime createdAt = LocalDateTime.now();

    public TestimonialConsent() {
    }

    @Transient
    public String getReference() {
        return "TC-" + String.format("%05d", id == null ? 0 : id);
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }
    public String getPatientRef() { return patientRef; }
    public void setPatientRef(String patientRef) { this.patientRef = patientRef; }
    public String getAge() { return age; }
    public void setAge(String age) { this.age = age; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public String getShareTypes() { return shareTypes; }
    public void setShareTypes(String shareTypes) { this.shareTypes = shareTypes; }
    public String getNameDisplay() { return nameDisplay; }
    public void setNameDisplay(String nameDisplay) { this.nameDisplay = nameDisplay; }
    public String getPlatforms() { return platforms; }
    public void setPlatforms(String platforms) { this.platforms = platforms; }
    public String getOtherPlatform() { return otherPlatform; }
    public void setOtherPlatform(String otherPlatform) { this.otherPlatform = otherPlatform; }
    public String getHealthInfo() { return healthInfo; }
    public void setHealthInfo(String healthInfo) { this.healthInfo = healthInfo; }
    public String getDurationType() { return durationType; }
    public void setDurationType(String durationType) { this.durationType = durationType; }
    public String getDurationYears() { return durationYears; }
    public void setDurationYears(String durationYears) { this.durationYears = durationYears; }
    public String getBenefitNote() { return benefitNote; }
    public void setBenefitNote(String benefitNote) { this.benefitNote = benefitNote; }
    public boolean isAgreed() { return agreed; }
    public void setAgreed(boolean agreed) { this.agreed = agreed; }
    public String getSignedName() { return signedName; }
    public void setSignedName(String signedName) { this.signedName = signedName; }
    public String getPlace() { return place; }
    public void setPlace(String place) { this.place = place; }
    public String getSignedDate() { return signedDate; }
    public void setSignedDate(String signedDate) { this.signedDate = signedDate; }
    public String getGuardianName() { return guardianName; }
    public void setGuardianName(String guardianName) { this.guardianName = guardianName; }
    public String getGuardianRelation() { return guardianRelation; }
    public void setGuardianRelation(String guardianRelation) { this.guardianRelation = guardianRelation; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}
