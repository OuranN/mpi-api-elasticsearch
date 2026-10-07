package com.example.demo.elastic.service

import co.elastic.clients.elasticsearch.ElasticsearchClient
import com.example.demo.elastic.document.MedDocument
import org.springframework.stereotype.Service

@Service
class MedSearchService(private val elasticClient: ElasticsearchClient) {

    // inserir documento
    fun index(med: MedDocument) {

        elasticClient.index { //put document no elasticsearch
            request ->
                request.index("meds")
                    .id(med.id.toString())
                    .document(med) // adiciona o med no index meds
        }
    }
    
    
    fun search(text: String): List<MedDocument> {

        val response = elasticClient.search(
            { request ->
                request.index("meds")
                    .query { query ->
                        query.multiMatch { multiMatch  ->
                            multiMatch
                                .query(text)
                                .fields("activeIngredient^2", "desprescription^1",) // campos onde será feita a busca do text, o ^ é o peso do campo para a busca
                                .fuzziness("AUTO") // permitir erros de digitação 
                        }
                    }
            },
            MedDocument::class.java //converte o source do json para esse objeto
        )
        
        System.out.println(response.hits())
        return response.hits()
            .hits()
            .mapNotNull { it.source() } // o source é o objeto MedDocument que foi convertido do json
        }

}