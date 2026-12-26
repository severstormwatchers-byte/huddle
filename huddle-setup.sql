create table channels (id bigint generated always as identity primary key, name text unique not null check (length(name) between 1 and 30));
create table messages (id bigint generated always as identity primary key,
  channel_id bigint not null references channels on delete cascade,
  user_id uuid not null default auth.uid(), name text, is_owner boolean,
  body text not null check (length(body) between 1 and 1000), created_at timestamptz default now());
create function stamp() returns trigger language plpgsql as $$ begin
  new.user_id := auth.uid();
  new.name := left(coalesce(auth.jwt()->'user_metadata'->>'name','Member'),24);
  new.is_owner := coalesce(auth.jwt()->>'email' = 'marshallarends361@gmail.com', false);
  return new; end $$;
create trigger stamp before insert on messages for each row execute function stamp();
alter table channels enable row level security;
alter table messages enable row level security;
grant select, insert on channels to authenticated;
grant select, insert, delete on messages to authenticated;
grant update (body) on messages to authenticated;
create policy c_read on channels for select to authenticated using (true);
create policy c_add on channels for insert to authenticated with check (true);
create policy m_read on messages for select to authenticated using (true);
create policy m_add on messages for insert to authenticated with check (true);
create policy m_edit on messages for update to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy m_del on messages for delete to authenticated
  using (user_id = auth.uid() or auth.jwt()->>'email' = 'marshallarends361@gmail.com');
insert into channels (name) values ('general');
alter publication supabase_realtime add table messages, channels;
