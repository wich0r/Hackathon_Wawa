CREATE TABLE public.users (
  id_users bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  username character varying NOT NULL UNIQUE,
  CONSTRAINT users_pkey PRIMARY KEY (id_users)
);
