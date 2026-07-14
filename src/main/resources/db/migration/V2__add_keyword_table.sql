CREATE TABLE keywords (
    keyword_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    word VARCHAR(60) NOT NULL,

    definition TEXT NOT NULL,

    source VARCHAR(255) NOT NULL
);

CREATE TABLE synonyms (
    synonym_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    keyword_id BIGINT NOT NULL,
    synonym VARCHAR(60) NOT NULL,


    CONSTRAINT fk_keyword_synonym
        FOREIGN KEY (keyword_id)
        REFERENCES keywords(keyword_id),

    CONSTRAINT uq_keyword_synonym
        UNIQUE(keyword_id, synonym)
);