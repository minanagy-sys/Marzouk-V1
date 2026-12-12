-- =====================================================================
-- recovery_q1_alt_text.sql
-- Adds descriptive, keyword-rich ALT text (ar/en) for the 10 new Q1 blog
-- cover images. Used as the hero <img alt> on each article page (SEO +
-- accessibility). Matched by English slug. Guard: only sets when empty,
-- so a manually written alt is never overwritten. Idempotent.
-- =====================================================================

UPDATE `blog_posts` SET `image_alt_ar`='رسم توضيحي للرحم مع الأورام الليفية وأنواعها', `image_alt_en`='Illustration of a uterus with fibroids and their types'
  WHERE `slug`='uterine-fibroids-guide' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='امرأة تشعر بأعراض الأورام الليفية في أسفل البطن', `image_alt_en`='Woman experiencing fibroid symptoms in the lower abdomen'
  WHERE `slug`='fibroid-symptoms' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='امرأة حامل ومتابعة الورم الليفي أثناء الحمل', `image_alt_en`='Pregnant woman and fibroid follow-up during pregnancy'
  WHERE `slug`='fibroids-and-pregnancy' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='الطبيب يشرح الفرق بين استئصال الورم الليفي واستئصال الرحم', `image_alt_en`='Doctor explaining the difference between myomectomy and hysterectomy'
  WHERE `slug`='myomectomy-vs-hysterectomy' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='عملية استئصال الورم الليفي بالمنظار الجراحي', `image_alt_en`='Laparoscopic (keyhole) fibroid removal surgery'
  WHERE `slug`='laparoscopic-vs-open-myomectomy' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='متابعة بالسونار للتأكد من عدم عودة الورم الليفي', `image_alt_en`='Ultrasound follow-up to check for fibroid recurrence'
  WHERE `slug`='fibroid-recurrence' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='امرأة تتعافى في المنزل بعد عملية استئصال الورم الليفي', `image_alt_en`='Woman recovering at home after fibroid removal surgery'
  WHERE `slug`='fibroid-surgery-recovery' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='أم تحتضن مولودها بعد ولادة بدون ألم', `image_alt_en`='Mother holding her newborn after a painless birth'
  WHERE `slug`='painless-birth-guide' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='استشارة الطبيب حول الفرق بين الولادة الطبيعية والقيصرية', `image_alt_en`='Doctor consultation about natural versus cesarean birth'
  WHERE `slug`='natural-vs-cesarean-birth' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');
UPDATE `blog_posts` SET `image_alt_ar`='أم تتعافى في المنزل وتحتضن طفلها بعد الولادة القيصرية', `image_alt_en`='Mother recovering at home holding her baby after a cesarean'
  WHERE `slug`='cesarean-recovery-guide' AND (`image_alt_ar` IS NULL OR `image_alt_ar`='');

-- Verify:
--   SELECT slug, image_alt_ar FROM blog_posts WHERE slug='uterine-fibroids-guide';
