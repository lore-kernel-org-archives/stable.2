Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015739;
	b=bLFG6HOdBQUct8enPzipNDdenxs2jqFn1DJ+C+fxYsEJWbNokgg2vbD6B7F+0AIwbBfY
	 oiz9U00YABWHV2mzcLD3mO7nhgkfnxOtZYwApMk9I6R05obVlKgd3z+x32fqXvx+lcRwc
	 kmuwqvaWh7Ol7C3JLKFle/Y6Al46usIrUjE3OaYWZkCVulnsNxegK4ZAjs42FL3OBGpkj
	 8MLuxLV+KltYPh0C9ihTNiaI/GBGx+a4S82JFDtUjKXSEerarQFJaBujbKAtyC1vp0ffD
	 h5BLiLRxNWUUbdTNoSMSz2AHtohfYxJ6X/fcJ2yG/3vGHRghOBCoxvl3RiMrdzGzC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
	b=xnG+iUptQ8dfS6oCFyq5o4QnnGA+FaV1P5mZlYqlzBbg9UgZPf/6c310hSz+Fz1TFQmr
	 oIX9gM1Phof9RckP/M3ulL8wee/SyFkzANvuOUCTVO7RwWA+Gy/8uZZMqbNq1/1tlpPcz
	 Wk7urO2zYYBtTpckfkWE1GFmjo+Wz95D/VKaNBKlu544TtL3//QMeQX9zUbcXhwpTQg4B
	 iV7EcKaAjhxZ+/wkccT6ynz5ZBS/zFxnXFV1VaWeo6DVLWeQZULgyaZMZLq4trBzRT1OO
	 s8Z5mhQwTW+HfRTx3+snfM20aBemW9BOO4vT+O3AVHiHGL+3ikS5sA2hLGAju44xMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LtQZx0X7;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7DD606A685
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7DD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LtQZx0X7
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c555b4da16dso118360266b.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015737; x=1797620537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
        b=LtQZx0X7+2Gs+rCCHR5mUOVPtmsXR/KyC4LE2vOYlAt5rRH6A/niqvXcRgucAR7Zkz
         5UUc1x34/G3fQsR/nBUNaXrFgIYUO+5X41gkhjcVqJhwLsRcTjndVBd0DipL12Q/FVIY
         lmMqOCbVIN4zJUDX/ef4EDH5rGw9EAABBT3iX+qe5KH3KY4fI/Y4i8CN1agaKg/DMgBQ
         rlbmNHHAfzb9L5UXJYSa9NpXf3so/KDltiRm/EHDVeZDl7UqCVq4MHIcHV3aktQm1tQh
         hr7J9IEz/zpA/H0ewsogvqWAxq6zAzWvqTEDuOLP9RscY2qYSY/bJRBIswA0lcXS7Qdh
         J2nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015737; x=1797620537;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcIH753BDM8TDFRHC9Z0vy4IvikGCTPgC4u5kYTeyE0=;
        b=mq4HWcxcO0uXaR0voJnqWSZaG5qd+VRlwrvMJ0VyfPnuDBqFVhjyM8GgOqSVaentHy
         IVP5QAFD7jfeJ6FfmDqrN5vHDhlHEPNiZ2rmgWl42VMgycnwKD9/1jKcKioONdI1/ByY
         WdKGwOSO9MVNEHAWhjWP8SxHiu3Te5rXNup5BBdsMw+cADi9HqOwp8754hyuhr1++FMB
         FivDRlvsoIr03waVLD5fwz6yqaN2KPZtHy58LPSAwK44H1afp/RrpnBDU3ePwCSt0w/M
         cMnvEISUUJ1o8VcAR3emUA+bTbd0vS5L0/JbvAH+YfETlLNiMTLef1IjdUmY4Hg8x0mB
         FZzA==
X-Forwarded-Encrypted: i=1; AL+hErGq94Fhz71RFrmZkBG6P7+CmRppg/b0U3V0NGg9pVD0m83d4ase20PfzlDa7N9PieO6j1hMLJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x+C2LhVo2nwvaMauZ3VldN7CCFmtuShGpO/3+l/lHCEuln5WA
	bLtUYDyaByHRzcJ6OwbsQv5E3YT2ziwhW6eCdao0Pt5c1ZFubfJNJpHiNgSXHVdCpbkM5whxBvW
	JsA==
X-Received: from ejpg1.prod.google.com ([2002:a17:906:7c41:b0:c55:9076:da8a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:7281:b0:c52:5d38:c205
 with SMTP id a640c23a62f3a-c55d11ff86dmr313341166b.35.1797015736544; Fri, 11
 Dec 2026 11:02:16 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:43 +0100
In-Reply-To: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-2-609635090743@google.com>
Subject: [PATCH 2/2] kasan: hw_tags: fix shrunk vrealloc() poisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

When vrealloc() shrinks an allocation, __kasan_vrealloc() poisons the
freed tail with __kasan_poison_vmalloc(). Since that is an empty stub
under HW_TAGS, the tail doesn't actually get poisoned. This misses OOBs
and causes the vmalloc_oob KUnit test to fail on shrunk buffers.

Since page_alloc poisons the backing physical pages once they are
unmapped from the vmalloc area (which is why __kasan_poison_vmalloc() is
empty), __kasan_vrealloc() only needs to re-poison the uppermost
remaining page, hence rounding poison_end.

Therefore, under HW_TAGS and vmalloc KASAN, use kasan_poison() on the
still-mapped shrunk granules directly in __kasan_vrealloc(), when the
allocation actually carries a vmalloc tag.

Fixes: d699440f58ce ("mm: fix vrealloc()'s KASAN poisoning logic")
Fixes: 9b47d4eea3f7 ("mm/kasan: fix KASAN poisoning in vrealloc()")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 9b56bb69d0a8..4fa5a6f439d7 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -627,6 +627,26 @@ void __kasan_vrealloc(const void *addr, const struct v=
m_struct *vm,
 	unsigned long old_size =3D vm->requested_size;
=20
 	if (new_size < old_size) {
+		if (IS_ENABLED(CONFIG_KASAN_HW_TAGS)) {
+			unsigned long poison_start, poison_end;
+
+			if (!kasan_vmalloc_enabled())
+				return;
+			if (!(vm->flags & VM_ALLOC))
+				return;
+			if (get_tag(addr) =3D=3D KASAN_TAG_KERNEL)
+				return;
+
+			poison_start =3D round_up(new_size, KASAN_GRANULE_SIZE);
+			poison_end =3D min(round_up(old_size, KASAN_GRANULE_SIZE),
+					 vm->nr_pages << PAGE_SHIFT);
+			if (poison_start < poison_end)
+				kasan_poison(addr + poison_start,
+					     poison_end - poison_start,
+					     KASAN_TAG_INVALID, false);
+			return;
+		}
+
 		kasan_poison_last_granule(addr, new_size);
=20
 		new_size =3D round_up(new_size, KASAN_GRANULE_SIZE);

--=20
2.56.1.987.g2ec0ab4260-goog

