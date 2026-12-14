-- Up Migration

CREATE TABLE mtg_cards (
    id UUID PRIMARY KEY,
    oracle_id UUID NOT NULL,
    name TEXT NOT NULL,
    oracle_text TEXT NOT NULL,
    card_type TEXT,
    cmc numeric,
    mana_cost TEXT,
    rarity VARCHAR(20),
    set_code VARCHAR(10),
    is_double_faced BOOLEAN DEFAULT FALSE,
    front_image_url TEXT NOT NULL,
    back_image_url TEXT,
    is_token BOOLEAN DEFAULT FALSE
);

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuidv7(),
    username VARCHAR(20) NOT NULL UNIQUE,
    created_at timestamptz NOT NULL
);

CREATE TABLE mtg_decks (
    id UUID PRIMARY KEY DEFAULT uuidv7(),
    user_id UUID REFERENCES users(id) ON DELETE RESTRICT,
    name varchar(50),
    size int CHECK(size <= 200),
    format TEXT NOT NULL
);

CREATE TABLE user_mtg_decks (
    user_id UUID REFERENCES users(id) ON DELETE RESTRICT,
    deck_id UUID REFERENCES mtg_decks(id) ON DELETE RESTRICT
);

CREATE TABLE mtg_cards_in_decks (
    deck_id UUID REFERENCES mtg_decks(id) ON DELETE RESTRICT,
    card_id UUID REFERENCES mtg_cards(id) ON DELETE RESTRICT
);

-- Down Migration