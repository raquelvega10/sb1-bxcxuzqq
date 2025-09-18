/*
  # Agregar campos importe_cobrar y referencia_pago a pedidos_directos_remesas

  1. Nuevos Campos
    - `importe_cobrar` (decimal) - Importe a cobrar en la moneda seleccionada
    - `referencia_pago` (text) - Referencia del pago realizado

  2. Modificaciones
    - Agregar campos a la tabla pedidos_directos_remesas
*/

DO $$
BEGIN
  -- Agregar campo importe_cobrar si no existe
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'pedidos_directos_remesas' AND column_name = 'importe_cobrar'
  ) THEN
    ALTER TABLE pedidos_directos_remesas ADD COLUMN importe_cobrar DECIMAL(10,2);
  END IF;

  -- Agregar campo referencia_pago si no existe
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'pedidos_directos_remesas' AND column_name = 'referencia_pago'
  ) THEN
    ALTER TABLE pedidos_directos_remesas ADD COLUMN referencia_pago TEXT;
  END IF;
END $$;