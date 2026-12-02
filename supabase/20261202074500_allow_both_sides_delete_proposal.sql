create or replace function public.delete_direct_proposal(p_proposal_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.current_user_is_active() then
    raise exception 'Cuenta no habilitada';
  end if;

  delete from public.direct_proposals
  where id = p_proposal_id
    and (sender_id = auth.uid() or recipient_id = auth.uid());

  if not found then
    raise exception 'Propuesta no disponible o no tenés permiso para eliminarla';
  end if;
end;
$$;

revoke all on function public.delete_direct_proposal(uuid) from public;
grant execute on function public.delete_direct_proposal(uuid) to authenticated;
