CREATE table users(
id serial primary key,
username varchar(40) not null,
created_at timestamp with time zone default current_timestamp,
updated_at timestamp with time zone default current_timestamp,
avatar varchar(40),
bio varchar(400),
phone varchar(20),
email varchar(40),
password varchar(30),
status varchar(15),
check(coalesce(phone,email) is not null)

);

CREATE TABLE posts (
id SERIAL PRIMARY KEY,
created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
url VARCHAR (200) NOT NULL,
caption VARCHAR (240),
lat REAL CHECK (lat IS NULL OR (lat >= -90 AND lat <= 90)),
lng REAL CHECK (lng IS NULL OR (lng >= -180 AND lng <= 180)),
user_id int not null references users(id) on delete cascade
);

CREATE TABLE comments (
id SERIAL PRIMARY KEY,
created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
contents VARCHAR (240) NOT NULL,
user_id INTEGER NOT NULL REFERENCES users (id) ON DELETE CASCADE,
post_id INTEGER NOT NULL REFERENCES posts (id) ON DELETE CASCADE
);

CREATE TABLE likes (
id SERIAL PRIMARY KEY,
created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
user_id INTEGER NOT NULL REFERENCES users (id) ON DELETE CASCADE,
post_id INTEGER REFERENCES posts (id) on delete cascade,
comment_id INTEGER REFERENCES comments (id) on delete cascade,
check(
coalesce(post_id::boolean::integer,0)+coalesce(comment_id::boolean::integer,0)=1

),
unique(user_id,post_id,comment_id)
);

CREATE TABLE photo_tags (
id SERIAL PRIMARY KEY,
created_at TIMESTAMP WITH TIME ZOME DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP WITH TIME ZOME DEFAULT CURRENT_TIMESTAMP,
user_id INTEGER NOT NULL REFERENCES users (id) ON DELETE CASCADE,
post_id INTEGER NOT NULL REFERENCES posts (id) ON DELETE CASCADE,
X INTEGER NOT NULL,
y INTEGER NOT NULL,
UNIQUE (user_id, post_id)
);

CREATE TABLE caption_tags (
id SERIAL PRIMARY KEY,
created_at TIMESTAMP WITH TIME ZOnE DEFAULT CURRENT_TIMESTAMP,
user_id INTEGER NOT NULL REFERENCES users (id) ON DELETE CASCADE,
post_id INTEGER NOT NULL REFERENCES posts (id) ON DELETE CASCADE,
UNIQUE (user_id, post_id)
);

CREATE TABLE hashtags (
id SERIAL PRIMARY KEY,
created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
title VARCHAR (20) NOT NULL UNIQUE
);

CREATE TABLE hashtags_posts (
id SERIAL PRIMARY KEY,
hashtag_id int not null references hashtags(id) on delete cascade,
post_id int not null references posts(id) on delete cascade,
unique(hashtag_id,post_id)
);

CREATE TABLE followers (
id SERIAL PRIMARY KEY,
created_at timestamp with time zone default current_timestamp,
leader_id integer not null references users(id) on delete cascade,
follower_id integer not null references users(id) on delete cascade,
unique(leader_id,follower_id)
);

