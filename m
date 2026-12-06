Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548645;
	b=edT9AgSvSrw80kVIh345Uc43ypTXNj0FeIIXHdZ8qQ93w9a2B7Pj8DNBD4ZF08FJ1w2e
	 PVCGTV9dKZOFBT3y6DLTwf4/Ne8BBCjLTA759wayIx+5ScpgX4Ma3MI0Bbkqac6WXI5FR
	 NS80XYcc6cu0lM3MTiYq4DTKj2tgvoRuQD56G1SKjEaE8ZkYpCTXN/4gLoxzbiTcVeiJ0
	 ejmwnZocsygVCr64fILYe/vl5qYGBNt5WEwQBEtg7UGD6qgrQwgxgsdeu48WuYi8vurJ8
	 XFIHfU+mSN6OEQpSUQWB47I0MfuXkNyW3CiYzdMQdfi1hlwzuL0t8Xv/ZkoncFN0eUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZYmvYLCNV01rena7p3ibSUyrBZAuwhI9CL1URkUlX28=;
	b=GqXq38l0sgfV9n2jqw5E5HvIfwP9J1KteUeiwVrRonEO7rgRCUq0DZOJwlINXxtv/W5g
	 Zr3Hn+b1dhnOWZFN4+VCDlKTHdos480/DutCfESMGyotn+NBXaqBiH7da2MygsKxRlx6y
	 f9zKJ0xJ8iT/Lp2EjTed7slA46JRdVcwr9IIhXaOetwSlyAqc8qXnv/d0GRCpkA3HJadC
	 vz9kZ4ZZ8Zo3XIBh2Kt6jagI+NmxmdE0HohpC6SMkFfoQVKG+4psrworCKUcErI+rg75M
	 mUNZKc56QAfbrpcnJVsERVgKHDjdeKRezfy2OWt5hgtuHuIN545dw/Zu6LLoCJlitlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWhI1rGj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D840606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D840606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWhI1rGj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so26003775e9.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796548643; x=1797153443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYmvYLCNV01rena7p3ibSUyrBZAuwhI9CL1URkUlX28=;
        b=wWhI1rGjWRWvj/PUi8yRsJLmJtvySEdYyWKC6kDQ2K7ThedOXBq51zg4Td7UbK1oZD
         TjrKIwoIG+h/ZhnU7C3qWCFN232s5vSr2imk8Cy2ISQDvkCC9ZVy74SclZXpdob8mvpE
         TopFdtis4AHBRsJAbwQU/l5etAlrt1rmDiT13cYhruiCydfsXVaJ+rt5SFBTLVay78ek
         lK85W6YdtgWpyvYK0d+MQIyi4/4/zpNV7ulGbCpczrP1DL3j61bkrMdjVH4TCQXaFd0X
         aCp0Ip8bQdAZw91LLQ/K/XfBXzY3/pGhT5ZGmZI3XcKzji9DIi3Ojt1Asy6WOdgA3KSB
         LRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548643; x=1797153443;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYmvYLCNV01rena7p3ibSUyrBZAuwhI9CL1URkUlX28=;
        b=oPo56MdSfW3Z+8qc7JV2y4yrnrhJ9WfLR4Ukdoo8LL3Jxwa8GY20OCLX28QBdgfjdI
         vNK1aSGErIXJr6sEvt0+yTmV3F3odSo2YgKt5WggXAgFdvwU2wEdrgP+RV+H4NDzMH0c
         uSvQQmRofIyJuDBmstSYsY9CE2RuWLISy5nWyykmAA4bshYMVHz2vLWZrnfPXe/CNDF9
         NeFZT6Krbt5q54cPSA1ThBKn6YKuLyhEHSSubRJwS5M5yjNPMp7vsdy2xPfunUpAiEyI
         nHOVjAEYQ+9ue6fNiak3xDZA1hFHekQDSnZgBavWVKrxScSEBDjJXmKe04tnHtaG4+03
         kBkQ==
X-Forwarded-Encrypted: i=1; AL+hErFtgAXn/uTylzRRGCydpqPt1NZwOzUSrK8kasRzZysdaUfccPI4UstKyWOSLUSJtH/EhjRMzIQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mTGvZz3OhRQK6+7+JDdW1XBQRu/dmM9FtNDafHVFApIS60y+8
	R4se+8GmqeiSJplKH5RGr1zpJytRBR33EF3kqkvVTpvE/0dE9Tg9nQmS
X-Gm-Gg: AZFdTZfE7fne2uRJ3SuFS62rkCb/i+ObXVl1s3jt/gEdbw8GaMxTsV4mXDvU9bDzQsA
	CpMOziYgL7JcQquZ7rNHzciPhFKQpV2dYsRfOp4TkgK+twrXT0PCQR0ihcoznMh4MdqXNRy5PNe
	XyYPrv1AjD2RhteGDCULVn6l6ve7jPKjHScNo/60KgOe/W/Dh4BCfFb2ShcAO3A924/2GfWoNKa
	W2gsPAg8DPPEqN7g56U/MWzKadKl7p52SbC1Jb4vcnYyX35MKlz/GDQ4pf3O6a//DI8A981oEIi
	cczmmyWqS6pVA0DYkujMMr31irp8vWtSBBBD5yC6f8Dg3jAEzEd5AkuHFyw6YKllFPHInr+IHB7
	bCpqtOj35ms40JvxHJwVlmH2HijAhWMg30nKqTYALkjakDoPndK8WEfv+4Ntj2RQ93hC5yGwsPJ
	ZeqWiNq/lBIljGxgu5S9iVdaUk28qHdB53unjqC+CLenyAa+brKHgoMqT2gc8TJQGltSpDd/Of6
	/vxNbkmJ5uw6Ytt+fXR9qH2A6UxO/iekD46v31MfVVcOzmHsXsk5Mh/7/dRmxjWPvE+UQ5JETjl
	H9N4y3kz4VzEwPBL7NqQIwEegMMhELqQBdSrZhspo+kGOE2jAzGr1WA=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr159139125e9.0.1796548643403;
        Sun, 06 Dec 2026 01:17:23 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm311815395e9.6.2026.12.06.01.17.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 01:17:22 -0800 (PST)
Message-ID: <3b939291-815b-43f7-85f0-606c916eabad@gmail.com>
Date: Sun, 6 Dec 2026 10:17:21 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>, linux-mm@kvack.org,
 stable@vger.kernel.org
References: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261205121205.83068-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 1:12 PM, Muchun Song wrote:
> try_memory_failure_hugetlb() does not hold a folio reference when
> get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
> locks the folio and may clear its HugeTLB HWPoison state after dropping
> hugetlb_lock.
> 
> A concurrent pool shrink can dissolve and free the folio during this
> window. Locking it can race with the page allocator's free checks and
> cause a bad-page report and a leak, or modify a page that has already
> been freed or reused.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   folio_clear_hugetlb_hwpoison()
>   folio_lock(folio)
>                                   free_frozen_pages()
>                                     __free_pages_prepare()
>                                       free_page_is_bad()
>                                         /* PG_locked is set. */
>                                         bad_page()
> 
> Cleanup can also interpret reused tail-page metadata as raw_hwp_page
> entries. Resolving page_folio() again does not ensure that it identifies
> the folio originally marked HWPoison.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 __update_and_free_hugetlb_folio()
>                                   hugetlb_vmemmap_restore_folio()
>                                   __folio_clear_hugetlb()
>                                   folio_clear_hugetlb_hwpoison()
>                                   free_frozen_pages()
>                                 /* Tail private is reused. */
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* Reads and clears reused private. */
>           llist_del_all(raw_hwp_list_head(folio))
> 
> Batched vmemmap restoration exposes another race in the same window:
> HPG_vmemmap_optimized is cleared before the final TLB flush. Cleanup can
> then write HWPoison to a raw tail page through a stale shared mapping,
> corrupting metadata shared by other HugeTLB folios.
> 
> CPU 0                           CPU 1
> try_memory_failure_hugetlb()
>   get_huge_page_for_hwpoison()
>     hugetlb_update_hwpoison()
>     spin_unlock_irq(&hugetlb_lock)
>     return MF_HUGETLB_FREED
>   folio = page_folio(p)
>                                 remove_hugetlb_folio()
>                                 hugetlb_vmemmap_restore_folios()
>                                   __hugetlb_vmemmap_restore_folio()
>                                     /* Restore without a TLB flush. */
>                                     folio_clear_hugetlb_vmemmap_optimized()
>   folio_lock(folio)
>   if (hwpoison_filter(p))
>     folio_clear_hugetlb_hwpoison()
>       folio_test_hugetlb_vmemmap_optimized() -> false
>       folio_free_raw_hwp(..., true)
>         __folio_free_raw_hwp()
>           /* May use a stale shared TLB mapping. */
>           SetPageHWPoison(raw tail)
>                                   flush_tlb_all()
> 
> Perform free-folio filtering and HWPoison cleanup in the same
> hugetlb_lock critical section that identifies and marks the folio.
> This prevents concurrent dissolution and vmemmap restoration during
> cleanup.
> 
> Only lock in-use folios, whose lifetime is pinned by a reference.
> 
> Fixes: 8c6c2ecb4466 ("HWPOSION, hugetlb: recover from free hugepage error when !MF_COUNT_INCREASED")
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
> Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
