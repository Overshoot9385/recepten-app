-- Bron-link van een recept mag alleen een gewoon webadres zijn (geen javascript: of data:)
alter table public.recipes add constraint recipes_source_url_http
  check (source_url is null or source_url = '' or source_url ~* '^https?://');
