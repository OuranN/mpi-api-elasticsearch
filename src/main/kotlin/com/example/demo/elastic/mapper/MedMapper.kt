package com.example.demo.elastic.mapper

import com.example.demo.domain.Med
import com.example.demo.elastic.document.MedDocument

object MedMapper {

    fun toDocument(med: Med): MedDocument {

        return MedDocument(
            id = med.med_id!!,
            activeIngredient = med.active_ingredient,
            description = med.description,
            desprescription = med.desprescription
        )
    }
}