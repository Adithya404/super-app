-- Migration: 20261122143000_add_audit_columns.sql
-- Add missing audit columns (created_by, updated_by, updated_at) to sabre tables

BEGIN;

-- Add missing columns to sb_domain
ALTER TABLE sabre.sb_domain
  ADD COLUMN IF NOT EXISTS created_by TEXT DEFAULT 'system',
  ADD COLUMN IF NOT EXISTS updated_by TEXT,
  ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ DEFAULT NOW();

-- Set NOT NULL constraint for created_by after adding default values
ALTER TABLE sabre.sb_domain
  ALTER COLUMN created_by SET NOT NULL;

-- Set NOT NULL constraint for updated_at
ALTER TABLE sabre.sb_domain
  ALTER COLUMN updated_at SET NOT NULL;

-- Add missing columns to sb_resource
ALTER TABLE sabre.sb_resource
  ADD COLUMN IF NOT EXISTS updated_by TEXT,
  ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ DEFAULT NOW();

-- Set NOT NULL constraint for updated_at
ALTER TABLE sabre.sb_resource
  ALTER COLUMN updated_at SET NOT NULL;

-- Create index for efficient sorting by created_at
CREATE INDEX IF NOT EXISTS sb_domain_created_at_idx
  ON sabre.sb_domain (created_at DESC);

CREATE INDEX IF NOT EXISTS sb_resource_updated_at_idx
  ON sabre.sb_resource (updated_at DESC);

COMMIT;
