package org.app.Repositories;

import org.app.models.ConsultationBooking;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ConsultationBookingRepository extends JpaRepository<ConsultationBooking, Long> {

    List<ConsultationBooking> findAllByOrderByCreatedAtDesc();
}
