-- Up Migration
CREATE TABLE drills (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    player_color CHAR(1) NOT NULL 
        CHECK (player_color IN ('w','b')),

    name TEXT NOT NULL, 

    moves JSONB NOT NULL
        CHECK (jsonb_typeof(moves) = 'array')

);
-- Down Migration

DROP TABLE drills; 