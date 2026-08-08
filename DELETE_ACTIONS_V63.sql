
-- ============================================================
-- NUVY OBS HUB V6.3 - DELETE ACTIONS
-- Ejecutar UNA VEZ en Supabase > SQL Editor > New query > Run
-- ============================================================

create or replace function public.delete_feedback_as_director(feedback_uuid uuid)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_director() then
    raise exception 'Solo dirección puede eliminar feedback';
  end if;

  delete from public.feedback
  where id = feedback_uuid;

  return found;
end;
$$;

revoke all on function public.delete_feedback_as_director(uuid) from public;
grant execute on function public.delete_feedback_as_director(uuid) to authenticated;


create or replace function public.delete_hud_link_as_director(hud_link_uuid uuid)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_director() then
    raise exception 'Solo dirección puede eliminar HUD links';
  end if;

  delete from public.hud_links
  where id = hud_link_uuid;

  return found;
end;
$$;

revoke all on function public.delete_hud_link_as_director(uuid) from public;
grant execute on function public.delete_hud_link_as_director(uuid) to authenticated;
