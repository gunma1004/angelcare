(() => {
  const SITE = {
    brand: "천사케어",
    titleSuffix: "느린 자리 ⬨ 방문 연결 ⬨◬ 천사케어",
    homeTitle: "서울·경기·인천 전지역 아로마 테라피 느린 자리 ⬨ 방문 연결 ⬨◬ 천사케어",
    baseDesc: "서울·경기·인천 누구나 출장 마사지·홈타이 안내. 통증 없이 주변부터 문지릅니다. 야간도 동일금액입니다.",
    origin: "https://angelcare.pages.dev",
    ogImage: "https://angelcare.pages.dev/img/og.png",
    priceRange: "120000-200000"
  };

  // 안내 업체 목록 (6곳)
  const PARTNERS = [
    { name: "퀸즈홈테라피", tel: "0507-1280-3296", focus: "서울·경기·인천 아로마 테라피 및 방문 연결" },
    { name: "한국미인테라피", tel: "0507-1280-3140", focus: "주변부터 부드럽게 푸는 관리 안내" },
    { name: "오늘밤테라피", tel: "0507-1280-3199", focus: "야간도 동일금액 출장 마사지·홈타이 연결" },
    { name: "주주테라피", tel: "0507-1280-3197", focus: "느린 자리 중심 전신·하체 케어 안내" },
    { name: "기쁨테라피", tel: "0507-1280-3183", focus: "남녀 누구나 이용 가능한 코스 안내" },
    { name: "미인클럽테라피", tel: "0507-1280-3180", focus: "통증 없이 주변부터 문지르는 관리 연결" }
  ];

  const REGIONS = {
    "서울": ["강남구", "서초구", "송파구", "강동구", "영등포구", "마포구", "용산구", "종로구", "중구", "광진구", "성동구", "동작구", "관악구", "강서구", "양천구", "구로구", "금천구", "은평구", "서대문구", "노원구", "도봉구", "강북구", "성북구", "동대문구", "중랑구"],
    "경기": ["수원시", "성남시", "고양시", "용인시", "부천시", "안산시", "안양시", "남양주시", "화성시", "평택시", "의정부시", "시흥시", "파주시", "김포시", "광명시", "하남시", "군포시", "오산시", "이천시", "안성시", "의왕시", "양평군", "과천시"],
    "인천": ["연수구", "남동구", "서구", "부평구", "미추홀구", "중구", "동구", "계양구"]
  };

  const LOCAL_NOTES = {
    "강남구": {
      feature: "업무 빌딩과 주거 단지가 밀집해 퇴근 후 어깨·목 주변 긴장과 다리 피로 문의가 많으며, 통증 없이 주변부터 문지르는 느린 자리로 안내합니다.",
      reviews: [
        { author: "역삼동 이용자 K님", course: "아로마 90분", text: "강하게 누르기보다 통증 없이 주변부터 천천히 풀어 주어 부담이 적었고, 야간에도 동일금액으로 안내받아 편했습니다." },
        { author: "논현동 이용자 L님", course: "타이 60분", text: "늦은 시간 방문 안내를 받았는데 금액 변동 없이 동일하게 진행되었고 느린 템포로 마무리되어 개운했습니다." }
      ]
    },
    "성남시": {
      feature: "분당·판교 생활권과 원도심 주거지가 함께 있어 퇴근 후 홈타이·출장 아로마 수요가 꾸준하며 야간도 동일금액으로 안내합니다.",
      reviews: [
        { author: "분당구 이용자 J님", course: "아로마 90분", text: "판교·분당 일대 이동 안내가 수월했고, 뭉친 부위 주변부터 부드럽게 문질러 주어 긴장이 잘 풀렸습니다." }
      ]
    },
    "연수구": {
      feature: "송도·연수 주거 단지가 넓어 정시 방문 안내와 차분한 분위기가 중요하며, 서울·경기·인천 동일 기준으로 야간도 같은 금액을 적용합니다.",
      reviews: [
        { author: "송도동 이용자 H님", course: "스웨디시 90분", text: "인천 연수구 지역도 번거로움 없이 안내받았고, 통증 없이 주변부터 이어지는 관리가 만족스러웠습니다." }
      ]
    }
  };

  function getLocalInfo(sido, sigungu) {
    const key = sigungu || sido || "서울·경기·인천";
    if (LOCAL_NOTES[key]) return LOCAL_NOTES[key];
    return {
      feature: `${key} 전지역 주거지 및 역세권 주변으로 출장 마사지·홈타이 안내가 가능하며, 통증 없이 주변부터 문지르는 느린 자리로 야간도 동일금액으로 안내합니다.`,
      reviews: [
        {
          author: `${key} 이용자님`,
          course: "아로마 테라피 90분",
          text: `${key} 기준으로 안내를 받았고, 통증 없이 주변부터 차근차근 풀어 주며 야간에도 동일금액이라 안심하고 이용했습니다.`
        }
      ]
    };
  }

  function decodeSegments() {
    return window.location.pathname
      .split("/")
      .filter(Boolean)
      .map((s) => decodeURIComponent(s));
  }

  function buildContext() {
    const segs = decodeSegments();
    const rawPath = window.location.pathname.endsWith("/")
      ? window.location.pathname
      : `${window.location.pathname}/`;
    const url = rawPath === "//" ? `${SITE.origin}/` : `${SITE.origin}${rawPath}`;

    if (REGIONS[segs[0]]) {
      const sido = segs[0];
      const sigungu = segs[1] || "";
      const dong = segs[2] || "";
      const areaLabel = dong ? `${sido} ${sigungu} ${dong}` : sigungu ? `${sido} ${sigungu}` : `${sido} 전지역`;
      const info = getLocalInfo(sido, sigungu || sido);

      return {
        mode: "region",
        sido,
        sigungu,
        dong,
        areaLabel,
        info,
        title: `${areaLabel} 아로마 테라피 ${SITE.titleSuffix}`,
        desc: `${areaLabel} 누구나 출장 마사지·홈타이 안내. 통증 없이 주변부터 문지릅니다. 야간도 동일금액입니다.`,
        h1: `${areaLabel} 통증 없이 주변부터 문지르는 느린 자리 <em>남녀 누구나</em><br>아로마 테라피 · 출장 마사지·홈타이`,
        url
      };
    }

    if (segs[0] === "지하철" && segs[1]) {
      const label = segs[2] ? `${segs[1]} ${segs[2]}` : segs[1];
      const info = getLocalInfo("서울", label);
      return {
        mode: "subway",
        sido: "서울",
        sigungu: label,
        dong: "",
        areaLabel: label,
        info,
        title: `${label} 아로마 테라피 ${SITE.titleSuffix}`,
        desc: `${label} 주변 누구나 출장 마사지·홈타이 안내. 통증 없이 주변부터 문지릅니다. 야간도 동일금액입니다.`,
        h1: `${label} 주변 통증 없이 주변부터 문지르는 느린 자리 <em>남녀 누구나</em><br>아로마 테라피 · 출장 마사지·홈타이`,
        url
      };
    }

    if (segs[0] === "메뉴" && segs[1]) {
      const course = segs[1];
      const info = getLocalInfo("서울·경기·인천", course);
      return {
        mode: "course",
        sido: "서울·경기·인천",
        sigungu: course,
        dong: "",
        areaLabel: `서울·경기·인천 ${course}`,
        info,
        title: `서울·경기·인천 ${course} 테라피 ${SITE.titleSuffix}`,
        desc: `서울·경기·인천 누구나 ${course} 출장 마사지·홈타이 안내. 통증 없이 주변부터 문지릅니다. 야간도 동일금액입니다.`,
        h1: `서울·경기·인천 ${course} · 통증 없이 주변부터 문지르는 느린 자리 <em>남녀 누구나</em>`,
        url
      };
    }

    return {
      mode: "home",
      sido: "서울·경기·인천",
      sigungu: "",
      dong: "",
      areaLabel: "서울·경기·인천 전지역",
      info: getLocalInfo("서울·경기·인천", ""),
      title: SITE.homeTitle,
      desc: SITE.baseDesc,
      h1: `통증 없이 주변부터 문지르는 느린 자리 <em>남녀 누구나</em><br>아로마 테라피 · 출장 마사지·홈타이`,
      url: `${SITE.origin}/`
    };
  }

  function setAttr(selector, attr, val) {
    const el = document.querySelector(selector);
    if (el) el.setAttribute(attr, val);
  }

  function updateSeoAndJsonLd(ctx) {
    document.title = ctx.title;
    setAttr('meta[name="description"]', "content", ctx.desc);
    setAttr('link[rel="canonical"]', "href", ctx.url);
    setAttr('meta[property="og:title"]', "content", ctx.title);
    setAttr('meta[property="og:description"]', "content", ctx.desc);
    setAttr('meta[property="og:url"]', "content", ctx.url);
    setAttr('meta[name="twitter:title"]', "content", ctx.title);
    setAttr('meta[name="twitter:description"]', "content", ctx.desc);

    const primaryTel = PARTNERS[0].tel;

    const webpageLd = {
      "@context": "https://schema.org",
      "@type": "WebPage",
      "name": `${SITE.brand} - ${ctx.areaLabel}`,
      "description": ctx.desc,
      "url": ctx.url,
      "inLanguage": "ko",
      "speakable": {
        "@type": "SpeakableSpecification",
        "cssSelector": ["#page-h1", "#page-lead", ".region-reviews"]
      },
      "isPartOf": {
        "@type": "WebSite",
        "name": SITE.brand,
        "url": SITE.origin
      }
    };

    const orgLd = {
      "@context": "https://schema.org",
      "@graph": [
        {
          "@type": "WebSite",
          "name": SITE.brand,
          "url": SITE.origin,
          "inLanguage": "ko",
          "description": ctx.desc,
          "publisher": {
            "@type": "Organization",
            "name": SITE.brand,
            "url": SITE.origin
          }
        },
        {
          "@type": "Organization",
          "name": SITE.brand,
          "url": SITE.origin,
          "logo": SITE.ogImage,
          "telephone": primaryTel,
          "areaServed": ["서울", "경기", "인천"],
          "contactPoint": {
            "@type": "ContactPoint",
            "telephone": primaryTel,
            "contactType": "customer service",
            "areaServed": "KR",
            "availableLanguage": "Korean"
          }
        }
      ]
    };

    const businessLd = {
      "@context": "https://schema.org",
      "@type": "HealthAndBeautyBusiness",
      "name": `${SITE.brand} (${ctx.areaLabel})`,
      "url": ctx.url,
      "telephone": primaryTel,
      "priceRange": SITE.priceRange,
      "image": SITE.ogImage,
      "address": {
        "@type": "PostalAddress",
        "addressCountry": "KR",
        "addressRegion": ctx.sido,
        "addressLocality": ctx.sigungu || ctx.areaLabel
      },
      "areaServed": ctx.areaLabel,
      "openingHours": "Mo-Su 00:00-24:00",
      "department": PARTNERS.map((p) => ({
        "@type": "HealthAndBeautyBusiness",
        "name": p.name,
        "telephone": p.tel,
        "areaServed": ctx.areaLabel
      }))
    };

    const serviceLd = {
      "@context": "https://schema.org",
      "@type": "Service",
      "serviceType": `${ctx.areaLabel} 누구나 출장 마사지·홈타이`,
      "provider": {
        "@type": "HealthAndBeautyBusiness",
        "name": SITE.brand,
        "url": SITE.origin,
        "telephone": primaryTel
      },
      "areaServed": {
        "@type": "Place",
        "name": ctx.areaLabel
      },
      "offers": [
        { "@type": "Offer", "name": "아로마 테라피 60분", "price": "120000", "priceCurrency": "KRW" },
        { "@type": "Offer", "name": "아로마 테라피 90분", "price": "150000", "priceCurrency": "KRW" },
        { "@type": "Offer", "name": "아로마+딥티슈 120분", "price": "180000", "priceCurrency": "KRW" }
      ]
    };

    const listSource = (ctx.mode === "region" && REGIONS[ctx.sido])
      ? REGIONS[ctx.sido].map((sub) => ({
          name: `${ctx.sido} ${sub}`,
          url: `${SITE.origin}/${encodeURIComponent(ctx.sido)}/${encodeURIComponent(sub)}/`
        }))
      : Object.entries(REGIONS).flatMap(([sido, subs]) =>
          subs.slice(0, 5).map((sub) => ({
            name: `${sido} ${sub}`,
            url: `${SITE.origin}/${encodeURIComponent(sido)}/${encodeURIComponent(sub)}/`
          }))
        );

    const itemListLd = {
      "@context": "https://schema.org",
      "@type": "ItemList",
      "name": `${ctx.areaLabel} 세부 지역 목록`,
      "numberOfItems": listSource.length,
      "itemListElement": listSource.map((item, idx) => ({
        "@type": "ListItem",
        "position": idx + 1,
        "name": item.name,
        "url": item.url,
        "image": SITE.ogImage
      }))
    };

    const faqLd = {
      "@context": "https://schema.org",
      "@type": "FAQPage",
      "mainEntity": [
        {
          "@type": "Question",
          "name": `${ctx.areaLabel} 아로마 테라피는 누가 이용할 수 있나요?`,
          "acceptedAnswer": { "@type": "Answer", "text": `${ctx.areaLabel} 남녀 누구나 출장 마사지·홈타이 안내를 받으실 수 있습니다.` }
        },
        {
          "@type": "Question",
          "name": `${ctx.areaLabel} 야간에도 요금이 같은가요?`,
          "acceptedAnswer": { "@type": "Answer", "text": `${ctx.areaLabel} 안내 기준 야간도 동일금액입니다.` }
        },
        {
          "@type": "Question",
          "name": `${ctx.areaLabel} 관리는 어떤 방식으로 진행되나요?`,
          "acceptedAnswer": { "@type": "Answer", "text": "통증 없이 주변부터 문지르며 느린 자리로 풀어 드립니다." }
        }
      ]
    };

    const blocks = {
      "ld-webpage": webpageLd,
      "ld-site-org": orgLd,
      "ld-business": businessLd,
      "ld-service": serviceLd,
      "ld-itemlist": itemListLd,
      "ld-faq": faqLd
    };

    Object.entries(blocks).forEach(([id, data]) => {
      const scriptEl = document.getElementById(id);
      if (scriptEl) scriptEl.textContent = JSON.stringify(data);
    });
  }

  function renderSections(ctx) {
    const h1 = document.getElementById("page-h1");
    if (h1) h1.innerHTML = ctx.h1;

    const areaGrid = document.getElementById("area-grid");
    if (areaGrid) {
      const targetSido = (ctx.mode === "region" && REGIONS[ctx.sido]) ? ctx.sido : "서울";
      areaGrid.innerHTML = REGIONS[targetSido]
        .map((sub) => `<a href="/${encodeURIComponent(targetSido)}/${encodeURIComponent(sub)}/">${sub}</a>`)
        .join("");
    }

    const mount = document.getElementById("region-detail-mount");
    if (mount) {
      const reviewHtml = ctx.info.reviews
        .map((r) => `
          <article class="rv-card" style="padding:14px;border:1px solid rgba(23,72,59,.16);border-radius:10px;margin-bottom:10px;">
            <strong>${r.author}</strong> · <span>${r.course}</span>
            <p style="margin:6px 0 0;">${r.text}</p>
          </article>
        `)
        .join("");

      const sidoChips = Object.keys(REGIONS)
        .map((s) => `<a href="/${encodeURIComponent(s)}/">${s} 전지역</a>`)
        .join("");

      const partnerHtml = PARTNERS
        .map((p) => `
          <li style="padding:10px 12px;border:1px solid rgba(23,72,59,.14);border-radius:8px;margin-bottom:8px;list-style:none;">
            <b>${p.name}</b> — <a href="tel:${p.tel.replace(/-/g, "")}">${p.tel}</a>
            <div style="font-size:13px;opacity:.82;margin-top:2px;">${p.focus} (${ctx.areaLabel} 안내)</div>
          </li>
        `)
        .join("");

      mount.innerHTML = `
        <div class="hd">
          <h2><em>${ctx.areaLabel}</em> 특징과 이용 후기</h2>
          <p>${ctx.info.feature}</p>
        </div>
        <div class="cr" style="margin-bottom:16px;">${sidoChips}</div>
        <div class="region-reviews" style="margin-bottom:18px;">
          <h3>${ctx.areaLabel} 방문 후기</h3>
          ${reviewHtml}
        </div>
        <div class="partner-list">
          <h3>안내 연결 업체 (${ctx.areaLabel})</h3>
          <ul style="padding:0;margin:8px 0 0;">${partnerHtml}</ul>
        </div>
      `;
    }

    const f1 = document.getElementById("f1");
    const f2 = document.getElementById("f2");
    const fg = document.getElementById("fg");
    if (f1 && f2 && fg) {
      f1.addEventListener("change", () => {
        const list = REGIONS[f1.value];
        if (list) {
          f2.disabled = false;
          f2.innerHTML = `<option value="">구·시·군 선택</option>` + list.map((item) => `<option value="${item}">${item}</option>`).join("");
          fg.disabled = true;
        } else {
          f2.disabled = true;
          f2.innerHTML = `<option value="">구·시·군</option>`;
          fg.disabled = true;
        }
      });
      f2.addEventListener("change", () => {
        fg.disabled = !f2.value;
      });
      fg.addEventListener("click", () => {
        if (f1.value && f2.value) {
          window.location.href = `/${encodeURIComponent(f1.value)}/${encodeURIComponent(f2.value)}/`;
        }
      });
    }
  }

  const ctx = buildContext();
  updateSeoAndJsonLd(ctx);
  renderSections(ctx);
})();