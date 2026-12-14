CREATE TABLE mtg_cards (
    id UUID PRIMARY KEY,
    oracle_id UUID NOT NULL,
    name TEXT NOT NULL,
    oracle_text TEXT,
    card_type TEXT,
    cmc numeric,
    mana_cost JSONB,
    rarity VARCHAR(20),
    set_code VARCHAR(10),
    is_double_faced BOOLEAN DEFAULT FALSE,
    front_image_url TEXT NOT NULL,
    back_image_url TEXT,
    is_token BOOLEAN DEFAULT FALSE,
    image_uri TEXT,
);

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuidv7(),
    username VARCHAR(20) UNIQUE,
    timestamptz created_at
);

CREATE TABLE mtg_decks (
    id UUID PRIMARY KEY DEFAULT uuidv7(),
    name varchar(20),
    size int (size <= 200),
    format TEXT,
);