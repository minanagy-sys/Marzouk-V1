"use client";

import Link from "next/link";
import { useEffect } from "react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import WhatsappFloat from "@/components/WhatsappFloat";
import HoverBox from "@/components/HoverBox";
import ImageSlot from "@/components/ImageSlot";
import { useLang } from "@/lib/lang";
import { usePageText } from "@/lib/settings";
import { blogsUi } from "@/lib/content/blogs";
import { common } from "@/lib/content/common";
import { slugFor, pick, pickStrict, type BlogPostBi } from "@/lib/data/types";
import { SERIF, SANS } from "@/lib/theme";

export default function BlogPostView({ post, related }: { post: BlogPostBi; related: BlogPostBi[] }) {
  const { lang, dir, lp, setAltUrl } = useLang();
  // Point the language toggle at this record's slug in the other language.
  useEffect(() => {
    const other = lang === "ar" ? "en" : "ar";
    setAltUrl(`/${other}/blogs/${slugFor(post, other)}`);
  }, [lang, post, setAltUrl]);
  const ui = usePageText("blogs", lang, blogsUi(lang));
  const tc = common(lang);
  const bodyHtml = lang === "ar" ? post.body.ar : post.body.en;
  // Direct-answer block (GEO): a short, plain-language answer at the top of the
  // page — the format AI assistants most often cite.
  const directAnswer = (post.metaDesc && pick(post.metaDesc, lang)) || pick(post.excerpt, lang);

  return (
    <div style={{ fontFamily: SANS, direction: dir, color: "#0C3446", background: "#ffffff", minHeight: "100vh" }}>
      <Navbar active="blogs" cta="book" />

      <section style={{ position: "relative", overflow: "hidden", background: "linear-gradient(140deg, #04202E 0%, #0A3950 55%, #0E5372 100%)", padding: "80px 24px" }}>
        <div style={{ position: "absolute", top: -160, insetInlineEnd: -100, width: 480, height: 480, borderRadius: "50%", background: "radial-gradient(circle, rgba(48,182,222,0.3), transparent 65%)" }} />
        <div style={{ maxWidth: 860, margin: "0 auto", position: "relative", animation: "damFadeUp 0.8s ease-out both" }}>
          <div style={{ fontSize: 14, color: "rgba(255,255,255,0.55)", fontWeight: 500 }}>
            <Link href={lp("/")} style={{ color: "#8FE0F7" }}>{tc.navHome}</Link> · <Link href={lp("/blogs")} style={{ color: "#8FE0F7" }}>{tc.navBlogs}</Link>
          </div>
          {(pickStrict(post.tag, lang) || post.date) && (
            <div style={{ display: "flex", alignItems: "center", gap: 12, marginTop: 22 }}>
              {pickStrict(post.tag, lang) && (
                <span style={{ background: "rgba(48,182,222,0.18)", border: "1px solid rgba(48,182,222,0.4)", color: "#8FE0F7", borderRadius: 999, padding: "5px 15px", fontSize: 12.5, fontWeight: 800 }}>{pickStrict(post.tag, lang)}</span>
              )}
              {post.date && (
                <span style={{ fontSize: 13, color: "rgba(255,255,255,0.6)", fontWeight: 700 }}>{post.date}</span>
              )}
            </div>
          )}
          <h1 style={{ fontFamily: SERIF, fontWeight: 700, fontSize: "clamp(30px, 4vw, 48px)", color: "#ffffff", margin: "16px 0 0", lineHeight: 1.35 }}>{pick(post.title, lang)}</h1>
          <p style={{ fontSize: 17, lineHeight: 1.9, color: "rgba(255,255,255,0.72)", margin: "16px 0 0", textWrap: "pretty" }}>{pick(post.excerpt, lang)}</p>
        </div>
      </section>

      <article style={{ maxWidth: 860, margin: "0 auto", padding: "60px 24px 40px" }}>
        {directAnswer && (
          <div style={{ background: "#EAF7FB", border: "1px solid rgba(48,182,222,0.25)", borderInlineStart: "4px solid #30B6DE", borderRadius: 16, padding: "18px 22px", marginBottom: 36 }}>
            <div style={{ fontSize: 12.5, fontWeight: 800, color: "#1E92B8", letterSpacing: ".3px", marginBottom: 6 }}>{lang === "ar" ? "الإجابة المختصرة" : "Quick answer"}</div>
            <p style={{ margin: 0, fontSize: 16.5, lineHeight: 1.9, color: "#0C3446" }}>{directAnswer}</p>
          </div>
        )}
        <div style={{ borderRadius: 24, overflow: "hidden", border: "1px solid rgba(12,52,70,0.08)", boxShadow: "0 14px 40px rgba(12,52,70,0.08)", height: 360, marginBottom: 40 }}>
          <ImageSlot src={post.imageUrl} alt={(post.imageAlt && pick(post.imageAlt, lang)) || pick(post.title, lang)} placeholder={ui.photoPh} style={{ width: "100%", height: "100%" }} />
        </div>
        <div className="article-body" style={{ fontSize: 17, lineHeight: 2.1, color: "#46687A" }} dangerouslySetInnerHTML={{ __html: bodyHtml }} />

        {post.faq && post.faq.length > 0 && (
          <section style={{ marginTop: 44 }}>
            <h2 style={{ fontFamily: SERIF, fontSize: "clamp(24px, 3vw, 32px)", fontWeight: 700, color: "#0C3446", margin: "0 0 20px" }}>
              {lang === "ar" ? "الأسئلة الشائعة" : "Frequently Asked Questions"}
            </h2>
            <div style={{ display: "flex", flexDirection: "column", gap: 14 }}>
              {post.faq.map((f, i) => (
                <details key={i} style={{ border: "1px solid rgba(12,52,70,0.1)", borderRadius: 14, padding: "16px 20px", background: "#F8FCFE" }}>
                  <summary style={{ cursor: "pointer", fontWeight: 800, fontSize: 16, color: "#0C3446" }}>{pick(f.q, lang)}</summary>
                  <p style={{ margin: "12px 0 0", fontSize: 15.5, lineHeight: 1.95, color: "#46687A" }}>{pick(f.a, lang)}</p>
                </details>
              ))}
            </div>
          </section>
        )}

        <div style={{ marginTop: 30, paddingTop: 26, borderTop: "1px solid rgba(12,52,70,0.08)", display: "flex", alignItems: "center", justifyContent: "space-between", gap: 16, flexWrap: "wrap" }}>
          <HoverBox as={Link} href={lp("/blogs")} style={{ color: "#30B6DE", fontWeight: 800, fontSize: 15 }} hoverStyle={{ color: "#1E92B8" }}>
            {dir === "rtl" ? "→" : "←"} {ui.backToBlog}
          </HoverBox>
          <HoverBox as={Link} href={lp("/contact")} style={{ background: "linear-gradient(135deg, #30B6DE, #1E92B8)", color: "#ffffff", borderRadius: 999, padding: "12px 28px", fontWeight: 800, fontSize: 15, boxShadow: "0 8px 20px rgba(48,182,222,0.4)" }} hoverStyle={{ boxShadow: "0 12px 28px rgba(48,182,222,0.55)", color: "#ffffff" }}>
            {tc.book}
          </HoverBox>
        </div>
      </article>

      {related.length > 0 && (
        <section style={{ padding: "40px 24px 100px" }}>
          <div style={{ maxWidth: 1240, margin: "0 auto" }}>
            <h2 style={{ fontFamily: SERIF, fontSize: "clamp(24px, 3vw, 34px)", fontWeight: 700, color: "#0C3446", marginBottom: 30 }}>{ui.related}</h2>
            <div className="dam-3col" style={{ display: "grid", gridTemplateColumns: "repeat(3, 1fr)", gap: 26 }}>
              {related.map((p) => (
                <HoverBox key={p.slug} as={Link} href={lp(`/blogs/${slugFor(p, lang)}`)} style={{ background: "#ffffff", border: "1px solid rgba(12,52,70,0.08)", borderRadius: 24, overflow: "hidden", boxShadow: "0 4px 14px rgba(12,52,70,0.04)", display: "flex", flexDirection: "column", color: "#0C3446" }} hoverStyle={{ transform: "translateY(-8px)", boxShadow: "0 24px 50px rgba(48,182,222,0.18)", borderColor: "rgba(48,182,222,0.5)", color: "#0C3446" }}>
                  <div style={{ height: 170 }}>
                    <ImageSlot src={p.imageUrl} alt={pick(p.title, lang)} placeholder={ui.photoPh} style={{ width: "100%", height: 170 }} />
                  </div>
                  <div style={{ padding: 22, display: "flex", flexDirection: "column", gap: 10 }}>
                    <span style={{ fontSize: 12, color: "#8AA5B1", fontWeight: 700 }}>{p.date}</span>
                    <span style={{ fontFamily: SERIF, fontWeight: 700, fontSize: 17.5, lineHeight: 1.5 }}>{pick(p.title, lang)}</span>
                  </div>
                </HoverBox>
              ))}
            </div>
          </div>
        </section>
      )}

      <Footer variant="simple" />
      <WhatsappFloat />
    </div>
  );
}
