-- Migration FC TOURNAMENT: ville, format UCL configurable et données de bracket.
-- Script non destructif: aucune table ni donnée existante n'est supprimée.

ALTER TABLE public.registrations
  ADD COLUMN IF NOT EXISTS city TEXT;

ALTER TABLE public.tournaments
  ADD COLUMN IF NOT EXISTS city TEXT;

ALTER TABLE public.tournaments
  ADD COLUMN IF NOT EXISTS league_rounds INT;

ALTER TABLE public.tournaments
  ADD COLUMN IF NOT EXISTS knockout_mode TEXT DEFAULT 'single';

ALTER TABLE public.tournaments
  ADD COLUMN IF NOT EXISTS qualified_participants INT;

ALTER TABLE public.tournaments
  ADD COLUMN IF NOT EXISTS bracket_data JSONB;

-- Le champ city reste optionnel en base pour préserver les anciens participants.
-- La contrainte obligatoire est appliquée par les formulaires d'inscription.
