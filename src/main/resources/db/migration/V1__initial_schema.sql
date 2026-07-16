CREATE TABLE users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_name VARCHAR(60) NOT NULL,
    occupation VARCHAR(60),
    birth_date DATE,
    beta_tester BOOLEAN NOT NULL DEFAULT FALSE,
    favorite_med_ids BIGINT[] NOT NULL DEFAULT '{}'

);

CREATE TABLE meds (
    med_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    active_ingredient VARCHAR(120) NOT NULL UNIQUE,
    desprescription TEXT
);


CREATE TABLE classes (
    class_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    description VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE clinical_conditions_to_avoid (
    condition_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    critical_level SMALLINT NOT NULL,
    description_condition TEXT NOT NULL,
    title_condition VARCHAR(60) NOT NULL,
    exception_condition TEXT
);

CREATE TABLE commercial_names (
    commercial_names_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    med_id BIGINT NOT NULL,
    commercial_name VARCHAR(100) NOT NULL,

    UNIQUE(med_id, commercial_name),
    CONSTRAINT fk_commercial_names_med
        FOREIGN KEY (med_id)
        REFERENCES meds (med_id)
        ON DELETE CASCADE
);

CREATE TABLE med_references (
    reference_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    med_id BIGINT NOT NULL,
    reference_title TEXT NOT NULL,
    reference_url TEXT NOT NULL,

    UNIQUE(med_id, reference_url),
    CONSTRAINT fk_reference_med
        FOREIGN KEY (med_id)
        REFERENCES meds (med_id)
        ON DELETE CASCADE
);

CREATE TABLE alternative_therapies (
    alternative_therapy_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    med_id BIGINT NOT NULL,
    description TEXT NOT NULL,
    therapies_order INT NOT NULL,  -- deveria ser VARCHAR?, no schema esta como string, mas os valores sao numeros, entao coloquei como INT. Alterei o nome para therapies_order,o nome order é reservado no postgres.
    title VARCHAR(60) NOT NULL,

    CONSTRAINT fk_alternative_med
        FOREIGN KEY (med_id)
        REFERENCES meds (med_id)
        ON DELETE CASCADE
);

CREATE TABLE monitored_parameters (
    monitored_parameter_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    med_id BIGINT NOT NULL,
    title VARCHAR(80), --Não aparece no schema
    monitor_description TEXT NOT NULL,

    CONSTRAINT fk_parameter_med
        FOREIGN KEY (med_id)
        REFERENCES meds (med_id)
        ON DELETE CASCADE
);


-- Relacionamentos entre tabelas

CREATE TABLE meds_classes (
    med_id BIGINT NOT NULL,
    class_id BIGINT NOT NULL,

    PRIMARY KEY (med_id, class_id),

    CONSTRAINT fk_med_class_med
        FOREIGN KEY (med_id)
        REFERENCES meds(med_id),

    CONSTRAINT fk_med_class_class
        FOREIGN KEY (class_id)
        REFERENCES classes(class_id)
);

CREATE TABLE med_conditions_avoid (
    condition_id BIGINT NOT NULL,
    med_id BIGINT NOT NULL,

    PRIMARY KEY (condition_id, med_id),

    CONSTRAINT fk_med_conditions_avoid_condition
        FOREIGN KEY (condition_id)
        REFERENCES clinical_conditions_to_avoid(condition_id),

    CONSTRAINT fk_med_conditions_avoid_med
        FOREIGN KEY (med_id)
        REFERENCES meds(med_id)
);

CREATE TABLE app_reports (
    report_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT,
    med_id BIGINT,
    error_type VARCHAR(60) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_report_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_report_med
        FOREIGN KEY (med_id)
        REFERENCES meds(med_id)
);

