SELECT username, tags.created_at
FROM users
JOIN (
    SELECT user_id, created_at FROM caption_tags
    UNION ALL
    SELECT user_id, created_at FROM photo_tags
) AS tags ON tags.user_id = users.id
WHERE tags.created_at < '2010-01-07';

--cte
with tags as(
    select user_id,created_at from photo_tags
    union all
    select user_id,created_at from comments tag
)
select username,tags.created_at from users 
join tags on tags.user_id=users.id 
where tags.created_at<'2010-01-07'