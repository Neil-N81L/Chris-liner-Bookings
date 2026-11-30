-- Departures: Windhoek 06:30 from Wika Service Station, Oranjemund 06:00 from the Taxi Rank (applied to the live database on 2026-11-30).
update public.settings set
  data = jsonb_set(jsonb_set(jsonb_set(jsonb_set(data,
    '{WHK-OMD,point}', '"Wika Service Station"'), '{OMD-WHK,point}', '"Taxi Rank"'),
    '{WHK-OMD,time}', '"06:30"'), '{OMD-WHK,time}', '"06:00"'),
  updated_at = now()
where id = 1;
