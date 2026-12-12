-- =====================================================================
-- recovery_q1_fixes.sql   (run this ONE file)
-- Fixes three things reported after the Q1 import:
--   1) Remove the 2 duplicate fibroid SERVICE pages (keyword cannibalization).
--   2) Assign CATEGORY to the 10 new blog posts  -> category filters work.
--   3) Assign a COVER IMAGE to the 10 new blog posts -> no empty placeholder.
--
-- Safe / idempotent:
--   - Category + image UPDATEs are guarded so they never overwrite a real
--     value the team sets later via admin.
--   - Re-running changes nothing.
-- Category UUIDs (confirmed from existing data):
--   الأورام الليفية = 7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1
--   الولادة        = 2d4dfa9c-e618-4133-953a-0e5d059cc7a1
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1) Remove the two duplicate service pages
--    (fibroid depth already lives in the blog cluster + the existing
--     "استئصال الأورام الليفية المعقدة" service page.)
-- ---------------------------------------------------------------------
DELETE FROM `services`
WHERE `slug` IN ('fibroid-removal-during-cesarean', 'laparoscopic-myomectomy');

-- ---------------------------------------------------------------------
-- 2) Category assignment for the 10 new blog posts
-- ---------------------------------------------------------------------
-- Fibroid cluster -> الأورام الليفية
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='الأورام-الليفية' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='أعراض-الأورام-الليفية' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='هل-الورم-الليفي-يمنع-الحمل' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='الفرق-بين-استئصال-الورم-واستئصال-الرحم' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='المنظار-مقابل-الجراحة-المفتوحة-للورم-الليفي' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='هل-يعود-الورم-الليفي-بعد-استئصاله' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1'
  WHERE `slug_ar`='التعافي-بعد-عملية-الورم-الليفي' AND (`category_id` IS NULL OR `category_id`='');

-- Birth cluster -> الولادة
UPDATE `blog_posts` SET `category_id`='2d4dfa9c-e618-4133-953a-0e5d059cc7a1'
  WHERE `slug_ar`='الولادة-بدون-ألم' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='2d4dfa9c-e618-4133-953a-0e5d059cc7a1'
  WHERE `slug_ar`='الفرق-بين-الولادة-الطبيعية-والقيصرية' AND (`category_id` IS NULL OR `category_id`='');
UPDATE `blog_posts` SET `category_id`='2d4dfa9c-e618-4133-953a-0e5d059cc7a1'
  WHERE `slug_ar`='التعافي-بعد-الولادة-القيصرية' AND (`category_id` IS NULL OR `category_id`='');

-- ---------------------------------------------------------------------
-- 3) Cover images for the 10 new blog posts (varied across site assets).
--    Temporary covers — team can replace with real photos via admin.
--    Guarded: only sets when currently empty.
-- ---------------------------------------------------------------------
UPDATE `blog_posts` SET `image_url`='/assets/hero-surgery.jpg'
  WHERE `slug_ar`='الأورام-الليفية' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-doctor.jpg'
  WHERE `slug_ar`='أعراض-الأورام-الليفية' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-prenatal.jpg'
  WHERE `slug_ar`='هل-الورم-الليفي-يمنع-الحمل' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-doctor-dark.jpg'
  WHERE `slug_ar`='الفرق-بين-استئصال-الورم-واستئصال-الرحم' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-surgery.jpg'
  WHERE `slug_ar`='المنظار-مقابل-الجراحة-المفتوحة-للورم-الليفي' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/doctor-crop.png'
  WHERE `slug_ar`='هل-يعود-الورم-الليفي-بعد-استئصاله' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-doctor.jpg'
  WHERE `slug_ar`='التعافي-بعد-عملية-الورم-الليفي' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-prenatal.jpg'
  WHERE `slug_ar`='الولادة-بدون-ألم' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/hero-doctor-dark.jpg'
  WHERE `slug_ar`='الفرق-بين-الولادة-الطبيعية-والقيصرية' AND (`image_url` IS NULL OR `image_url`='');
UPDATE `blog_posts` SET `image_url`='/assets/doctor-crop.png'
  WHERE `slug_ar`='التعافي-بعد-الولادة-القيصرية' AND (`image_url` IS NULL OR `image_url`='');

-- Verify:
--   SELECT slug_ar, category_id, image_url FROM blog_posts
--   WHERE slug_ar IN ('الأورام-الليفية','الولادة-بدون-ألم');
--   SELECT slug FROM services WHERE slug LIKE '%myomectomy%' OR slug LIKE '%during-cesarean%';
