create database bai5;
use bai5;

create table users (
    user_id int primary key auto_increment,
    username varchar(50) unique not null,
    email varchar(100) unique not null,
    created_at date,
    follower_count int default 0,
    post_count int default 0
);

insert into users (username, email, created_at) values
('alice', 'alice@example.com', '2025-01-01'),
('bob', 'bob@example.com', '2025-01-02'),
('charlie', 'charlie@example.com', '2025-01-03');

delimiter //

create procedure add_user(
    in p_username varchar(50),
    in p_email varchar(100),
    in p_created_at date
)
begin
    insert into users (username, email, created_at)
    values (p_username, p_email, p_created_at);
end //

delimiter ;

delimiter //

create trigger trg_before_insert_user
before insert on users
for each row
begin
    -- kiểm tra email
    if new.email not like '%@%.%' then
        signal sqlstate '45000'
        set message_text = 'invalid email format';
    end if;

    -- kiểm tra username chỉ gồm chữ, số, underscore
    if new.username not regexp '^[a-zA-Z0-9_]+$' then
        signal sqlstate '45000'
        set message_text = 'invalid username format';
    end if;
end //

delimiter ;


call add_user('david_01', 'david01@gmail.com', '2025-01-05');

call add_user('emma_02', 'emmagmail.com', '2025-01-06');

call add_user('john@123', 'john123@gmail.com', '2025-01-07');

call add_user('mary#$', 'marygmail', '2025-01-08');

select * from users;
