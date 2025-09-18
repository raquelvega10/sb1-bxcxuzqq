/*
  # Agregar campo estado a pedidos_directos_remesas

  1. Cambios
    - Agregar columna `estado` a la tabla `pedidos_directos_remesas`
    - Establecer valores por defecto y restricciones
    - Actualizar registros existentes con estado 'pendiente'

  2. Estados disponibles
    - pendiente: Estado inicial
    - contactado: Cliente contactado
    - cobrado: Pago recibido
    - entregado: Remesa entregada
*/

-- Agregar columna estado si no existe
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'pedidos_directos_remesas' AND column_name = 'estado'
  ) THEN
    ALTER TABLE pedidos_directos_remesas ADD COLUMN estado character varying DEFAULT 'pendiente';
  END IF;
END $$;

-- Actualizar registros existentes que no tengan estado
UPDATE pedidos_directos_remesas 
SET estado = 'pendiente' 
WHERE estado IS NULL OR estado = '';

-- Agregar restricción para valores válidos
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.check_constraints
    WHERE constraint_name = 'pedidos_directos_remesas_estado_check'
  ) THEN
    ALTER TABLE pedidos_directos_remesas 
    ADD CONSTRAINT pedidos_directos_remesas_estado_check 
    CHECK (estado IN ('pendiente', 'contactado', 'cobrado', 'entregado'));
  END IF;
END $$;