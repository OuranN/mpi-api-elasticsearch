package com.example.demo.config

import co.elastic.clients.elasticsearch.ElasticsearchClient
import co.elastic.clients.json.jackson.JacksonJsonpMapper
import co.elastic.clients.transport.rest_client.RestClientTransport
import com.fasterxml.jackson.databind.ObjectMapper
import com.fasterxml.jackson.module.kotlin.registerKotlinModule
import org.apache.http.HttpHost
import org.elasticsearch.client.RestClient
import org.springframework.context.annotation.Bean
import org.springframework.context.annotation.Configuration

@Configuration
class ElasticConfig {

    @Bean
    fun elasticsearchClient(): ElasticsearchClient {

        val mapper = ObjectMapper()
            .registerKotlinModule()

        val restClient = RestClient.builder(
            HttpHost("elasticsearch", 9200, "http")
        ).build()

        val transport = RestClientTransport(
            restClient,
            JacksonJsonpMapper(mapper)
        )

        return ElasticsearchClient(transport)
    }
}