--aggregate func: COUNT(),SUM(),AVG(),MIN(),MAX()

SELECT MAX(id) from comments;
SELECT user_id, max(id) from comments group by user_id;
select user_id,count(id) FROM comments group by user_id;
SELECT *FROM photos;
SELECT COUNT(user_id) FROM photos;
select count(*) from comments; --100
SELECT user_id,count(*) from comments group by user_id;

--orders: from->join->where->group by->having->order by

SELECT photo_id,count(*) from comments where photo_id<3 group by photo_id having count(*)>2;

select user_id,count(*) from comments
where photo_id <50
group by user_id
having count(*)>20;

DROP TABLE users;
DROP TABLE photos;
DROP TABLE comments;