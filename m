Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274515;
	b=3Y7IVNgoAwlj3b04ykSApQZSzBtP2Yq6q1TGZWd6x2nOco6CLXcuf+g5w04hyAhCG9wa
	 t49OTCDN/MWFbkGuH3t2ntw3aAv/Zk8/Dcei8mt0T6oTZKTAPvj8/7REOsl4hdGrk5vwk
	 TlhTKL0g0M1/xjeIylShMu5GSzaxYy7Vw1cI59fNbRVeBLBqjgkpMnIY0tfzjO/R3Yn/N
	 Sp+j/xIyOn5nczf9J5oElJ3n2GcqEznO4WGy8TOudB0gRVCT8sR0HJ5ZnV26YnFw3Db5F
	 KXp1V5D8NPqce9aDaBkuXayOiG8RR3SqyVZ7mjPwoFNVabAoqzXeQN9wyWQDc3UBQSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
	b=nZYpHzKUZraMLvq1IIVwiihbHM9La9RePTnuEEFRn+kuqfoIcAy1Bd/VbdSFEUJQonNx
	 noNyQ+IUatznKKh9wMsDGcgkqXDMhFYO6EbrrUARW5cTRRJghNgg85RxQ/vOPOKTfvZU/
	 RVi0n+H0SUHClHJx2Sc2WffJEOlTgU82MVorhRaQ3QG3X/tzL623Iry/64p62yMtINj5B
	 ByMoyQ9JaWqvEHtt/AHa6/52TU09fnEJb+thnQx8t0UJAXUEKjxD3lsTLKu+0qGsqtMOz
	 eE6iAPSBCPgh73aFzIlrUk2/nrL0GVoqAvpvmKYLGymNMjHNwML8Jt7qNm6rNl+Tpwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMmM11uN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ABD606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15ABD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMmM11uN
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68002036cdfso434690d50.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274514; cv=none;
        d=google.com; s=arc-20260327;
        b=TFfwZBlN2WR7NhYdf28I9X4DBnm/0BL2g57NJClMgCase9R6EWFR1r/JC1wX3hohhW
         PbHoEg+QgMzqaZ1Q8/iogsuhkaOGnhnWFIeCtOKv5RKLVImsYa7wElYoejgZv6bY2Kis
         Hg+YCZXCZCQL/840N38vMhIigvjJqojYo8hUNpNENViyfFPx+5xBwAxFZ+E87KilQmD8
         VvDe47VvgLrP304Ga/VnLCGKw4S8HAfkFXOQDxwQ9bxPa5WoM7yciPHQ9j7GA/ChKTqH
         gk0RE3KRwsL5FIHrQ7JFIKMvv2iQInRBXBcBQGBA2jIqq5wL6AvCgCOMRCO+VPu5RxyS
         Ar1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        fh=SYEIjz6unlmipK7oNlc+SFUZneOVrz80GYHMnrYAPkM=;
        b=qdvSrlDnavxYtOFF4tgcq20sPLZ3mtqXkCYwtcos80ft7b0pOwcaPuFVv2t1AmUwgF
         YflsC2VhfaSBDPzjqUKlPpqUBJrE+q7gX+/OlzzG0mhSAqmdoeNAXFmLBuaOtNj7NgzN
         Ql7fWrcAxQFhN1zFQdF2hlHN/ZiBPsQyP7YT6vHToxrtDE97Xm17RZ5KwPhxXReRmJJd
         25T2DQZtvEnxVd3rvr0NGSpfoqf4Z88vxpA7c3reWnDHlJS7d4PqhAURipMoLujgEJIJ
         Fm9FE12BBJ0VCh0bEPFDGU6IVZsh17uH+f2yeQEcd/8iW63hRlejZk+YDMIpM4agAkH6
         ojqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274514; x=1797879314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        b=JMmM11uNeTXsYLSk3RHgtzbDLz7CSvKWZoilrIgSFDr4EBNmVR1oOPaMAN0BkGRRf0
         v2CGasjQJWAhpQpljiSzL0vu0LwrK1+rUAT0riya2kPgh8NFIChmvVokOGe5c7Bqsb4a
         Os0ZbUGA/uzaH/GZZQh7RoQ3Tp/rO3LHPUc2DfiMTHpL6KHadcDmDEKxlW5rONl2+ZF3
         EgGcF6PU6k+QkZjeDumPDkQOdIqGl53iKLuWXEDtVAM4+1BZKRq3G4llwdouUWK7t6W2
         VG9yHZR4N8pIS1KlWJwyOoCC7f9pStwo7rlOzlt+j4HB75BsFgP1/POpaABNtN9Cutug
         FeGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274514; x=1797879314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        b=I2IGbdOG9dxVi9b2WusdqK5/D35WYtnE+kI9NLveu5epe3CjJILWlFrZ1PPu4AXO6h
         IOE4nVot2ZSQI+3dWqtPEe152y0VTwZi/cx0u244qgDbakWm7IyXgZaMQunHwdup1jH/
         IyBKgt9XtAkw4WR/IzBsp+39+BK3zOncgMEKEBRpN1u8OV7h/gq710dIj2epHwNQJE2k
         3DdwQZJTCai5m2oq4Pplla9PsPv1+FmazAPJjQ8IdP6KS4w1bogNul21rES0IeFe/50m
         0mIt7Jm3z9oZEqCyagNZicXDbocpKOoPbhz+qCaYTtaF5QRhSiDn8CJc1Vku3eZjb2N/
         7++Q==
X-Forwarded-Encrypted: i=1; AL+hErGHuQtim0KoRtj4lPFYoRB40KbCW7BbjZ33DIa6X18K0Pg5m3IWLnEtf8uQ22dgFCioaF1f73I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDTa4cKngKYWVzh4eI0ETKs6dG1veT9nhCILOs1wAVdQunk0P+
	vumwSoj59rT5FqFlptjmFqFm4uZP0ytdvQoeXLPSZ3wohW1zCZVu9UTvNwYE69CD2LL+bG56kHZ
	s+qddbywBB7OAmGRYq1d6p1sDVlPezfs=
X-Gm-Gg: AZFdTZfsBOeWfRrCq8isP8/YEXvMDYm7Tnyg6NpzcAt6ys7SbtyWeiPF8I2rSsc/UNs
	35WAAP9jhWXW7gdqTtpmUxk4AVSUhC7HOep6YIiCt3fU4PuCN3fJeOgZcckpOD/2wWYIbq8NtYz
	wgPZPGnF6UwKe7H8zbR73HfmOyFGsJ8Wnr5DyRdVbule5tZMSPBB5py4SH/wP8WaZqMdONnYy3y
	cQmGrHEDcALcszwpsejeJnZOhDe4UvB2dNCTG/L8A5GONXh+F7cjE3RoLz+3mtWgscni1aBgN8Z
	2hOmq73Zgkjy5fAI3v6i+6TQy3jWhPzUn74oaPS9MTi0144XV6i78RTpxvkKx6oQ0dWvQZLGe4y
	uQrqig/bJL53+jUnJXXBHqlB8J8odt8eHK9E4qstAAXttr1j5A3xV8Ose
X-Received: by 2002:a05:690e:bc2:b0:67c:3a93:624b with SMTP id
 956f58d0204a3-6805e7bc981mr7554942d50.4.1797274513922; Mon, 14 Dec 2026
 10:55:13 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:55:12 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
References: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:55:12 -0800
X-Gm-Features: Aa3M54pmFixezHJG7HUdDdN0rhLAlmi5OM8FhQhm-2IM7_AtncwLdcp07qiiuW0
Message-ID: <CAPAsAGx09qnjDOddqL16S3tvsShonC1NuOpej88B8uZRSML-mA@mail.gmail.com>
Subject: Re: [PATCH] kasan: fix resampling of mempool page unpoisoning
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Marco Elver <elver@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> With CONFIG_KASAN_HW_TAGS and kasan.page_alloc.sample > 1, alloc_pages()
> tags sampled allocations with a random tag while skipped allocations
> are marked with KASAN_TAG_KERNEL.
>
> When a page-backed mempool caches an allocation in add_element(),
> __kasan_mempool_poison_pages() already skips unsampled pages. However,
> a later remove_element() ends up rolling kasan_sample_page_alloc() a
> second time, from executing __kasan_unpoison_pages() through
> __kasan_mempool_unpoison_pages().
>
> When remove_element() rolls a "no-sample" on an element previously
> sampled by alloc_pages(), it skips unpoisoning and the region stays
> tagged with KASAN_PAGE_FREE while page_address(page) is tagged with
> the random tag. Any subsequent access to the allocation (or returning it
> to the mempool) triggers tag mismatches and false-positives such as
>
>     "BUG: KASAN: double-free [...] Pointer tag: [fd], memory tag: [fe]"
>
> during mempool_free(), under
>
>     kasan.mode=3Dsync
>     kasan.page_alloc.sample=3D2
>     kasan.page_alloc.sample.order=3D2
>
> Note that in this illustration, mempool then drops the element (as it
> should for genuine double-frees) which leaks its pages, permanently
> shrinking the pool's reserve.
>
> Therefore, skip unsampled allocs in __kasan_mempool_unpoison_pages() and
> remove the double-sampling, as likely originally intended.
>

I wonder whether "sample once and keep the result" is what we want for
page pools.

The alternative is to treat a page leaving the pool like a fresh allocation
and sample it again. From the mempool user's point of view there is no
difference between a page that was just allocated and a page taken from
the pool. So it seems right to handle both the same way:
honour __GFP_SKIP_KASAN, sample, and then either unpoison and tag the
page or reset its page tags.

It could also make the code simpler. The stale tag is there because
__kasan_mempool_unpoison_pages() does only part of what post_alloc_hook()
does: it samples, but doesn't reset the page tags when the sampling says
no.

We could let kasan_unpoison_pages() do the whole job. It would take the
gfp flags, check __GFP_SKIP_KASAN, sample, and reset the page tags when
it doesn't unpoison. Then post_alloc_hook() and mempool's
remove_element() can use the same function (kasan_unpoison_pages()) , and
kasan_mempool_unpoison_pages() is not needed anymore. For that,
remove_element() needs its gfp argument back. It was removed as unused
in 8cded8668e1f.

OTOH, your patch is small and likely will be easier to backport.
Also mempool_alloc() takes elements from the pool only when the regular
allocation fails, so in practice the difference is small.

Probably it would be better to implement my proposal as patches on top
of this one,
so:

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
