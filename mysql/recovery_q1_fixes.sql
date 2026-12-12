-- =====================================================================
-- recovery_q1_fixes.sql   (run this ONE file)
-- Fixes three things reported after the Q1 import:
--   1) Remove the 2 duplicate fibroid SERVICE pages (keyword cannibalization).
--   2) Assign CATEGORY to the 10 new blog posts  -> category filters work.
--   3) Assign a unique AI-generated COVER IMAGE to each of the 10 new posts.
--
-- Safe / idempotent:
--   - Category UPDATEs never overwrite a category the team sets later.
--   - Image UPDATEs set the new cover when the post has no image OR still
--     has a temporary /assets/ placeholder, but NEVER overwrite a real
--     team-uploaded image under /images/ or /uploads/.
--   - Re-running changes nothing.
-- Category UUIDs (confirmed from existing data):
--   الأورام الليفية = 7f50bf4d-4c29-4385-b5a6-b93ca5db9ee1
--   الولادة        = 2d4dfa9c-e618-4133-953a-0e5d059cc7a1
-- Cover images: /public/assets/blog/*.jpg (committed to the repo, served
--   from the domain). Unique, professional, AI-generated, brand-matched.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1) Remove the two duplicate service pages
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
-- 3) Unique AI cover images for the 10 new blog posts.
--    Guard sets the cover when empty OR still a temporary /assets/
--    placeholder, but leaves any real /images/ or /uploads/ upload alone.
-- ---------------------------------------------------------------------
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroids-hub.jpg'
  WHERE `slug_ar`='الأورام-الليفية' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/symptoms.jpg'
  WHERE `slug_ar`='أعراض-الأورام-الليفية' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroids-pregnancy.jpg'
  WHERE `slug_ar`='هل-الورم-الليفي-يمنع-الحمل' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/myomectomy-vs-hysterectomy.jpg'
  WHERE `slug_ar`='الفرق-بين-استئصال-الورم-واستئصال-الرحم' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/laparoscopic-vs-open.jpg'
  WHERE `slug_ar`='المنظار-مقابل-الجراحة-المفتوحة-للورم-الليفي' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroid-recurrence.jpg'
  WHERE `slug_ar`='هل-يعود-الورم-الليفي-بعد-استئصاله' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/fibroid-recovery.jpg'
  WHERE `slug_ar`='التعافي-بعد-عملية-الورم-الليفي' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/painless-birth.jpg'
  WHERE `slug_ar`='الولادة-بدون-ألم' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/natural-vs-cesarean.jpg'
  WHERE `slug_ar`='الفرق-بين-الولادة-الطبيعية-والقيصرية' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');
UPDATE `blog_posts` SET `image_url`='/assets/blog/cesarean-recovery.jpg'
  WHERE `slug_ar`='التعافي-بعد-الولادة-القيصرية' AND (`image_url` IS NULL OR `image_url`='' OR `image_url` LIKE '/assets/%');

-- Verify:
--   SELECT slug_ar, category_id, image_url FROM blog_posts
--   WHERE slug_ar IN ('الأورام-الليفية','الولادة-بدون-ألم');
--   SELECT slug FROM services WHERE slug LIKE '%myomectomy%' OR slug LIKE '%during-cesarean%';
