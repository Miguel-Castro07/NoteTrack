-- Special type for tasks table
CREATE TYPE task_status AS ENUM ('DONE', 'TODO', 'POSTPONED', 'CANCELLED');

-- Tasks table
CREATE TABLE tasks (
    id_task INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_account INTEGER NOT NULL,
    id_category INTEGER,
    title VARCHAR(150) NOT NULL,
    description VARCHAR(200),
    status task_status NOT NULL DEFAULT 'TODO',
    priority INTEGER CHECK (priority BETWEEN 0 AND 5),
    original_date DATE DEFAULT CURRENT_DATE NOT NULL,
    due_date DATE NOT NULL CHECK (due_date >= original_date),
    num_postponements INTEGER DEFAULT 0 CHECK(num_postponements >= 0) NOT NULL,

    CONSTRAINT fk_id_account
    FOREIGN KEY (id_account) REFERENCES accounts(id_account) ON DELETE CASCADE,
    CONSTRAINT fk_id_category
    FOREIGN KEY (id_category) REFERENCES categories(id_category) ON DELETE SET NULL
);