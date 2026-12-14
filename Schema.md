CREATE TABLE cards (
    id UUID PRIMARY KEY,
    oracle_id UUID NOT NULL,
    name TEXT NOT NULL,
    oracle_text TEXT,
    card_type TEXT,
    cmc numeric,
    mana_cost TEXT,
    rarity VARCHAR(20),
    set_code VARCHAR(10),
    is_double_faced BOOLEAN DEFAULT FALSE,
    front_image_url TEXT NOT NULL,
    back_image_url TEXT,
    is_token BOOLEAN DEFAULT FALSE,
    image_uri TEXT,
    searchable_text TEXT,
    raw_data JSONB NOT NULL
);


```mermaid
erDiagram

    DECKS {
        uuid id PK "UUIDv7"
        varchar deck_name
        int deck_size
        varchar type "COMMANDER OR STANDARD ETC"
        timestamptz created_at
    }

    CARDS {
        uuid id PK "UUIDv7"
        varchar name "Not NULL"
        numeric coverted_mana_cost
        text_array colors "{U},{W}"
        text_array color_identity
        text 
        timestamptz created_at
    }

    USERS {
        uuid id PK "UUIDv7"
        uuid deck_id FK
        uuid card_id FK

        timestamptz created_at "audit/record time"
    }
```