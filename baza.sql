CREATE TABLE public.users (
  id_user bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  username character varying NOT NULL,
  CONSTRAINT users_pkey PRIMARY KEY (id_user)
);
