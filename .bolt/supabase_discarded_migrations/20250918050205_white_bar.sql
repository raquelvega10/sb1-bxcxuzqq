/*
  # Add tarjeta field to pedidos_directos_remesas

  1. Changes
    - Add `tarjeta` field to store bank card information for transfers
    - Field is optional (nullable) as it's only needed for transfer payments

  2. Security
    - No additional RLS policies needed as it inherits from existing table policies
*/

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'pedidos_directos_remesas' AND column_name = 'tarjeta'
  ) THEN
    ALTER TABLE pedidos_directos_remesas ADD COLUMN tarjeta text;
  END IF;
END $$;