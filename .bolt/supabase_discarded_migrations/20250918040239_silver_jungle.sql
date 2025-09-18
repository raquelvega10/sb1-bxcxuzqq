/*
  # Add estado field to pedidos_remesas table

  1. Changes
    - Add `estado` column to `pedidos_remesas` table with default value 'pendiente'
    - Add check constraint to ensure only valid status values

  2. Security
    - No changes to existing RLS policies
*/

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'pedidos_remesas' AND column_name = 'estado'
  ) THEN
    ALTER TABLE pedidos_remesas ADD COLUMN estado character varying DEFAULT 'pendiente';
    
    -- Add check constraint for valid status values
    ALTER TABLE pedidos_remesas ADD CONSTRAINT check_estado_values 
    CHECK (estado IN ('pendiente', 'contactado', 'cobrado', 'entregado'));
  END IF;
END $$;