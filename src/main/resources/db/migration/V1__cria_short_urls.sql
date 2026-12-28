-- Criação de sequence a partir de 916132832 para base62 ter 6 digitos
CREATE SEQUENCE short_id
as BIGINT
INCREMENT by 1
start WITH 916132832;

CREATE TABLE short_urls (
    id BIGINT,
    short_code VARCHAR(32) NOT NULL,
    long_url TEXT NOT NULL,
    url_hash CHAR(64) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ,
    is_active BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT pk_shorturls PRIMARY KEY (id),
    CONSTRAINT uq_shorturls_shortcode UNIQUE (short_code),
    CONSTRAINT ck_shorturls_longurl CHECK(octet_length(long_url) <= 500),
    CONSTRAINT uq_shorturls_urlhash UNIQUE (url_hash)
);