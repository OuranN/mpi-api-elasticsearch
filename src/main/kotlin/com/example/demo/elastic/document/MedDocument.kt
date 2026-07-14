package com.example.demo.elastic.document

data class MedDocument(

    val id: Long,
    val activeIngredient: String,
    val description: String,
    val desprescription: String
)