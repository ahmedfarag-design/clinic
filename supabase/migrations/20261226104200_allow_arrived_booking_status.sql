ALTER TABLE public.bookings DROP CONSTRAINT IF EXISTS bookings_status_check;
ALTER TABLE public.bookings ADD CONSTRAINT bookings_status_check CHECK (status IN ('pending','confirmed','arrived','attended','noshow','cancelled'));
DO $m$ BEGIN EXECUTE replace(pg_get_functiondef('public.clinic_set_status(text,uuid,text)'::regprocedure), 'status=''arrived'' and p_status in (''attended'',''noshow'')', 'status=''arrived'' and p_status in (''attended'',''noshow'',''cancelled'')'); END $m$;
