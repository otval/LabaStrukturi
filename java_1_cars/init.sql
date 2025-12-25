create TABLE IF NOT EXISTS profile
(
    id serial primary key,
    login text not null,
    password text not null,
    salt text not null
);



create TABLE IF NOT EXISTS cars
(
    id serial primary key,
    number text not null,
    year integer not null,
    vehicle_pass text not null,
    vehicle_regis text not null,
    profile_id integer not null,
    constraint fk_record_profile,
    references profile
);