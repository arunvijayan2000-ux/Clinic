create table if not exists users (
  id serial primary key,
  name text not null,
  email text unique not null,
  password_hash text not null,
  role text not null default 'patient' check (role in ('patient','doctor')),
  license_no text
);
create table if not exists consults (
  id serial primary key,
  patient_id int not null references users(id),
  age int not null,
  allergies text not null,
  medicines text not null,
  symptoms text not null,
  ai_advice text not null,
  status text not null default 'waiting' check (status in ('waiting','reviewed')),
  doctor_id int references users(id),
  doctor_note text,
  prescription text,
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);
