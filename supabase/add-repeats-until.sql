-- Stop a standing weekly visit from a chosen day, without hiding the weeks before it.
alter table public.appointments
  add column if not exists repeats_until date;

comment on column public.appointments.repeats_until is
  'First calendar day a standing weekly visit no longer appears. Earlier weeks stay visible.';
