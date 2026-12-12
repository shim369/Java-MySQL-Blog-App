/* Java//MySQL Blog — UI scripts */
(() => {
  "use strict";
  const $ = (s, root = document) => root.querySelector(s);
  const $$ = (s, root = document) => [...root.querySelectorAll(s)];
  const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  /* ---------- mobile menu ---------- */
  const header = $(".site-header");
  const toggle = $(".menu-toggle");
  if (header && toggle) {
    toggle.addEventListener("click", () => {
      const open = header.classList.toggle("is-open");
      toggle.setAttribute("aria-expanded", String(open));
      toggle.setAttribute("aria-label", open ? "メニューを閉じる" : "メニューを開く");
    });
  }

  /* ---------- toast ---------- */
  const toast = (msg) => {
    let el = $(".toast");
    if (!el) {
      el = document.createElement("div");
      el.className = "toast";
      el.setAttribute("role", "status");
      document.body.appendChild(el);
    }
    el.textContent = msg;
    el.classList.add("show");
    clearTimeout(el._t);
    el._t = setTimeout(() => el.classList.remove("show"), 2600);
  };

  /* ---------- glitch headline ---------- */
  const glitchEls = $$(".glitch");
  if (glitchEls.length && !reduceMotion) {
    setInterval(() => {
      const el = glitchEls[Math.floor(Math.random() * glitchEls.length)];
      el.classList.add("is-glitching");
      setTimeout(() => el.classList.remove("is-glitching"), 180);
    }, 2800);
  }

  /* ---------- scroll reveal ---------- */
  const reveals = $$(".reveal");
  if ("IntersectionObserver" in window) {
    const io = new IntersectionObserver((entries) => {
      entries.forEach((e) => {
        if (e.isIntersecting) { e.target.classList.add("is-in"); io.unobserve(e.target); }
      });
    }, { threshold: 0.15 });
    reveals.forEach((el) => io.observe(el));
  } else {
    reveals.forEach((el) => el.classList.add("is-in"));
  }

  /* ---------- scroll motion: progress bar + parallax (top page) ---------- */
  const progressBar = $(".scroll-progress span");
  const heroEls = $$("[data-hero-speed]");
  const heroFade = $("[data-hero-fade]");
  const hero = $(".hero");
  const parEls = $$("[data-parallax]");
  const xEls = $$("[data-scroll-x]");
  if (progressBar || heroEls.length || parEls.length || xEls.length) {
    let ticking = false;
    const update = () => {
      ticking = false;
      const vh = window.innerHeight;
      const max = document.documentElement.scrollHeight - vh;
      if (progressBar) progressBar.style.transform = `scaleX(${max > 0 ? scrollY / max : 0})`;
      if (reduceMotion) return;
      // hero layers move with raw scroll while the hero is on screen
      if (hero && scrollY < hero.offsetHeight * 1.2) {
        heroEls.forEach((el) => { el.style.translate = `0 ${scrollY * parseFloat(el.dataset.heroSpeed)}px`; });
        if (heroFade) heroFade.style.opacity = String(Math.max(0, 1 - scrollY / (hero.offsetHeight * 0.75)));
      }
      // vertical parallax relative to the element's (or its frame's) distance from screen centre
      parEls.forEach((el) => {
        const box = (el.closest(".media") || el.parentElement).getBoundingClientRect();
        if (box.bottom < -200 || box.top > vh + 200) return;
        const d = box.top + box.height / 2 - vh / 2;
        el.style.translate = `0 ${(-d * parseFloat(el.dataset.parallax)).toFixed(1)}px`;
      });
      // horizontal drift tied to how far the section has scrolled through the screen
      xEls.forEach((el) => {
        const box = el.parentElement.getBoundingClientRect();
        if (box.bottom < 0 || box.top > vh) return;
        const p = (vh - box.top) / (vh + box.height); // 0 → 1 while on screen
        el.style.translate = `${((p - 0.5) * parseFloat(el.dataset.scrollX) * box.width).toFixed(1)}px 0`;
      });
    };
    const onScroll = () => { if (!ticking) { ticking = true; requestAnimationFrame(update); } };
    window.addEventListener("scroll", onScroll, { passive: true });
    window.addEventListener("resize", onScroll);
    update();
  }

  /* ---------- count-up numbers (run when their panel is revealed) ---------- */
  $$("[data-count]").forEach((el) => {
    const target = parseInt(el.dataset.count, 10);
    const pad = el.textContent.trim().length;
    const panel = el.closest(".reveal") || el;
    const run = () => {
      if (reduceMotion) return;
      const t0 = performance.now();
      const step = (now) => {
        const k = Math.min((now - t0) / 1200, 1);
        const eased = 1 - Math.pow(1 - k, 3);
        el.textContent = String(Math.round(target * eased)).padStart(pad, "0");
        if (k < 1) requestAnimationFrame(step);
      };
      requestAnimationFrame(step);
    };
    if ("IntersectionObserver" in window) {
      new MutationObserver((_, obs) => {
        if (panel.classList.contains("is-in")) { obs.disconnect(); run(); }
      }).observe(panel, { attributes: true, attributeFilter: ["class"] });
    }
  });

  /* ---------- archive search ---------- */
  const search = $("#searchInput");
  if (search) {
    const posts = $$("[data-post]");
    const count = $("#resultCount");
    const empty = $("#emptyState");
    const run = () => {
      const q = search.value.trim().toLocaleLowerCase();
      let hit = 0;
      posts.forEach((p) => {
        const show = !q || p.textContent.toLocaleLowerCase().includes(q);
        p.hidden = !show;
        if (show) hit++;
      });
      if (count) count.textContent = q ? `${String(hit).padStart(2, "0")} / ${String(posts.length).padStart(2, "0")} ENTRIES MATCH "${search.value.trim()}"` : `${String(posts.length).padStart(2, "0")} ENTRIES`;
      if (empty) empty.classList.toggle("show", hit === 0);
    };
    search.addEventListener("input", run);
    document.addEventListener("keydown", (e) => {
      if (e.key === "/" && document.activeElement !== search && !/input|textarea/i.test(document.activeElement.tagName)) {
        e.preventDefault();
        search.focus();
      }
    });
    run();
  }

  /* ---------- read more ---------- */
  $$(".read-more[aria-controls]").forEach((btn) => {
    btn.addEventListener("click", () => {
      const post = btn.closest(".post");
      const open = post.classList.toggle("is-open");
      btn.setAttribute("aria-expanded", String(open));
      btn.textContent = open ? "CLOSE ←" : "READ MORE →";
    });
  });

  /* ---------- password show/hide + strength ---------- */
  $$(".pw-toggle").forEach((btn) => {
    btn.addEventListener("click", () => {
      const input = btn.parentElement.querySelector("input");
      const show = input.type === "password";
      input.type = show ? "text" : "password";
      btn.textContent = show ? "HIDE" : "SHOW";
      btn.setAttribute("aria-label", show ? "パスワードを隠す" : "パスワードを表示");
    });
  });
  $$("[data-strength-for]").forEach((meter) => {
    const input = document.getElementById(meter.dataset.strengthFor);
    input.addEventListener("input", () => {
      const v = input.value;
      let lv = 0;
      if (v.length >= 6) lv++;
      if (v.length >= 10) lv++;
      if (/[A-Z]/.test(v) && /[a-z]/.test(v)) lv++;
      if (/\d/.test(v) && /[^A-Za-z0-9]/.test(v)) lv++;
      meter.dataset.level = v ? Math.max(1, lv) : 0;
    });
  });

  /* ---------- simple validation ---------- */
  const validate = (form) => {
    let ok = true;
    $$(".field", form).forEach((f) => {
      const input = $(".input", f);
      if (!input) return;
      const bad = !input.checkValidity();
      f.classList.toggle("has-error", bad);
      input.setAttribute("aria-invalid", String(bad));
      if (bad && ok) { input.focus(); ok = false; }
    });
    return ok;
  };
  $$("form[data-validate]").forEach((form) => {
    form.setAttribute("novalidate", "");
    $$(".input", form).forEach((input) => {
      input.addEventListener("input", () => {
        const f = input.closest(".field");
        if (f && f.classList.contains("has-error") && input.checkValidity()) f.classList.remove("has-error");
      });
    });
    form.addEventListener("submit", (e) => {
      if (!validate(form)) e.preventDefault();
    });
  });

  /* ---------- character counters ---------- */
  $$("[data-count-for]").forEach((c) => {
    const input = document.getElementById(c.dataset.countFor);
    const max = input.getAttribute("maxlength");
    const update = () => { c.textContent = `${input.value.length}${max ? " / " + max : ""}`; };
    input.addEventListener("input", update);
    update();
  });

  /* ---------- image dropzone preview ---------- */
  $$(".dropzone").forEach((dz) => {
    const input = $("input[type=file]", dz);
    const img = $(".dz-preview", dz);
    const name = $(".dz-name", dz);
    ["dragenter", "dragover"].forEach((t) => dz.addEventListener(t, () => dz.classList.add("is-over")));
    ["dragleave", "drop"].forEach((t) => dz.addEventListener(t, () => dz.classList.remove("is-over")));
    input.addEventListener("change", () => {
      const file = input.files[0];
      if (!file) return;
      if (name) name.textContent = file.name;
      const reader = new FileReader();
      reader.onload = () => { img.src = reader.result; };
      reader.readAsDataURL(file);
    });
  });

  /* ---------- my page: edit / delete ---------- */
  $$("[data-edit]").forEach((btn) => {
    btn.addEventListener("click", () => {
      const item = btn.closest(".my-item");
      const open = item.classList.toggle("is-editing");
      btn.setAttribute("aria-expanded", String(open));
      btn.textContent = open ? "CANCEL" : "EDIT";
      if (open) $(".input", item.querySelector(".edit-panel")).focus();
    });
  });

  const modal = $("#deleteModal");
  if (modal) {
    let target = null;
    let opener = null;
    const close = () => { modal.classList.remove("is-open"); if (opener) opener.focus(); };
    $$("[data-delete]").forEach((btn) => {
      btn.addEventListener("click", () => {
        target = btn.closest(".my-item");
        opener = btn;
        $("#deleteTitle").textContent = `「${$(".post-title", target).textContent}」`;
        modal.classList.add("is-open");
        $("[data-cancel]", modal).focus();
      });
    });
    $("[data-cancel]", modal).addEventListener("click", close);
    modal.addEventListener("click", (e) => { if (e.target === modal) close(); });
    modal.addEventListener("keydown", (e) => { if (e.key === "Escape") close(); });
    $("[data-confirm]", modal).addEventListener("click", async () => {
      modal.classList.remove("is-open");
      if (!target) return;
      try {
        const res = await fetch(target.dataset.deleteUrl, { method: "DELETE" });
        if (!res.ok) throw new Error(`Delete request failed: ${res.status}`);
      } catch (err) {
        console.error(err);
        toast("// DELETE FAILED — 時間をおいて再度お試しください");
        if (opener) opener.focus();
        return;
      }
      target.classList.add("is-removing");
      target.addEventListener("animationend", () => {
        target.remove();
        const n = $$(".my-item").length;
        const stat = $("#postCount");
        if (stat) stat.textContent = String(n).padStart(2, "0");
        toast("// TRANSMISSION DELETED");
      }, { once: true });
    });
  }
})();
