-- Categories table
CREATE TABLE categories (
    id_category INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_account INTEGER NOT NULL,
    description VARCHAR(55) NOT NULL,
    UNIQUE (id_account, description),
    CONSTRAINT fk_id_account
    FOREIGN KEY (id_account)
    REFERENCES accounts(id_account) ON DELETE CASCADE
);