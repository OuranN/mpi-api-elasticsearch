package com.example.demo.service

import com.example.demo.domain.Med
import com.example.demo.repository.MedRepository
import org.springframework.stereotype.Service
import com.example.demo.elastic.service.MedSearchService
import com.example.demo.elastic.mapper.MedMapper
import com.example.demo.elastic.document.MedDocument

@Service
class MedService(
    private val repository: MedRepository,
    private val medSearchService: MedSearchService
) {

    fun listar(): List<Med> {
        return repository.findAll()
    }

    fun buscar(id: Long): Med {
        return repository.findById(id)
            .orElseThrow {
                RuntimeException("Med não encontrado")
            }
    }

    fun salvar(med: Med): Med {
        val salvo = repository.save(med)

        medSearchService.index(
            MedMapper.toDocument(salvo)
        )

        return salvo
    }

    fun deletar(id: Long) {
        repository.deleteById(id)
    }

    fun search(text: String): List<MedDocument> {
        return medSearchService.search(text)
    }
    
}