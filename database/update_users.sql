-- Agregar columna username si no existe
DO $$ 
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                  WHERE table_name='usuarios' AND column_name='username') THEN
        ALTER TABLE usuarios ADD COLUMN username VARCHAR(50) UNIQUE NOT NULL;
    END IF;
END $$;