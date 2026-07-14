package com.example.demo.controllers
import org.springframework.web.bind.annotation.*
import org.springframework.web.bind.annotation.RestController
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PathVariable
import org.springframework.web.bind.annotation.PostMapping
import org.springframework.web.bind.annotation.RequestBody
import com.example.demo.service.MedService
import com.example.demo.elastic.document.MedDocument
import com.example.demo.domain.Med

@RestController
@RequestMapping("/meds")
class MedController(
    private val service: MedService
) {

    @GetMapping
    fun listar(): List<Med> {
        return service.listar()
    }

    @GetMapping("/{id}")
    fun buscar(@PathVariable id: Long): Med {
        return service.buscar(id)
    }

    @PostMapping
    fun salvar(@RequestBody med: Med): Med {
        return service.salvar(med)
    }

    @DeleteMapping("/{id}")
    fun deletar(@PathVariable id: Long) {
        service.deletar(id)
    }

    @GetMapping("/search")
        fun search(@RequestParam q: String): List<MedDocument> {
            return service.search(q)
    }
}