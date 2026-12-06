
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Qelvora Shop</title>
<link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;500;700;800&display=swap" rel="stylesheet">
<style>
:root{--ink:#0f1b2d;--sun:#ffc400;--bg:#eef1f5;--line:#dde3ea;--ok:#12a150;--mut:#68758a}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font-family:Tajawal,Tahoma,Arial,sans-serif;line-height:1.6}
.wrap{max-width:480px;margin:auto;min-height:100vh;background:#fff}
header{background:var(--ink);color:#fff;padding:14px 16px;display:flex;align-items:center;gap:12px;position:sticky;top:0;z-index:5}
header b{font-size:20px;font-weight:800;letter-spacing:.3px}
header b span{color:var(--sun)}
#back{display:none;background:none;border:0;color:#fff;font-size:26px;line-height:1;padding:0;cursor:pointer}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:12px;padding:14px}
.card{border:1px solid var(--line);border-radius:12px;overflow:hidden;cursor:pointer;background:#fff}
.card img{width:100%;aspect-ratio:1;object-fit:cover;display:block}
.card .i{padding:8px 10px 12px}
.card h3{font-size:14px;margin:0 0 6px;font-weight:700}
.price{font-weight:800;font-size:17px}
.old{color:var(--mut);text-decoration:line-through;font-size:13px;margin-inline-start:6px;font-weight:400}
.tag{background:var(--ok);color:#fff;border-radius:20px;padding:1px 9px;font-size:13px;font-weight:700}
#product{display:none}
#product .hero{width:100%;display:block}
.pad{padding:0 16px 24px}
h1{font-size:21px;margin:14px 0 4px;font-weight:800}
.desc{color:var(--mut);margin:0 0 6px;font-size:15px}
h2{font-size:17px;margin:20px 0 8px}
.offer{display:flex;align-items:center;gap:10px;border:2px solid var(--line);border-radius:12px;padding:12px;margin-bottom:10px;cursor:pointer}
.offer:has(input:checked){border-color:var(--ink);background:#fffbe8}
.offer input{accent-color:var(--ink);width:20px;height:20px}
.offer .tag{margin-inline-start:auto}
label.f{display:block;font-weight:700;margin:14px 0 4px}
input[type=text],input[type=tel],select{width:100%;padding:13px;border:1px solid #c5cdd8;border-radius:10px;font:inherit;font-size:16px;background:#fff;color:var(--ink)}
input:focus,select:focus,button:focus-visible{outline:3px solid var(--sun);outline-offset:1px}
.sum{background:var(--bg);border-radius:12px;padding:12px 14px;margin-top:18px;font-size:15px}
.sum div{display:flex;justify-content:space-between;padding:2px 0}
.sum .t{font-weight:800;font-size:18px;border-top:1px dashed #b9c2cf;margin-top:6px;padding-top:8px}
.buy{width:100%;margin-top:16px;padding:15px;border:0;border-radius:12px;background:var(--sun);color:var(--ink);font:inherit;font-size:18px;font-weight:800;cursor:pointer}
.buy:disabled{opacity:.6}
.err{color:#c62828;font-weight:700;text-align:center;min-height:24px;margin:8px 0 0}
.fb{display:none;flex-direction:column;gap:8px;margin-top:8px}
.fb a{display:block;text-align:center;padding:13px;border-radius:12px;background:var(--ink);color:#fff;text-decoration:none;font-weight:700}
.fb a.wa{background:#1fa855}
.check.bad{background:#c62828}
.check.wait{background:var(--sun);color:var(--ink)}
#modal{display:none;position:fixed;inset:0;background:rgba(15,27,45,.7);align-items:center;justify-content:center;padding:20px;z-index:20}
#modal.on{display:flex}
.box{background:#fff;border-radius:16px;max-width:380px;width:100%;padding:24px;text-align:center;animation:pop .25s ease-out}
@keyframes pop{from{transform:scale(.92);opacity:0}to{transform:none;opacity:1}}
.check{width:64px;height:64px;border-radius:50%;background:var(--ok);color:#fff;font-size:36px;line-height:64px;margin:0 auto 10px}
.box h2{margin:0 0 6px}
.box p{margin:4px 0;color:var(--mut)}
.box .sum{text-align:right;margin:14px 0}
@media (prefers-reduced-motion:reduce){.box{animation:none}}
</style>
</head>
<body>
<div class="wrap">
  <header>
    <button id="back" aria-label="رجوع">&rarr;</button>
    <b>Qelvora <span>Shop</span></b>
  </header>

  <main id="home"><div class="grid" id="grid"></div></main>

  <main id="product">
    <img class="hero" id="pImg" alt="">
    <div class="pad">
      <h1 id="pName"></h1>
      <p class="desc" id="pDesc"></p>

      <h2>عروضنا اليوم</h2>
      <div id="offers"></div>

      <form id="f" novalidate>
        <label class="f" for="name">الاسم</label>
        <input type="text" id="name" autocomplete="name" placeholder="أدخل اسمك">

        <label class="f" for="phone">الهاتف *</label>
        <input type="tel" id="phone" inputmode="numeric" maxlength="8" autocomplete="tel" placeholder="8 أرقام، مثال: 20123456">

        <label class="f" for="gov">الولاية *</label>
        <select id="gov"><option value="">اختر ولايتك</option></select>

        <label class="f" for="addr">العنوان</label>
        <input type="text" id="addr" autocomplete="street-address" placeholder="المدينة، الشارع، رقم المنزل">

        <div class="sum">
          <div><span>سعر المنتج</span><span id="sPrice"></span></div>
          <div><span>التوصيل</span><span id="sShip"></span></div>
          <div class="t"><span>المجموع</span><span id="sTotal"></span></div>
        </div>

        <p class="err" id="err" role="alert"></p>
        <button class="buy" type="submit" id="buy">اطلب الآن، الدفع عند الاستلام</button>
      </form>
    </div>
  </main>
  <p style="text-align:center;color:#9aa5b5;font-size:12px;margin:0;padding:14px">v5</p>
</div>

<div id="modal" role="dialog" aria-modal="true" aria-labelledby="mTitle">
  <div class="box">
    <div class="check wait" id="mIcon">&hellip;</div>
    <h2 id="mTitle">جارٍ إرسال طلبك</h2>
    <p id="mText"></p>
    <p id="mWhy" style="font-size:12px"></p>
    <div class="sum" id="mSum"></div>
    <div class="fb" id="fb"></div>
    <a id="mWa" class="buy" target="_blank" rel="noopener" style="display:none;text-align:center;text-decoration:none;background:#1fa855;color:#fff;margin:0 0 8px">تأكيد الطلب عبر واتساب</a>
    <p id="mRoute" style="font-size:11px;color:#9aa5b5;margin:6px 0 0"></p>
    <button class="buy" id="mClose" type="button">حسنًا</button>
  </div>
</div>

<script>
/* ====== الإعدادات: غيّر هنا فقط ====== */
const ORDER_EMAIL = "shopqelvora@gmail.com";
const WHATSAPP = "";
const APPS_SCRIPT = "https://script.google.com/macros/s/AKfycbw7kz7dQsJsKD-tA4qM3As1j5gMRpreChbR4JvDLCmj5RcBi0P-kpXX-QWkFSW7G5FT/exec";
const WEB3KEY = "05239c8e-b4d3-4527-9787-c8191f511a7d";
const SHIPPING = 7;

// لإضافة منتج جديد: انسخ كتلة {...} كاملة وغيّر بياناتها
const PRODUCTS = [
  {
    id: "bands",
    name: "طقم أحبال المقاومة للتمارين الرياضية",
    desc: "أحبال مطاطية بألوان ومستويات مقاومة مختلفة مع مقابض وأحزمة، لتمارين الصدر والذراعين والظهر والساقين في المنزل.",
    image: "product1.jpg",
    offers: [
      { label: "العرض الأول", price: 60, old: 76 }
    ]
  }
];

const GOVS = ["تونس","أريانة","بن عروس","منوبة","نابل","زغوان","بنزرت","باجة","جندوبة","الكاف","سليانة","سوسة","المنستير","المهدية","صفاقس","القيروان","القصرين","سيدي بوزيد","قابس","مدنين","تطاوين","قفصة","توزر","قبلي"];
/* ===================================== */

const $ = s => document.querySelector(s);
const dt = n => n + " د.ت";
const pct = o => Math.round((1 - o.price / o.old) * 100);
let cur = null;
const NOIMG = "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='400' height='400'><rect width='100%25' height='100%25' fill='%23dde3ea'/></svg>";
const safeImg = (img, src) => { img.onerror = () => { img.onerror = null; img.src = NOIMG; }; img.src = src; };

$("#grid").append(...PRODUCTS.map(p => {
  const o = p.offers[0], c = document.createElement("div");
  c.className = "card";
  c.innerHTML = '<img alt=""><div class="i"><h3></h3><div class="price"></div></div>';
  safeImg(c.querySelector("img"), p.image);
  c.querySelector("h3").textContent = p.name;
  c.querySelector(".price").innerHTML = dt(o.price) + '<span class="old">' + dt(o.old) + "</span>";
  c.onclick = () => { location.hash = p.id; };
  return c;
}));

GOVS.forEach(g => $("#gov").add(new Option(g, g)));

function selOffer() { return cur.offers[+document.querySelector('input[name=offer]:checked').value]; }

function sums() {
  const o = selOffer();
  $("#sPrice").textContent = dt(o.price);
  $("#sShip").textContent = dt(SHIPPING);
  $("#sTotal").textContent = dt(o.price + SHIPPING);
}

function route() {
  const p = PRODUCTS.find(x => x.id === location.hash.slice(1));
  cur = p || null;
  $("#home").style.display = p ? "none" : "block";
  $("#product").style.display = p ? "block" : "none";
  $("#back").style.display = p ? "block" : "none";
  window.scrollTo(0, 0);
  if (!p) return;
  safeImg($("#pImg"), p.image);
  $("#pName").textContent = p.name;
  $("#pDesc").textContent = p.desc;
  $("#offers").innerHTML = "";
  p.offers.forEach((o, i) => {
    const l = document.createElement("label");
    l.className = "offer";
    l.innerHTML = '<input type="radio" name="offer" value="' + i + '"' + (i === 0 ? " checked" : "") +
      '><div><b></b><br><span class="price"></span></div><span class="tag"></span>';
    l.querySelector("b").textContent = o.label;
    l.querySelector(".price").innerHTML = dt(o.price) + '<span class="old">' + dt(o.old) + "</span>";
    l.querySelector(".tag").textContent = "-" + pct(o) + "%";
    l.querySelector("input").onchange = sums;
    $("#offers").append(l);
  });
  sums();
  $("#err").textContent = "";
}
window.addEventListener("hashchange", route);
$("#back").onclick = () => { location.hash = ""; };
route();

function modal(state, order, total, why, route) {
  const done = state === "ok", bad = state === "fail";
  $("#mIcon").className = "check" + (bad ? " bad" : done ? "" : " wait");
  $("#mIcon").textContent = done ? "\u2713" : bad ? "!" : "\u2026";
  $("#mTitle").textContent = done ? "تم استلام طلبك" : bad ? "تعذر الإرسال تلقائيًا" : "جارٍ إرسال طلبك";
  $("#mText").textContent = done ? "سنتصل بك قريبًا لتأكيد الطلب." : bad ? "أرسل طلبك الآن بإحدى الطريقتين التاليتين:" : "يرجى الانتظار لحظات...";
  $("#mWhy").textContent = why ? (bad ? "السبب: " : "التفاصيل: ") + why : "";
  $("#mRoute").textContent = "";
  const sum = $("#mSum"), fb = $("#fb"), wa = $("#mWa");
  sum.innerHTML = ""; fb.innerHTML = "";
  sum.style.display = done ? "block" : "none";
  fb.style.display = bad ? "flex" : "none";
  wa.style.display = "none";
  $("#mClose").style.display = state === "wait" ? "none" : "block";
  if (done) {
    [["المنتج", cur.name], ["الولاية", $("#gov").value], ["المجموع", dt(total)]].forEach(r => {
      const d = document.createElement("div");
      d.innerHTML = "<span></span><b></b>";
      d.children[0].textContent = r[0]; d.children[1].textContent = r[1];
      sum.append(d);
    });
    if (WHATSAPP) { wa.href = "https://wa.me/" + WHATSAPP + "?text=" + encodeURIComponent("طلب جديد\n" + order); wa.style.display = "block"; }
  }
  if (bad) {
    const mail = document.createElement("a");
    mail.href = "mailto:" + ORDER_EMAIL + "?subject=" + encodeURIComponent("طلب جديد: " + cur.name) + "&body=" + encodeURIComponent(order);
    mail.textContent = "إرسال الطلب بالبريد الإلكتروني";
    fb.append(mail);
    if (WHATSAPP) {
      const w = document.createElement("a");
      w.className = "wa"; w.target = "_blank"; w.rel = "noopener";
      w.href = "https://wa.me/" + WHATSAPP + "?text=" + encodeURIComponent("طلب جديد\n" + order);
      w.textContent = "إرسال الطلب عبر واتساب";
      fb.append(w);
    }
  }
  $("#modal").classList.add("on");
}

$("#f").addEventListener("submit", async e => {
  e.preventDefault();
  const phone = $("#phone").value.trim(), err = $("#err");
  const show = m => { err.textContent = m; err.scrollIntoView({ block: "center", behavior: "smooth" }); };
  if (!/^[0-9]{8}$/.test(phone)) { show("أدخل رقم هاتف صحيح من 8 أرقام"); return; }
  if (!$("#gov").value) { show("اختر ولايتك"); return; }
  err.textContent = "";
  const o = selOffer(), total = o.price + SHIPPING;
  const order = {
    "المنتج": cur.name, "العرض": o.label, "سعر المنتج": dt(o.price), "التوصيل": dt(SHIPPING), "المجموع": dt(total),
    "الاسم": $("#name").value.trim() || "غير مذكور", "الهاتف": phone, "الولاية": $("#gov").value,
    "العنوان": $("#addr").value.trim() || "غير مذكور"
  };
  const text = Object.entries(order).map(kv => kv[0] + ": " + kv[1]).join("\n");
  const btn = $("#buy"); btn.disabled = true;
  modal("wait");
  const wait = (p, ms) => Promise.race([p, new Promise((_, rej) => setTimeout(() => rej(new Error("انتهت المهلة")), ms))]);
  const scriptData = () => new URLSearchParams({ product: cur.name, offer: o.label, price: o.price, shipping: SHIPPING, total: total,
    name: $("#name").value.trim(), phone: phone, governorate: $("#gov").value, address: $("#addr").value.trim() });
  const fsData = () => Object.assign({ _subject: "طلب جديد: " + cur.name, _template: "table", _captcha: "false" }, order);
  let route = "", why = "";
  const bad = (k, x) => { why += (why ? " | " : "") + k + ": " + x.message; };

  // 0) Web3Forms
  if (WEB3KEY) {
    try {
      const r = await wait(fetch("https://api.web3forms.com/submit", {
        method: "POST",
        headers: { "Content-Type": "application/json", "Accept": "application/json" },
        body: JSON.stringify(Object.assign({ access_key: WEB3KEY, subject: "طلب جديد: " + cur.name, from_name: "Qelvora Shop" }, order))
      }), 15000);
      const j = await r.json();
      if (!j.success) throw new Error(j.message || "رفض");
      route = "W (Web3Forms مؤكد)";
    } catch (x) { bad("W", x); }
  }

  // 1) Google Apps Script
  if (!route && APPS_SCRIPT) {
    try {
      const r = await wait(fetch(APPS_SCRIPT, { method: "POST", body: scriptData() }), 15000);
      const t = (await r.text()).trim();
      if (t === "ok") route = "A (Google مؤكد)";
      else throw new Error("رد غير متوقع");
    } catch (x) { bad("A", x); }
  }

  // 2) FormSubmit
  if (!route) {
    try {
      const r = await wait(fetch("https://formsubmit.co/ajax/" + ORDER_EMAIL, {
        method: "POST",
        headers: { "Content-Type": "application/json", "Accept": "application/json" },
        body: JSON.stringify(fsData())
      }), 12000);
      let j = {};
      try { j = await r.json(); } catch (_) {}
      if (!r.ok || j.success === "false" || j.success === false) throw new Error(j.message || ("HTTP " + r.status));
      route = "B (FormSubmit)";
    } catch (x) { bad("B", x); }
  }

  // 3) إرسال غير مؤكد (آخر حل)
  if (!route) {
    const blind = [];
    if (APPS_SCRIPT) blind.push(fetch(APPS_SCRIPT, { method: "POST", mode: "no-cors", body: scriptData() }));
    blind.push(fetch("https://formsubmit.co/" + ORDER_EMAIL, { method: "POST", mode: "no-cors", body: new URLSearchParams(fsData()) }));
    const res = await Promise.allSettled(blind.map(p => wait(p, 12000)));
    if (res.some(x => x.status === "fulfilled")) route = "C (غير مؤكد)";
    else bad("C", new Error(res.map(x => x.reason && x.reason.message).join(",")));
  }

  if (route) {
    modal("ok", text, total, route.startsWith("C") || route.startsWith("B") ? why : "", route);
    e.target.reset();
  } else {
    modal("fail", text, total, why);
  }
  btn.disabled = false;
});

$("#mClose").onclick = () => {
  $("#modal").classList.remove("on");
  location.hash = "";
};
</script>
</body>
</html>
