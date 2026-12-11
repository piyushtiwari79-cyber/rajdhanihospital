package org.app.Repositories;

import org.app.models.TestimonialConsent;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TestimonialConsentRepository extends JpaRepository<TestimonialConsent, Long> {

    List<TestimonialConsent> findAllByOrderByCreatedAtDesc();
}
