-- ======================================================
-- USERS
-- ======================================================
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- ======================================================
-- FRIENDSHIPS (solicitudes y amistades)
-- ======================================================
CREATE TABLE friendships (
    id BIGSERIAL PRIMARY KEY,
    requester_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    addressee_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'accepted', 'rejected')),
    created_at TIMESTAMP DEFAULT NOW(),
    UNIQUE (requester_id, addressee_id)
);

-- ======================================================
-- CONVERSATIONS
-- ======================================================
CREATE TABLE conversations (
    id BIGSERIAL PRIMARY KEY,
    type VARCHAR(20) NOT NULL CHECK (type IN ('private', 'group')),
    name VARCHAR(150), -- opcional, solo para grupos
    last_message_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW()
);

-- ======================================================
-- CONVERSATION_USERS (participantes de cada conversación)
-- ======================================================
CREATE TABLE conversation_users (
    conversation_id BIGINT NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    joined_at TIMESTAMP DEFAULT NOW(),
    PRIMARY KEY (conversation_id, user_id)
);

-- ======================================================
-- INDEXES (optimización)
-- ======================================================
CREATE INDEX idx_conversation_users_user ON conversation_users(user_id);
CREATE INDEX idx_conversations_last_message ON conversations(last_message_at);

-- ======================================================
-- Mensajes se recomiendan en NoSQL para alta escala
-- ======================================================
-- Ejemplo (opcional, para referencia):
-- Cada mensaje se guardaría en MongoDB o Cassandra con:
-- { conversation_id, sender_id, content, created_at, status, attachments }
