package com.example.demo.domain

import jakarta.persistence.*

@Entity
@Table(name = "meds")
class Med(

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    var med_id: Long?=null,

    val active_ingredient: String,

    val description: String,

    val desprescription: String,
){}