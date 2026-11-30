-- Departure points: Windhoek at Wika Service Station, Oranjemund at the Taxi Rank (applied to the live database on 2026-11-30).
update public.settings set
  data = jsonb_set(jsonb_set(data, '{WHK-OMD,point}', '"Wika Service Station"'), '{OMD-WHK,point}', '"Taxi Rank"'),
  updated_at = now()
where id = 1;
