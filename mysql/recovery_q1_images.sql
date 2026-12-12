-- =====================================================================
-- recovery_q1_images.sql
-- Purpose: give the 10 new Q1 blog posts a cover image so they stop
--          rendering the empty "drop image here" placeholder on live.
--
-- These use EXISTING on-domain site assets (/assets/*) as a temporary
-- cover. They are a stopgap: the team should replace each with a real
-- unique image from the admin (drop-image), which stores it under
-- /images/<slug-ar>/... like the other posts.
--
-- SAFE / IDEMPOTENT:
--   Each UPDATE is guarded with (image_url IS NULL OR image_url = '')
--   so it will NEVER overwrite a real image added later by the team,
--   and re-running this file changes nothing once covers are set.
--
-- Matched by slug_ar (same keys used in recovery_q1_content.sql).
-- =====================================================================

-- ---- Fibroid cluster (hub + 6 articles) ----

UPDATE blog_posts SET image_url = '/assets/hero-surgery.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'الأورام-الليفية';

UPDATE blog_posts SET image_url = '/assets/hero-doctor.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'أعراض-الأورام-الليفية';

UPDATE blog_posts SET image_url = '/assets/hero-prenatal.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'هل-الورم-الليفي-يمنع-الحمل';

UPDATE blog_posts SET image_url = '/assets/hero-surgery.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'الفرق-بين-استئصال-الورم-واستئصال-الرحم';

UPDATE blog_posts SET image_url = '/assets/hero-surgery.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'المنظار-مقابل-الجراحة-المفتوحة-للورم-الليفي';

UPDATE blog_posts SET image_url = '/assets/hero-doctor.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'هل-يعود-الورم-الليفي-بعد-استئصاله';

UPDATE blog_posts SET image_url = '/assets/doctor-crop.png'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'التعافي-بعد-عملية-الورم-الليفي';

-- ---- Birth cluster (hub + 2 articles) ----

UPDATE blog_posts SET image_url = '/assets/hero-prenatal.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'الولادة-بدون-ألم';

UPDATE blog_posts SET image_url = '/assets/hero-prenatal.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'الفرق-بين-الولادة-الطبيعية-والقيصرية';

UPDATE blog_posts SET image_url = '/assets/hero-doctor.jpg'
WHERE (image_url IS NULL OR image_url = '') AND slug_ar = 'التعافي-بعد-الولادة-القيصرية';

-- ---- Safety net: any OTHER published post still missing a cover ----
-- (won't touch posts that already have an image)
UPDATE blog_posts SET image_url = '/assets/hero-doctor.jpg'
WHERE (image_url IS NULL OR image_url = '') AND is_published = 1;

-- Verify after import:
--   SELECT slug_ar, image_url FROM blog_posts
--   WHERE slug_ar IN ('الأورام-الليفية','الولادة-بدون-ألم');
