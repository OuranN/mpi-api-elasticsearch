package com.example.demo.repository

import com.example.demo.domain.Med
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.stereotype.Repository

@Repository
interface MedRepository : JpaRepository<Med, Long> {
    
}