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

    GAME_HISTORY {
        uuid id PK "UUIDv7"
        text result "Win / Loss"
    }

    USERS {
        uuid id PK "UUIDv7, D8"
        uuid deck_id FK
        uuid card_id FK

        timestamptz created_at "audit/record time"
    }
```