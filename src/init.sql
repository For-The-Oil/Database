CREATE TABLE IF NOT EXISTS "user" (
    "id" UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email TEXT UNIQUE NOT NULL,
    username VARCHAR(20) NOT NULL,
    password_hash VARCHAR(30) NOT NULL,
	last_connection TIMESTAMP DEFAULT NOW(),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS deck (
    "id" SERIAL PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES "user"("id") ON DELETE CASCADE,
    "name" VARCHAR(20) NOT NULL,
    "data" JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 4️⃣ Index utiles pour les performances
CREATE INDEX IF NOT EXISTS idx_user_email ON "user"(email);
CREATE INDEX IF NOT EXISTS idx_user_uuid ON "user"("id");
CREATE INDEX IF NOT EXISTS idx_deck_user_id ON deck(user_id);