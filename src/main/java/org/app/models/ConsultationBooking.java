package org.app.models;

import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "consultation_booking")
public class ConsultationBooking {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(length = 60)
    private String consultationType;
    @Column(length = 150)
    private String patientName;
    @Column(length = 30)
    private String ageSex;
    @Column(length = 20)
    private String dateOfBirth;
    @Column(length = 30)
    private String maritalStatus;
    @Column(length = 20)
    private String mobile;
    @Column(length = 20)
    private String alternateMobile;
    @Column(length = 150)
    private String email;
    @Column(length = 100)
    private String city;
    @Column(length = 500)
    private String address;
    @Column(length = 100)
    private String occupation;
    @Column(length = 60)
    private String governmentId;
    @Column(length = 150)
    private String attendantName;
    @Column(length = 60)
    private String attendantRelation;
    @Column(length = 20)
    private String attendantMobile;
    @Column(length = 10)
    private String attendantAccompanying;
    @Column(length = 150)
    private String referringDoctor;
    @Column(length = 100)
    private String referringSpeciality;
    @Column(length = 150)
    private String referringHospital;
    @Column(length = 30)
    private String referringContact;
    @Column(length = 1500)
    private String mainComplaint;
    @Column(length = 80)
    private String symptomDuration;
    @Column(length = 10)
    private String biopsyDone;
    @Column(length = 20)
    private String biopsyDate;
    @Column(length = 300)
    private String diagnosis;
    @Column(length = 300)
    private String previousSurgery;
    @Column(length = 300)
    private String chemoRadiation;
    @Column(length = 500)
    private String sitesOfConcern;
    @Column(length = 500)
    private String medicalHistory;
    @Column(length = 500)
    private String currentMedicines;
    @Column(length = 300)
    private String allergies;
    @Column(length = 200)
    private String tobaccoAlcohol;
    @Column(length = 500)
    private String reportsSubmitted;
    @Column(length = 20)
    private String preferredDate;
    @Column(length = 20)
    private String alternateDate;
    @Column(length = 40)
    private String preferredTime;
    @Column(length = 40)
    private String mode;
    private boolean consent;
    @Column(length = 150)
    private String signedName;
    @Column(length = 60)
    private String relationshipToPatient;
    @Column(length = 20)
    private String status;

    private LocalDateTime createdAt = LocalDateTime.now();

    public ConsultationBooking() {
    }

    @Transient
    public String getReference() {
        return "BK-" + String.format("%05d", id == null ? 0 : id);
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getConsultationType() { return consultationType; }
    public void setConsultationType(String consultationType) { this.consultationType = consultationType; }
    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }
    public String getAgeSex() { return ageSex; }
    public void setAgeSex(String ageSex) { this.ageSex = ageSex; }
    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dateOfBirth) { this.dateOfBirth = dateOfBirth; }
    public String getMaritalStatus() { return maritalStatus; }
    public void setMaritalStatus(String maritalStatus) { this.maritalStatus = maritalStatus; }
    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }
    public String getAlternateMobile() { return alternateMobile; }
    public void setAlternateMobile(String alternateMobile) { this.alternateMobile = alternateMobile; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getOccupation() { return occupation; }
    public void setOccupation(String occupation) { this.occupation = occupation; }
    public String getGovernmentId() { return governmentId; }
    public void setGovernmentId(String governmentId) { this.governmentId = governmentId; }
    public String getAttendantName() { return attendantName; }
    public void setAttendantName(String attendantName) { this.attendantName = attendantName; }
    public String getAttendantRelation() { return attendantRelation; }
    public void setAttendantRelation(String attendantRelation) { this.attendantRelation = attendantRelation; }
    public String getAttendantMobile() { return attendantMobile; }
    public void setAttendantMobile(String attendantMobile) { this.attendantMobile = attendantMobile; }
    public String getAttendantAccompanying() { return attendantAccompanying; }
    public void setAttendantAccompanying(String attendantAccompanying) { this.attendantAccompanying = attendantAccompanying; }
    public String getReferringDoctor() { return referringDoctor; }
    public void setReferringDoctor(String referringDoctor) { this.referringDoctor = referringDoctor; }
    public String getReferringSpeciality() { return referringSpeciality; }
    public void setReferringSpeciality(String referringSpeciality) { this.referringSpeciality = referringSpeciality; }
    public String getReferringHospital() { return referringHospital; }
    public void setReferringHospital(String referringHospital) { this.referringHospital = referringHospital; }
    public String getReferringContact() { return referringContact; }
    public void setReferringContact(String referringContact) { this.referringContact = referringContact; }
    public String getMainComplaint() { return mainComplaint; }
    public void setMainComplaint(String mainComplaint) { this.mainComplaint = mainComplaint; }
    public String getSymptomDuration() { return symptomDuration; }
    public void setSymptomDuration(String symptomDuration) { this.symptomDuration = symptomDuration; }
    public String getBiopsyDone() { return biopsyDone; }
    public void setBiopsyDone(String biopsyDone) { this.biopsyDone = biopsyDone; }
    public String getBiopsyDate() { return biopsyDate; }
    public void setBiopsyDate(String biopsyDate) { this.biopsyDate = biopsyDate; }
    public String getDiagnosis() { return diagnosis; }
    public void setDiagnosis(String diagnosis) { this.diagnosis = diagnosis; }
    public String getPreviousSurgery() { return previousSurgery; }
    public void setPreviousSurgery(String previousSurgery) { this.previousSurgery = previousSurgery; }
    public String getChemoRadiation() { return chemoRadiation; }
    public void setChemoRadiation(String chemoRadiation) { this.chemoRadiation = chemoRadiation; }
    public String getSitesOfConcern() { return sitesOfConcern; }
    public void setSitesOfConcern(String sitesOfConcern) { this.sitesOfConcern = sitesOfConcern; }
    public String getMedicalHistory() { return medicalHistory; }
    public void setMedicalHistory(String medicalHistory) { this.medicalHistory = medicalHistory; }
    public String getCurrentMedicines() { return currentMedicines; }
    public void setCurrentMedicines(String currentMedicines) { this.currentMedicines = currentMedicines; }
    public String getAllergies() { return allergies; }
    public void setAllergies(String allergies) { this.allergies = allergies; }
    public String getTobaccoAlcohol() { return tobaccoAlcohol; }
    public void setTobaccoAlcohol(String tobaccoAlcohol) { this.tobaccoAlcohol = tobaccoAlcohol; }
    public String getReportsSubmitted() { return reportsSubmitted; }
    public void setReportsSubmitted(String reportsSubmitted) { this.reportsSubmitted = reportsSubmitted; }
    public String getPreferredDate() { return preferredDate; }
    public void setPreferredDate(String preferredDate) { this.preferredDate = preferredDate; }
    public String getAlternateDate() { return alternateDate; }
    public void setAlternateDate(String alternateDate) { this.alternateDate = alternateDate; }
    public String getPreferredTime() { return preferredTime; }
    public void setPreferredTime(String preferredTime) { this.preferredTime = preferredTime; }
    public String getMode() { return mode; }
    public void setMode(String mode) { this.mode = mode; }
    public boolean isConsent() { return consent; }
    public void setConsent(boolean consent) { this.consent = consent; }
    public String getSignedName() { return signedName; }
    public void setSignedName(String signedName) { this.signedName = signedName; }
    public String getRelationshipToPatient() { return relationshipToPatient; }
    public void setRelationshipToPatient(String relationshipToPatient) { this.relationshipToPatient = relationshipToPatient; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}
