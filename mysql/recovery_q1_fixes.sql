-- =====================================================================
-- recovery_q1_fixes.sql   (run this ONE file in phpMyAdmin > Import)
-- Robust version: matches blog posts by the ASCII English `slug`
-- (avoids any Arabic/Unicode matching issue on slug_ar).
--
-- Fixes:
--   1) Remove the 2 duplicate fibroid SERVICE pages.
--   2) Assign CATEGORY to the 10 new blog posts  -> category filters work.
--   3) Assign a unique AI cover image to each of the 10 new posts.
--
-- Guards: category only when empty; image when empty OR a temporary
-- /assets placeholder (never overwrites a real /images upload).
-- Idempotent — safe to re-run.
--
-- Category UUIDs:
--   الأورام الليفية = 7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1
--   الولادة        = 2d4dfa9c-e618-4133-953a-0e5d059cc7a1
-- =====================================================================

-- 1) Remove the two duplicate service pages ---------------------------
DELETE FROM `services`
WHERE `slug` IN ('fibroid-removal-during-cesarean', 'laparoscopic-myomectomy');

-- 2) Category assignment (match by English slug) ----------------------
-- Fibroid cluster -> الأورام الليفية
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='uterine-fibroids-guide'        AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='fibroid-symptoms'              AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='fibroids-and-pregnancy'        AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='myomectomy-vs-hysterectomy'    AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='laparoscopic-vs-open-myomectomy' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='fibroid-recurrence'            AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug`='fibroid-surgery-recovery'      AND (`category_id` IS NULL OR `category_id`='');

-- Birth cluster -> الولادة
UPDATE `blog_posts` SET `category_id`='2d4dfa9c-e618-4133-953a-0e5d059cc7a1'
  WHERE `slug`='painless-birth-guide'          AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='2d4dfa9c-e618-4133-953a-0e5d059cc7a1'
  WHERE `slug`='natural-vs-cesarean-birth'     AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='2d4dfa9c-e618-4133-953a-0e5d059cc7a1'
  WHERE `slug`='cesarean-recovery-guide'       AND (`category_id` IS NULL OR `category_id`='');

-- 3) Unique AI cover images (match by English slug) -------------------
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroids-hub.jpg'
  WHERE `slug`='uterine-fibroids-guide'        AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/symptoms.jpg'
  WHERE `slug`='fibroid-symptoms'              AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroids-pregnancy.jpg'
  WHERE `slug`='fibroids-and-pregnancy'        AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/myomectomy-vs-hysterectomy.jpg'
  WHERE `slug`='myomectomy-vs-hysterectomy'    AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/laparoscopic-vs-open.jpg'
  WHERE `slug`='laparoscopic-vs-open-myomectomy' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroid-recurrence.jpg'
  WHERE `slug`='fibroid-recurrence'            AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroid-recovery.jpg'
  WHERE `slug`='fibroid-surgery-recovery'      AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/painless-birth.jpg'
  WHERE `slug`='painless-birth-guide'          AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/natural-vs-cesarean.jpg'
  WHERE `slug`='natural-vs-cesarean-birth'     AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/cesarean-recovery.jpg'
  WHERE `slug`='cesarean-recovery-guide'       AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');

-- Verify (run in SQL tab):
--   SELECT slug FROM services WHERE slug IN ('fibroid-removal-during-cesarean','laparoscopic-myomectomy');  -- expect 0 rows
--   SELECT slug, category_id, image_url FROM blog_posts WHERE slug='uterine-fibroids-guide';
