-- Casa dos Tecidos — catálogo novo (66 tecidos, o mesmo do PDF e do PDV). Preços fictícios por enquanto.
-- Rode inteiro no Supabase: SQL Editor › New query › colar › Run. Pode rodar mais de uma vez.
--
-- 1. Guarda uma cópia do catálogo atual (só na primeira vez).
-- 2. Troca o catálogo do site pelos 66 tecidos, com as fotos do catálogo.
-- 3. Ajusta as inspirações e limpa a disponibilidade de tecidos que saíram.

create table if not exists public.site_content_backup (
  key      text primary key,
  data     jsonb not null,
  saved_at timestamptz not null default now()
);
alter table public.site_content_backup enable row level security;
revoke all on public.site_content_backup from anon, authenticated;

insert into public.site_content_backup (key, data)
select 'fabrics_antes_do_catalogo_novo', data from public.site_content where key = 'fabrics'
on conflict (key) do nothing;

insert into public.site_content (key, data)
values ('fabrics', $cat$[
  {
    "id": "plastico-termico-metalizado",
    "name": "Plástico Térmico Metalizado",
    "category": "Plásticos e mesa",
    "price": 24.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": false,
    "imageUrl": "img/tecidos/plastico-termico-metalizado.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#887445"
      }
    ]
  },
  {
    "id": "plastico-termico",
    "name": "Plástico Térmico",
    "category": "Plásticos e mesa",
    "price": 18.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": false,
    "imageUrl": "img/tecidos/plastico-termico.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#AD342B"
      }
    ]
  },
  {
    "id": "plastico-casual",
    "name": "Plástico Casual",
    "category": "Plásticos e mesa",
    "price": 12.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": false,
    "imageUrl": "img/tecidos/plastico-casual.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#8AA6B7"
      }
    ]
  },
  {
    "id": "plastico-termico-estampado",
    "name": "Plástico Térmico Estampado",
    "category": "Plásticos e mesa",
    "price": 21.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": true,
    "imageUrl": "img/tecidos/plastico-termico-estampado.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#C8B39A"
      }
    ]
  },
  {
    "id": "superflex-0-10",
    "name": "Superflex 0.10",
    "category": "Plásticos e mesa",
    "price": 15.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": false,
    "imageUrl": "img/tecidos/superflex-0-10.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B6BFC2"
      }
    ]
  },
  {
    "id": "plastico-rendado",
    "name": "Plástico Rendado",
    "category": "Plásticos e mesa",
    "price": 16.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": false,
    "imageUrl": "img/tecidos/plastico-rendado.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#ADA098"
      }
    ]
  },
  {
    "id": "atoalhado-de-mesa",
    "name": "Atoalhado de Mesa",
    "category": "Plásticos e mesa",
    "price": 19.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-silk",
    "featured": false,
    "imageUrl": "img/tecidos/atoalhado-de-mesa.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#C2B9A3"
      }
    ]
  },
  {
    "id": "algodao-cru-1-60-m",
    "name": "Algodão Cru 1,60 m",
    "category": "Algodão, linho e viscose",
    "price": 14.9,
    "composition": "",
    "width": "1,60 m",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/algodao-cru-1-60-m.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#BAAC91"
      }
    ]
  },
  {
    "id": "algodao-cru-2-50-m",
    "name": "Algodão Cru 2,50 m",
    "category": "Algodão, linho e viscose",
    "price": 22.9,
    "composition": "",
    "width": "2,50 m",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/algodao-cru-2-50-m.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B8A889"
      }
    ]
  },
  {
    "id": "pano-para-pintura",
    "name": "Pano para Pintura",
    "category": "Algodão, linho e viscose",
    "price": 12.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/pano-para-pintura.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#CCCAC5"
      }
    ]
  },
  {
    "id": "tricoline-lisa",
    "name": "Tricoline Lisa",
    "category": "Algodão, linho e viscose",
    "price": 19.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/tricoline-lisa.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#42709B"
      }
    ]
  },
  {
    "id": "linho-fio-tinto",
    "name": "Linho Fio Tinto",
    "category": "Algodão, linho e viscose",
    "price": 32.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/linho-fio-tinto.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#879399"
      }
    ]
  },
  {
    "id": "linho-alfaiataria",
    "name": "Linho Alfaiataria",
    "category": "Algodão, linho e viscose",
    "price": 42.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": true,
    "imageUrl": "img/tecidos/linho-alfaiataria.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#9A8265"
      }
    ]
  },
  {
    "id": "viscose-pesada",
    "name": "Viscose Pesada",
    "category": "Algodão, linho e viscose",
    "price": 26.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/viscose-pesada.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#68743F"
      }
    ]
  },
  {
    "id": "viscolight",
    "name": "Viscolight",
    "category": "Algodão, linho e viscose",
    "price": 22.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/viscolight.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B4755B"
      }
    ]
  },
  {
    "id": "rayon-liso",
    "name": "Rayon Liso",
    "category": "Algodão, linho e viscose",
    "price": 21.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/rayon-liso.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#2A6165"
      }
    ]
  },
  {
    "id": "sensorial",
    "name": "Sensorial",
    "category": "Algodão, linho e viscose",
    "price": 29.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-linen",
    "featured": false,
    "imageUrl": "img/tecidos/sensorial.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#61412F"
      }
    ]
  },
  {
    "id": "cetim-3-m",
    "name": "Cetim 3 m",
    "category": "Cetins, crepes e fluidos",
    "price": 29.9,
    "composition": "",
    "width": "3 m",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": true,
    "imageUrl": "img/tecidos/cetim-3-m.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#A52934"
      }
    ]
  },
  {
    "id": "cetim-boucool",
    "name": "Cetim Boucool",
    "category": "Cetins, crepes e fluidos",
    "price": 24.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/cetim-boucool.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#A89477"
      }
    ]
  },
  {
    "id": "cetim-charmeuse-liso",
    "name": "Cetim Charmeuse Liso",
    "category": "Cetins, crepes e fluidos",
    "price": 22.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/cetim-charmeuse-liso.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#2B4886"
      }
    ]
  },
  {
    "id": "charmeuse",
    "name": "Charmeuse",
    "category": "Cetins, crepes e fluidos",
    "price": 19.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/charmeuse.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#9C6880"
      }
    ]
  },
  {
    "id": "charmeuse-spandex",
    "name": "Charmeuse Spandex",
    "category": "Cetins, crepes e fluidos",
    "price": 27.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/charmeuse-spandex.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#236151"
      }
    ]
  },
  {
    "id": "musseline",
    "name": "Musseline",
    "category": "Cetins, crepes e fluidos",
    "price": 18.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/musseline.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#CB9B8B"
      }
    ]
  },
  {
    "id": "crepe-new-sab",
    "name": "Crepe New Sab.",
    "category": "Cetins, crepes e fluidos",
    "price": 26.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/crepe-new-sab.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#78364C"
      }
    ]
  },
  {
    "id": "crepe-new-look-barbie",
    "name": "Crepe New Look (Barbie)",
    "category": "Cetins, crepes e fluidos",
    "price": 32.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/crepe-new-look-barbie.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#AE3C69"
      }
    ]
  },
  {
    "id": "crepe-duna-air-flow",
    "name": "Crepe Duna (Air Flow)",
    "category": "Cetins, crepes e fluidos",
    "price": 34.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/crepe-duna-air-flow.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#A88A6B"
      }
    ]
  },
  {
    "id": "crepe-larissa-t",
    "name": "Crepe Larissa T",
    "category": "Cetins, crepes e fluidos",
    "price": 29.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/crepe-larissa-t.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#2B436A"
      }
    ]
  },
  {
    "id": "crepe-vogue-amanda",
    "name": "Crepe Vogue (Amanda)",
    "category": "Cetins, crepes e fluidos",
    "price": 34.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": true,
    "imageUrl": "img/tecidos/crepe-vogue-amanda.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#5E1D2F"
      }
    ]
  },
  {
    "id": "new-look",
    "name": "New Look",
    "category": "Cetins, crepes e fluidos",
    "price": 28.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/new-look.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#3F664F"
      }
    ]
  },
  {
    "id": "tafeta-forro",
    "name": "Tafetá Forro",
    "category": "Cetins, crepes e fluidos",
    "price": 9.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/tafeta-forro.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#7A628F"
      }
    ]
  },
  {
    "id": "voil-liso-3-m",
    "name": "Voil Liso 3 m",
    "category": "Cetins, crepes e fluidos",
    "price": 16.9,
    "composition": "",
    "width": "3 m",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/voil-liso-3-m.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#C5C0B9"
      }
    ]
  },
  {
    "id": "poly-voil-3-m",
    "name": "Poly Voil 3 m",
    "category": "Cetins, crepes e fluidos",
    "price": 14.9,
    "composition": "",
    "width": "3 m",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-crepe",
    "featured": false,
    "imageUrl": "img/tecidos/poly-voil-3-m.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#BAAE9D"
      }
    ]
  },
  {
    "id": "tule-bordado",
    "name": "Tule Bordado",
    "category": "Tules, rendas e brilho",
    "price": 59.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": true,
    "imageUrl": "img/tecidos/tule-bordado.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#C2B5AA"
      }
    ]
  },
  {
    "id": "tule-3d",
    "name": "Tule 3D",
    "category": "Tules, rendas e brilho",
    "price": 64.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": true,
    "imageUrl": "img/tecidos/tule-3d.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#C7A0A8"
      }
    ]
  },
  {
    "id": "tule-perola",
    "name": "Tule Pérola",
    "category": "Tules, rendas e brilho",
    "price": 49.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-perola.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B5ADA5"
      }
    ]
  },
  {
    "id": "tule-poa",
    "name": "Tule Poá",
    "category": "Tules, rendas e brilho",
    "price": 24.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-poa.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#646265"
      }
    ]
  },
  {
    "id": "renda-puff",
    "name": "Renda Puff",
    "category": "Tules, rendas e brilho",
    "price": 54.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/renda-puff.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#965057"
      }
    ]
  },
  {
    "id": "tule-explosao",
    "name": "Tule Explosão",
    "category": "Tules, rendas e brilho",
    "price": 39.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-explosao.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#616C8D"
      }
    ]
  },
  {
    "id": "tule-fantasy",
    "name": "Tule Fantasy",
    "category": "Tules, rendas e brilho",
    "price": 34.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-fantasy.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#AB9CB9"
      }
    ]
  },
  {
    "id": "paete",
    "name": "Paetê",
    "category": "Tules, rendas e brilho",
    "price": 44.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/paete.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#7C632B"
      }
    ]
  },
  {
    "id": "tule-e-l",
    "name": "Tule E.L.",
    "category": "Tules, rendas e brilho",
    "price": 19.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-e-l.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B7787F"
      }
    ]
  },
  {
    "id": "glitter",
    "name": "Glitter",
    "category": "Tules, rendas e brilho",
    "price": 29.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/glitter.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#79797E"
      }
    ]
  },
  {
    "id": "tule-glitter",
    "name": "Tule Glitter",
    "category": "Tules, rendas e brilho",
    "price": 27.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-glitter.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#6FA5A0"
      }
    ]
  },
  {
    "id": "tule-spandex",
    "name": "Tule Spandex",
    "category": "Tules, rendas e brilho",
    "price": 24.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/tule-spandex.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#C7A78F"
      }
    ]
  },
  {
    "id": "foil-dance",
    "name": "Foil Dance",
    "category": "Tules, rendas e brilho",
    "price": 36.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-tulle",
    "featured": false,
    "imageUrl": "img/tecidos/foil-dance.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#6A3B6C"
      }
    ]
  },
  {
    "id": "bengaline-denim",
    "name": "Bengaline Denim",
    "category": "Alfaiataria e encorpados",
    "price": 39.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/bengaline-denim.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#395479"
      }
    ]
  },
  {
    "id": "microfibra-gabardine",
    "name": "Microfibra Gabardine",
    "category": "Alfaiataria e encorpados",
    "price": 29.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/microfibra-gabardine.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#344258"
      }
    ]
  },
  {
    "id": "montaria",
    "name": "Montaria",
    "category": "Alfaiataria e encorpados",
    "price": 34.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/montaria.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#212227"
      }
    ]
  },
  {
    "id": "mont-crep",
    "name": "Mont. Crep.",
    "category": "Alfaiataria e encorpados",
    "price": 36.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/mont-crep.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#684D3B"
      }
    ]
  },
  {
    "id": "montaria-c",
    "name": "Montaria C.",
    "category": "Alfaiataria e encorpados",
    "price": 32.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/montaria-c.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#4F202C"
      }
    ]
  },
  {
    "id": "alfaiataria-klein",
    "name": "Alfaiataria Klein",
    "category": "Alfaiataria e encorpados",
    "price": 44.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/alfaiataria-klein.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#847D73"
      }
    ]
  },
  {
    "id": "alfaiataria-genova",
    "name": "Alfaiataria Gênova",
    "category": "Alfaiataria e encorpados",
    "price": 46.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": true,
    "imageUrl": "img/tecidos/alfaiataria-genova.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#8A7963"
      }
    ]
  },
  {
    "id": "zibeline-liquid",
    "name": "Zibeline Liquid",
    "category": "Alfaiataria e encorpados",
    "price": 49.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/zibeline-liquid.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#958876"
      }
    ]
  },
  {
    "id": "oxford-estampado",
    "name": "Oxford Estampado",
    "category": "Alfaiataria e encorpados",
    "price": 17.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/oxford-estampado.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B5A596"
      }
    ]
  },
  {
    "id": "oxford-strech",
    "name": "Oxford Strech",
    "category": "Alfaiataria e encorpados",
    "price": 19.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/oxford-strech.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B03828"
      }
    ]
  },
  {
    "id": "matalasse-liso",
    "name": "Matalassê Liso",
    "category": "Alfaiataria e encorpados",
    "price": 34.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/matalasse-liso.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B9B1A5"
      }
    ]
  },
  {
    "id": "matalasse-estampado",
    "name": "Matalassê Estampado",
    "category": "Alfaiataria e encorpados",
    "price": 39.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-wool",
    "featured": false,
    "imageUrl": "img/tecidos/matalasse-estampado.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#A2A8A8"
      }
    ]
  },
  {
    "id": "prada-two-way",
    "name": "Prada Two Way",
    "category": "Malhas e elastano",
    "price": 32.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/prada-two-way.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#202C45"
      }
    ]
  },
  {
    "id": "two-way-spandex",
    "name": "Two Way Spandex",
    "category": "Malhas e elastano",
    "price": 34.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/two-way-spandex.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#993C2A"
      }
    ]
  },
  {
    "id": "salinas",
    "name": "Salinas",
    "category": "Malhas e elastano",
    "price": 29.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/salinas.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#2A6F75"
      }
    ]
  },
  {
    "id": "new-span",
    "name": "New Span",
    "category": "Malhas e elastano",
    "price": 31.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/new-span.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#A34D6A"
      }
    ]
  },
  {
    "id": "malha-canelada",
    "name": "Malha Canelada",
    "category": "Malhas e elastano",
    "price": 26.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": true,
    "imageUrl": "img/tecidos/malha-canelada.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#997453"
      }
    ]
  },
  {
    "id": "scuba-suede",
    "name": "Scuba Suede",
    "category": "Malhas e elastano",
    "price": 36.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/scuba-suede.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#8E5E3A"
      }
    ]
  },
  {
    "id": "malha-pettenati",
    "name": "Malha Pettenati",
    "category": "Malhas e elastano",
    "price": 28.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/malha-pettenati.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#626970"
      }
    ]
  },
  {
    "id": "veludo-cristal",
    "name": "Veludo Cristal",
    "category": "Malhas e elastano",
    "price": 39.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/veludo-cristal.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#552E44"
      }
    ]
  },
  {
    "id": "helanca-light-lisa",
    "name": "Helanca Light Lisa",
    "category": "Malhas e elastano",
    "price": 18.9,
    "composition": "",
    "width": "",
    "gsm": "",
    "drape": "",
    "uses": "",
    "care": "",
    "swatchClass": "swatch-knit",
    "featured": false,
    "imageUrl": "img/tecidos/helanca-light-lisa.jpg",
    "colors": [
      {
        "name": "A combinar",
        "hex": "#B09935"
      }
    ]
  }
]$cat$::jsonb)
on conflict (key) do update set data = excluded.data, updated_at = now();

update public.site_content sc
set data = (
  select coalesce(jsonb_agg(
    case when (i->>'fabricId') in ('plastico-termico-metalizado', 'plastico-termico', 'plastico-casual', 'plastico-termico-estampado', 'superflex-0-10', 'plastico-rendado', 'atoalhado-de-mesa', 'algodao-cru-1-60-m', 'algodao-cru-2-50-m', 'pano-para-pintura', 'tricoline-lisa', 'linho-fio-tinto', 'linho-alfaiataria', 'viscose-pesada', 'viscolight', 'rayon-liso', 'sensorial', 'cetim-3-m', 'cetim-boucool', 'cetim-charmeuse-liso', 'charmeuse', 'charmeuse-spandex', 'musseline', 'crepe-new-sab', 'crepe-new-look-barbie', 'crepe-duna-air-flow', 'crepe-larissa-t', 'crepe-vogue-amanda', 'new-look', 'tafeta-forro', 'voil-liso-3-m', 'poly-voil-3-m', 'tule-bordado', 'tule-3d', 'tule-perola', 'tule-poa', 'renda-puff', 'tule-explosao', 'tule-fantasy', 'paete', 'tule-e-l', 'glitter', 'tule-glitter', 'tule-spandex', 'foil-dance', 'bengaline-denim', 'microfibra-gabardine', 'montaria', 'mont-crep', 'montaria-c', 'alfaiataria-klein', 'alfaiataria-genova', 'zibeline-liquid', 'oxford-estampado', 'oxford-strech', 'matalasse-liso', 'matalasse-estampado', 'prada-two-way', 'two-way-spandex', 'salinas', 'new-span', 'malha-canelada', 'scuba-suede', 'malha-pettenati', 'veludo-cristal', 'helanca-light-lisa') then i
         else i || jsonb_build_object('fabricId',
           case i->>'fabricId'
             when 'crepe-amanda' then 'crepe-vogue-amanda'
             when 'zibeline-seda' then 'zibeline-liquid'
             when 'linho-misto' then 'linho-alfaiataria'
             when 'linho-puro' then 'linho-alfaiataria'
             when 'tule-bordado-3d' then 'tule-bordado'
             when 'tricoline-liso' then 'tricoline-lisa'
             else 'linho-fio-tinto' end)
    end order by ord), '[]'::jsonb)
  from jsonb_array_elements(sc.data) with ordinality as x(i, ord)
), updated_at = now()
where sc.key = 'inspirations' and jsonb_typeof(sc.data) = 'array';

do $$
begin
  delete from public.disponibilidade where fabric_id not in ('plastico-termico-metalizado', 'plastico-termico', 'plastico-casual', 'plastico-termico-estampado', 'superflex-0-10', 'plastico-rendado', 'atoalhado-de-mesa', 'algodao-cru-1-60-m', 'algodao-cru-2-50-m', 'pano-para-pintura', 'tricoline-lisa', 'linho-fio-tinto', 'linho-alfaiataria', 'viscose-pesada', 'viscolight', 'rayon-liso', 'sensorial', 'cetim-3-m', 'cetim-boucool', 'cetim-charmeuse-liso', 'charmeuse', 'charmeuse-spandex', 'musseline', 'crepe-new-sab', 'crepe-new-look-barbie', 'crepe-duna-air-flow', 'crepe-larissa-t', 'crepe-vogue-amanda', 'new-look', 'tafeta-forro', 'voil-liso-3-m', 'poly-voil-3-m', 'tule-bordado', 'tule-3d', 'tule-perola', 'tule-poa', 'renda-puff', 'tule-explosao', 'tule-fantasy', 'paete', 'tule-e-l', 'glitter', 'tule-glitter', 'tule-spandex', 'foil-dance', 'bengaline-denim', 'microfibra-gabardine', 'montaria', 'mont-crep', 'montaria-c', 'alfaiataria-klein', 'alfaiataria-genova', 'zibeline-liquid', 'oxford-estampado', 'oxford-strech', 'matalasse-liso', 'matalasse-estampado', 'prada-two-way', 'two-way-spandex', 'salinas', 'new-span', 'malha-canelada', 'scuba-suede', 'malha-pettenati', 'veludo-cristal', 'helanca-light-lisa');
exception when undefined_table then null;
end $$;

select jsonb_array_length(data) as tecidos_no_site from public.site_content where key = 'fabrics';
