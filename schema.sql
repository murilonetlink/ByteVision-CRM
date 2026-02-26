CREATE TABLE public.areas (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  nome text NOT NULL UNIQUE,
  CONSTRAINT areas_pkey PRIMARY KEY (id)
);
CREATE TABLE public.clientes (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  nome_contato text,
  nome_empresa text,
  email text UNIQUE,
  telefone text,
  responsavel integer,
  etapa text DEFAULT 'Aguardando retorno'::text,
  CONSTRAINT clientes_pkey PRIMARY KEY (id),
  CONSTRAINT fk_responsavel FOREIGN KEY (responsavel) REFERENCES public.funcionarios(id)
);
CREATE TABLE public.clientes_areas (
  cliente_id bigint NOT NULL,
  area_id bigint NOT NULL,
  CONSTRAINT clientes_areas_pkey PRIMARY KEY (cliente_id, area_id),
  CONSTRAINT clientes_areas_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id),
  CONSTRAINT clientes_areas_area_id_fkey FOREIGN KEY (area_id) REFERENCES public.areas(id)
);
CREATE TABLE public.clientes_posvenda (
  id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  nome_contato text,
  nome_empresa text,
  email text UNIQUE,
  telefone text,
  responsavel integer,
  etapa text DEFAULT 'Aguardando retorno'::text,
  CONSTRAINT clientes_posvenda_pkey PRIMARY KEY (id),
  CONSTRAINT clientes_posvenda_responsavel_fkey FOREIGN KEY (responsavel) REFERENCES public.funcionarios(id)
);
CREATE TABLE public.clientes_posvenda_areas (
  cliente_posvenda_id bigint NOT NULL,
  area_id bigint NOT NULL,
  CONSTRAINT clientes_posvenda_areas_pkey PRIMARY KEY (cliente_posvenda_id, area_id),
  CONSTRAINT clientes_posvenda_areas_area_id_fkey FOREIGN KEY (area_id) REFERENCES public.areas(id),
  CONSTRAINT clientes_posvenda_areas_cliente_posvenda_id_fkey FOREIGN KEY (cliente_posvenda_id) REFERENCES public.clientes_posvenda(id)
);
CREATE TABLE public.funcionarios (
  id integer NOT NULL DEFAULT nextval('funcionarios_id_seq'::regclass),
  nome text NOT NULL,
  CONSTRAINT funcionarios_pkey PRIMARY KEY (id)
);
CREATE TABLE public.historico_acoes (
  id integer NOT NULL DEFAULT nextval('historico_acoes_id_seq'::regclass),
  lead_id integer NOT NULL,
  data_acao timestamp with time zone DEFAULT now(),
  tipo_acao text NOT NULL,
  detalhes text,
  dados_antes jsonb,
  dados_depois jsonb,
  CONSTRAINT historico_acoes_pkey PRIMARY KEY (id),
  CONSTRAINT fk_lead FOREIGN KEY (lead_id) REFERENCES public.clientes(id)
);
CREATE TABLE public.historico_posvenda (
  id integer NOT NULL DEFAULT nextval('historico_posvenda_id_seq'::regclass),
  cliente_id integer NOT NULL,
  data_acao timestamp with time zone DEFAULT now(),
  tipo_acao text NOT NULL,
  detalhes text,
  dados_antes jsonb,
  dados_depois jsonb,
  CONSTRAINT historico_posvenda_pkey PRIMARY KEY (id),
  CONSTRAINT fk_cliente_posvenda FOREIGN KEY (cliente_id) REFERENCES public.clientes_posvenda(id)
);