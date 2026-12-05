CREATE TABLE public.users (
  id_users bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  username character varying NOT NULL UNIQUE,
  email character varying UNIQUE,
  password_hash character varying,
  punkty_wiarygodnosci bigint DEFAULT '10'::bigint,
  created_at timestamp with time zone,
  CONSTRAINT users_pkey PRIMARY KEY (id_users),
  CONSTRAINT users_id_users_fkey FOREIGN KEY (id_users) REFERENCES public.reports(id_user),
  CONSTRAINT users_id_users_fkey1 FOREIGN KEY (id_users) REFERENCES public.Report_Votes(id_user)
);
CREATE TABLE public.reports (
  id_report bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  id_user bigint NOT NULL UNIQUE,
  kategoria character varying,
  opis text,
  image_url character varying,
  created_at timestamp without time zone,
  expires_at timestamp without time zone,
  CONSTRAINT reports_pkey PRIMARY KEY (id_report),
  CONSTRAINT reports_id_report_fkey FOREIGN KEY (id_report) REFERENCES public.Report_Votes(id_Report)
);
CREATE TABLE public.Report_Votes (
  id_ReportVotes bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  id_Report bigint NOT NULL UNIQUE,
  id_user bigint NOT NULL UNIQUE,
  CONSTRAINT Report_Votes_pkey PRIMARY KEY (id_ReportVotes)
);
