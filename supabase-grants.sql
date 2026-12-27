-- Chạy SAU supabase-schema.sql. Quyền ghi vẫn bị RLS giới hạn cho giáo viên đã đăng nhập.
grant usage on schema public to anon, authenticated;

grant select, insert, update, delete on
  public.schools, public.grades, public.classes, public.students, public.questions,
  public.game_sessions, public.score_history, public.class_posts, public.app_config
to anon, authenticated;

grant execute on function
  public.is_teacher_request(),
  public.verify_teacher_pin(text),
  public.change_teacher_pin(text, text),
  public.logout_teacher_session(text)
to anon, authenticated;
