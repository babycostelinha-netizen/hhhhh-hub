create table if not exists public.votes (id bigint generated always as identity primary key, match_id smallint not null check (match_id between 1 and 3), participant text not null, voter_token uuid not null, created_at timestamptz not null default now(), constraint votes_match_participant_check check ((match_id=1 and participant in ('Gutones AE','VHM Editz')) or (match_id=2 and participant in ('REV Editz','ArtStop43 Art')) or (match_id=3 and participant in ('Sicxz aep','Vicente TryHard'))), constraint votes_one_per_match unique (match_id,voter_token));
alter table public.votes enable row level security;
drop policy if exists "public can vote once per duel" on public.votes;
create policy "public can vote once per duel" on public.votes for insert to anon, authenticated with check (true);
drop policy if exists "admin can read votes" on public.votes;
create policy "admin can read votes" on public.votes for select to authenticated using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
