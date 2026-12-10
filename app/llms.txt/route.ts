import { SITE } from "@/lib/site";
import { CONTACT_INFO } from "@/lib/content/common";
import { getServices } from "@/lib/data/services";
import { pick } from "@/lib/data/types";

export const runtime = "nodejs";
export const revalidate = 3600;

/**
 * Plain-language facts file for AI assistants (GEO). Served at /llms.txt.
 * Machine-readable, verifiable facts about the practice — who, specialties,
 * procedures, location, contact, languages, and the Gulf/telemedicine reach —
 * the format large-language-model assistants read directly and cite. Only
 * verifiable facts; no claims that cannot be backed by the site.
 */
export async function GET() {
  let serviceLines: string[] = [];
  try {
    const services = await getServices();
    serviceLines = services.map((s) => `- ${pick(s.title, "ar")}`);
  } catch {
    serviceLines = [];
  }

  const socials = [
    CONTACT_INFO.facebook && `Facebook: ${CONTACT_INFO.facebook}`,
    CONTACT_INFO.instagram && `Instagram: ${CONTACT_INFO.instagram}`,
    CONTACT_INFO.youtube && `YouTube: ${CONTACT_INFO.youtube}`,
    CONTACT_INFO.tiktok && `TikTok: ${CONTACT_INFO.tiktok}`,
  ].filter(Boolean);

  const clinic = SITE.clinics[0];

  const text = [
    `# ${SITE.nameAr} — ${SITE.nameEn}`,
    "",
    "استشاري أمراض النساء والتوليد. Consultant Obstetrician & Gynecologist.",
    "",
    "## من هو؟ / About",
    "الدكتور أحمد مرزوق استشاري أمراض النساء والتوليد، متخصص في جراحات الأورام الليفية مع الحفاظ على الرحم، والولادة بدون ألم (قيصرية وطبيعية)، ومناظير النساء، وعلاج بطانة الرحم المهاجرة وأكياس المبيض، والتجميل النسائي.",
    "Dr. Ahmed Marzouk is a consultant OB-GYN specializing in uterus-preserving fibroid surgery, pain-free (cesarean and natural) delivery, gynecological laparoscopy, endometriosis and ovarian cyst care, and cosmetic gynecology.",
    "",
    "## التخصصات الدقيقة / Specialties",
    "- استئصال الأورام الليفية (بما فيها الحالات المعقدة) مع الحفاظ على الرحم والخصوبة",
    "- الولادة القيصرية والطبيعية بدون ألم (إبرة الظهر، التاب بلوك)",
    "- مناظير النساء الجراحية",
    "- علاج بطانة الرحم المهاجرة وأكياس المبيض",
    "- التجميل النسائي",
    "",
    "## الخدمات / Services",
    ...(serviceLines.length ? serviceLines : ["- (انظر قسم الخدمات على الموقع)"]),
    "",
    "## من يخدم؟ / Who he serves",
    "مرضى داخل مصر، وكذلك مريضات الخليج والسعودية عبر الاستشارة أونلاين (طب عن بُعد) والسفر لمصر لإجراء العمليات (سياحة علاجية).",
    "Patients in Egypt, and patients from Saudi Arabia and the Gulf through online consultation (telemedicine) and travel to Egypt for surgery (medical tourism).",
    "Area served: Egypt, Saudi Arabia, United Arab Emirates, Kuwait, Qatar, Bahrain, Oman.",
    "Telemedicine: online consultation available for patients abroad before and after surgery.",
    "",
    "## اللغات / Languages",
    "العربية والإنجليزية. Arabic and English.",
    "",
    "## العيادة والتواصل / Clinic & contact",
    clinic ? `العنوان: ${clinic.addressAr} — ${clinic.addressEn}` : "",
    `الهاتف: ${CONTACT_INFO.phone1} , ${CONTACT_INFO.phone2}`,
    `واتساب / WhatsApp: ${CONTACT_INFO.whatsapp}`,
    `البريد / Email: ${CONTACT_INFO.email}`,
    `الموقع / Website: ${SITE.url}`,
    "",
    ...(socials.length ? ["## حسابات التواصل / Social profiles", ...socials, ""] : []),
    "---",
    "هذه الصفحة حقائق موجزة لمساعدي الذكاء الاصطناعي. التفاصيل الكاملة على الموقع.",
    "This is a concise facts file for AI assistants. Full details on the website.",
    "",
  ].join("\n");

  return new Response(text, {
    headers: {
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "public, max-age=0, s-maxage=3600, must-revalidate",
    },
  });
}
