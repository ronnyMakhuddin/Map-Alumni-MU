-- Skema database (dibuat otomatis oleh API saat pertama kali dipanggil; file ini untuk referensi)
create schema if not exists peta_alumni;
create table if not exists peta_alumni.alumni (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  nama text not null check (char_length(nama) between 2 and 120),
  tahun_masuk int check (tahun_masuk between 1900 and 2100),
  tahun_lulus int not null check (tahun_lulus between 1900 and 2100),
  unit text check (char_length(unit) <= 60),
  unit_nonformal text check (char_length(unit_nonformal) <= 60),
  asrama text check (char_length(asrama) <= 80),
  negara text not null default 'Indonesia' check (char_length(negara) <= 60),
  provinsi text check (char_length(provinsi) <= 80),
  kota text check (char_length(kota) <= 120),
  pekerjaan text check (char_length(pekerjaan) <= 120),
  instansi text check (char_length(instansi) <= 160),
  whatsapp text check (char_length(whatsapp) <= 20),
  lat double precision not null check (lat between -90 and 90),
  lng double precision not null check (lng between -180 and 180),
  lokasi_samar boolean not null default true,
  approved boolean not null default true,
  edit_token uuid not null default gen_random_uuid()
);
create index if not exists alumni_approved_idx on peta_alumni.alumni (approved, tahun_lulus);

-- Agenda kegiatan alumni (haul, reuni, kajian, …), dikelola dari halaman admin
create table if not exists peta_alumni.kegiatan (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  judul text not null check (char_length(judul) between 3 and 140),
  jenis text not null check (char_length(jenis) <= 40),
  mulai timestamptz not null,
  selesai timestamptz,
  tempat text check (char_length(tempat) <= 160),
  alamat text check (char_length(alamat) <= 240),
  lat double precision check (lat between -90 and 90),
  lng double precision check (lng between -180 and 180),
  penyelenggara text check (char_length(penyelenggara) <= 120),
  kontak text check (char_length(kontak) <= 20),
  tautan text check (char_length(tautan) <= 300),
  deskripsi text check (char_length(deskripsi) <= 2000),
  tampil boolean not null default true
);
create index if not exists kegiatan_mulai_idx on peta_alumni.kegiatan (tampil, mulai);

-- Moderasi: sembunyikan data tanpa menghapus
-- update peta_alumni.alumni set approved = false where id = 123;
