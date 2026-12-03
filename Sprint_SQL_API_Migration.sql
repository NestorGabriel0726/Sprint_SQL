-- Migração incremental para habilitar autenticação da API REST.
-- Execute após o script original Sprint_SQL_Nestor_Gabriel_Oliveira_Ramos.sql.
USE sistema_bancario;

CREATE TABLE IF NOT EXISTS api_usuarios (
    titular_id VARCHAR(50) NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (titular_id),
    CONSTRAINT fk_api_usuarios_cliente
        FOREIGN KEY (titular_id) REFERENCES clientes(titular_id)
        ON DELETE CASCADE
);

-- Não insere senhas para clientes de demonstração existentes.
-- Cada usuário deverá criar seu acesso pelo endpoint POST /api/auth/registrar.
