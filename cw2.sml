<data>

<!--UPDATE WITH YOUR USERNAME -->
    <USERNAME>Ng Jia Ning</USERNAME>

<!--START OF EXAMPLE   -->
    <question id="0">
        <answer>1094</answer>
    <sql>
      <![CDATA[   
            SELECT COUNT(*) FROM trajectory.tracking;
       ]]>
    </sql>
    </question>
<!--END OF EXAMPLE -->

<!--START OF YOUR ANSWERS and SQL STATEMENTS-->

    <question id="1">
        <answer>Hamlet (1907)</answer>
        <sql>
            <![CDATA[ 
SELECT title
FROM imdb.movies
ORDER BY year ASC
LIMIT 1;   
]]>
        </sql>
    </question>

    <question id="2">
        <answer>2</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(*)
FROM (
    SELECT movieid
    FROM imdb.movies2directors
    GROUP BY movieid
    HAVING COUNT(directorid) > 7
) t;   
]]>
        </sql>
    </question>

    <question id="3">
        <answer>1940</answer>
        <sql>
          <![CDATA[  
SELECT year
FROM imdb.movies
WHERE movieid = (
    SELECT movieid
    FROM imdb.movies2directors
    GROUP BY movieid
    ORDER BY COUNT(directorid) DESC
    LIMIT 1
);  
]]>
        </sql>
    </question>

    <question id="4">
        <answer>2500324</answer>
        <sql>
          <![CDATA[   
SELECT m2.actorid
FROM imdb.movies2actors m1
JOIN imdb.movies2actors m2
  ON m1.movieid = m2.movieid
WHERE m1.actorid = (
    SELECT actorid
    FROM imdb.actors
    WHERE name = 'Hanks, Tom'
)
AND m2.actorid <> m1.actorid
GROUP BY m2.actorid
ORDER BY COUNT(*) DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="5">
        <answer>3</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(DISTINCT actorid)
FROM (
    SELECT m1.actorid
    FROM imdb.movies2actors m1
    JOIN imdb.movies2actors m2
      ON m1.movieid = m2.movieid
     AND m1.actorid < m2.actorid
    GROUP BY m1.actorid, m2.actorid
    HAVING COUNT(*) > 10

    UNION

    SELECT m2.actorid
    FROM imdb.movies2actors m1
    JOIN imdb.movies2actors m2
      ON m1.movieid = m2.movieid
     AND m1.actorid < m2.actorid
    GROUP BY m1.actorid, m2.actorid
    HAVING COUNT(*) > 10
) t; ]]>
        </sql>
    </question>

    <question id="6">
        <answer>1930</answer>
        <sql>
          <![CDATA[  
SELECT (m.year / 10) * 10 AS decade
FROM imdb.movies m
JOIN imdb.ratings r
  ON m.movieid = r.movieid
GROUP BY decade
ORDER BY AVG(r.rank::numeric) DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="7">
        <answer>9</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(DISTINCT m.movieid)
FROM imdb.movies m
LEFT JOIN imdb.movies2directors md
  ON m.movieid = md.movieid
WHERE md.genre IS NULL;  ]]>
        </sql>
    </question>

    <question id="8">
        <answer>302</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(DISTINCT md.movieid)
FROM imdb.movies2directors md
JOIN imdb.directors d
  ON md.directorid = d.directorid
JOIN imdb.movies2writers mw
  ON md.movieid = mw.movieid
JOIN imdb.writers w
  ON mw.writerid = w.writerid
 AND w.name = d.name
WHERE EXISTS (
    SELECT 1
    FROM imdb.actors a
    WHERE a.name = d.name
)
AND NOT EXISTS (
    SELECT 1
    FROM imdb.actors a
    JOIN imdb.movies2actors ma
      ON a.actorid = ma.actorid
    WHERE a.name = d.name
      AND ma.movieid = md.movieid
);  ]]>
        </sql>
    </question>

    <question id="9">
        <answer>54501</answer>
        <sql>
          <![CDATA[   
SELECT md.directorid
FROM imdb.movies2directors md
JOIN imdb.runningtimes rt
  ON md.movieid = rt.movieid
WHERE regexp_replace(rt.time, '\D', '', 'g') <> ''
  AND regexp_replace(rt.time, '\D', '', 'g')::integer > 160
GROUP BY md.directorid
ORDER BY COUNT(DISTINCT md.movieid) DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="10">
        <answer>1694741</answer>
        <sql>
          <![CDATA[  
SELECT a.actorid
FROM imdb.actors a
JOIN imdb.movies2actors ma
  ON a.actorid = ma.actorid
JOIN imdb.movies m
  ON ma.movieid = m.movieid
LEFT JOIN imdb.movies2directors md
  ON ma.movieid = md.movieid
LEFT JOIN imdb.directors d
  ON md.directorid = d.directorid
WHERE m.year < 2015
GROUP BY a.actorid
HAVING COUNT(DISTINCT ma.movieid) > 43
   AND COUNT(DISTINCT CASE
       WHEN d.name = 'Spielberg, Steven' THEN ma.movieid
   END) >= 1;  ]]>
        </sql>
    </question>

    <question id="11">
        <answer>78</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(*)
FROM scenicornot.locations l
WHERE ST_DWithin(
    l.geom_bng,
    ST_SetSRID(ST_MakePoint(326623,523330), 27700),
    5000
);   ]]>
        </sql>
    </question>

    <question id="12">
        <answer>616</answer>
        <sql>
          <![CDATA[   
SELECT h.cell_id
FROM scenicornot.hexgrid10km h
JOIN scenicornot.locations l
  ON ST_Contains(h.geom, l.geom_bng)
GROUP BY h.cell_id
HAVING COUNT(*) >= 3
ORDER BY AVG(l.average) DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="13">
        <answer>2222</answer>
        <sql>
          <![CDATA[   
SELECT MAX(total_votes)
FROM (
    SELECT h.cell_id,
           SUM(array_length(string_to_array(l.votes, ','), 1)) AS total_votes
    FROM scenicornot.hexgrid10km h
    JOIN scenicornot.locations l
      ON ST_Contains(h.geom, l.geom_bng)
    GROUP BY h.cell_id
) t;   ]]>
        </sql>
    </question>

    <question id="14">
        <answer>1618，1688</answer>
        <sql>
          <![CDATA[   
WITH avg_scores AS (
    SELECT 
        h.cell_id,
        h.geom,
        AVG(l.average) AS avg_score
    FROM scenicornot.hexgrid10km h
    JOIN scenicornot.locations l
        ON ST_Contains(h.geom, l.geom_bng)
    GROUP BY h.cell_id, h.geom
)

SELECT
    LEAST(a.cell_id, b.cell_id) AS smaller_id,
    GREATEST(a.cell_id, b.cell_id) AS larger_id,
    ABS(a.avg_score - b.avg_score) AS diff
FROM avg_scores a
JOIN avg_scores b
    ON ST_Touches(a.geom, b.geom)
ORDER BY diff DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="15">
        <answer>2022-04-19 00:00:00</answer>
        <sql>
          <![CDATA[  
SELECT
    to_char(
        timestamp '2011-05-01 00:00:00'
        + interval '48 hours' * bucket,
        'YYYY-MM-DD HH24:MI:SS'
    ) AS period_start
FROM (
    SELECT floor(
        EXTRACT(EPOCH FROM (datetime - timestamp '2011-05-01 00:00:00'))
        / (48 * 3600)
    ) AS bucket,
    COUNT(*) AS quake_count
    FROM quakes.scotquakes
    GROUP BY bucket
    ORDER BY quake_count DESC
    LIMIT 1
) t;   ]]>
        </sql>
    </question>

    <question id="16">
        <answer>10</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(DISTINCT l.id)
FROM scenicornot.locations l
JOIN quakes.scotquakes q
ON ST_DWithin(l.geom_bng, q.geom, 100);   ]]>
        </sql>
    </question>

    <question id="17">
        <answer>13</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(DISTINCT cluster_id)
FROM (
    SELECT ST_ClusterDBSCAN(
        geom,
        eps := 15000,
        minpoints := 4
    ) OVER () AS cluster_id
    FROM quakes.scotquakes
) t
WHERE cluster_id IS NOT NULL;   ]]>
        </sql>
    </question>

    <question id="18">
        <answer>1.183</answer>
        <sql>
          <![CDATA[   
SELECT ROUND(AVG(spd)::numeric, 3)
FROM trajectory.tracking
WHERE userid = 'p3'
AND spd > 0;   ]]>
        </sql>
    </question>

    <question id="19">
        <answer>p1</answer>
        <sql>
          <![CDATA[   
SELECT userid
FROM trajectory.tracking
GROUP BY userid
ORDER BY COUNT(*) DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="20">
        <answer></answer>
        <sql>
          <![CDATA[   
SELECT userid
FROM (
    SELECT 
        userid,
        ST_Length(ST_MakeLine(geom ORDER BY datetime)) /
        ST_Distance(
            (ARRAY_AGG(geom ORDER BY datetime))[1],
            (ARRAY_AGG(geom ORDER BY datetime DESC))[1]
        ) AS sinuosity
    FROM trajectory.tracking
    GROUP BY userid
) t
ORDER BY sinuosity DESC
LIMIT 1;   ]]>
        </sql>
    </question>

    <question id="21">
        <answer>952</answer>
        <sql>
          <![CDATA[   
SELECT ROUND(
    ST_Length(
        ST_MakeLine(geom ORDER BY datetime)::geography
    )
)
FROM trajectory.tracking
WHERE userid = 'p3';   ]]>
        </sql>
    </question>

    <question id="22">
        <answer>7</answer>
        <sql>
          <![CDATA[   
SET statement_timeout = 0;

SELECT EXTRACT(MONTH FROM date_taken) AS month
FROM flickr.flickr_world
GROUP BY month
ORDER BY COUNT(*) DESC
LIMIT 1;   ]]>
        </sql>
    </question>


    <question id="23">
        <answer>19473027@N00</answer>
        <sql>
          <![CDATA[   
SELECT userid
FROM (
    SELECT 
        f.userid,
        COUNT(DISTINCT g.id) AS locations
    FROM flickr.flickr_edin f
    JOIN flickr.edin_grid100m g
    ON ST_Within(f.geom, g.geom)
    GROUP BY f.userid
) t
ORDER BY locations DESC
LIMIT 1;
   ]]>
        </sql>
    </question>

    <question id="24">
        <answer>87</answer>
        <sql>
          <![CDATA[   
SELECT COUNT(*)
FROM (
    SELECT osm_name
    FROM accident.network
    WHERE LOWER(osm_name) LIKE '%avenue%'
    GROUP BY osm_name
    HAVING COUNT(DISTINCT osm_id) > 1
) t;   ]]>
        </sql>
    </question>

    <question id="25">
        <answer>A</answer>
        <sql>
          <![CDATA[   SELECT route_name
FROM (
    
    SELECT 
        'A' AS route_name,
        COUNT(c.*) / (ST_Length(a.geom) / 1000.0) AS crash_per_km
    FROM accident.route_a a
    LEFT JOIN accident.edincrash c
        ON ST_DWithin(a.geom, c.geom, 15)
    GROUP BY a.geom

    UNION ALL

    SELECT 
        'B' AS route_name,
        COUNT(c.*) / (ST_Length(b.geom) / 1000.0) AS crash_per_km
    FROM accident.route_b b
    LEFT JOIN accident.edincrash c
        ON ST_DWithin(b.geom, c.geom, 15)
    GROUP BY b.geom

    UNION ALL

    SELECT 
        'C' AS route_name,
        COUNT(c.*) / (ST_Length(r.geom) / 1000.0) AS crash_per_km
    FROM accident.route_c r
    LEFT JOIN accident.edincrash c
        ON ST_DWithin(r.geom, c.geom, 15)
    GROUP BY r.geom

) t
ORDER BY crash_per_km DESC
LIMIT 1;   ]]>
        </sql>
    </question>


<!--END OF ANSWERS -->

</data>
