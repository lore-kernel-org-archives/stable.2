Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128732;
	b=e2XKbk8K6W6PegbagHwFVuY45WiWhqCr5DjIwaVpVGCuYFnSrhhAuD85v5wSqJgu4xnf
	 hZCwb7+lpzvbX23kdWyguR5oveChDk2fgWiDG9Hk12gjHFc3lMsTvXspn0i039VzLmRfx
	 3XcJYLWVv79m4xN1SxJ9vYjasEcrrYSK6YosenRHsbNZAlrrPuyotSGmRE6x95W0yw2hm
	 aFyKUOhLGtgDLjXhs56Q7jgrIJ/J+SmxRx0nM9LN4EaP7U2RtE/FeF4U7JJhZf/cPatjE
	 4VJPTy3i0flLYRCa/7OYKlVHPp8xHeyAVKaBjyjE6+oJ5A9bRC8KKl6S04HPM3Vh7Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
	b=icjU/gyOvee9BcX5Vcdcc+t+EK7m2pEfw3Go7vDVyoq99a6I+J/tCHhmBOn9wOmqtyvm
	 VbmxiBq82bgqFe1pGOiK8mUT2xbtd1heKMA79kDfQ1CfV4110N8geKyRXjK+Yvxo/7lVz
	 r93P8GyedCFeDSbLkMC/AHHvKoyIoa655P/hmeLYoiQU2QfypORImB8mELMBBpvTyaCBz
	 05HDkdVM97927GQ8UB3BjeMoN/xf7bOrtQM6YUWzoX2Njchyv4o7vWS9pfU6r2Q4UV7Tj
	 n1RE8TmzdTpYqh75dWh5xJseudS8lHk24smvRQC9HVPrSIWZPnruDZzhIttPU9rCTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhoJt41M;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88882606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88882606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhoJt41M
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4709656c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128732; x=1797733532; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
        b=PhoJt41MhWB1DeZz6a/YAX7pQ36o83bQYHWOn2pPy4bY82bmUNItJa8SLLeBtgMarG
         /c6tG5DhOiqw6EXphR1IaIXdNycTO7QvpIMc8NeErXAC6X8fGbaqKo9Iw4AlCKE49zrH
         m1OMEycqpoBlAh2e+GQGBwJMzvS6H1da39e4jO8ic5fnS2/7ks5cM/pJzYb51MKyr0dW
         iDPztpvd431N7b89/ZWNqsAMu3Hh1lH5VNcgACnYktKQtdWwaulkCPvxyCrTS4m6pFBO
         Zwq7INmGXQWjOv2JRsLoRnmcPY1qSoiOrj8AxR3JRjOWLJVTKFPoR3U1mUSTU3qjh90I
         3Agw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128732; x=1797733532;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5aBJbrsL1l26H25xveeP8pAbvDRtjFNpgNEBlEYQmA=;
        b=mUo7kPnZxCk7iVMRURI9Lu5ZiaBUzwhC7MI7vwDyWD5+enBmPD//zAkcaBR/x1KUCi
         gRz4Dnvwdlpd6IBR7sNZMWj38dln3FtHqvMhQgJOwIWgu9uowcVpXJPxt9EcpPx7H1xy
         DelWIT0529J8E2xKo3JMx9C1SJ7noxLK+4v+hSdnSqkHf5FwL6lGd8JTGGF/lAZHO5xO
         06GEje7E0M8KiVS4FXp4fXlLrKdZ+Gr5o2xVrOWRmUnemq3rB8UF0O1BM30KzfCM8qn2
         wgeWkeau91C2OjWLSxWE55uo8VyyQG29B5v56NIs+5go/kpLKavacMKy5B1NkgzApQmp
         BoOg==
X-Forwarded-Encrypted: i=1; AL+hErEsGQUYOTyu8Ixj2GA9aTyJMBXhiRC0nvLaYVKX9IPZ6p52S8BdPC92ppOx5khpdA5nSKCYYqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jdm6KsXtfL8AMN7aVmQGy4dzlo5aKVq/7nqpnrwixvsFbx6Vq
	btIYG0ajhg56/mqyCM7zEf5o79gppmBvVN1BNqz6iUBIBv5ap96FyoEYASZuBg==
X-Gm-Gg: AZFdTZfmK/fVTTbt5Ugj6RUM0/H34JDaX5O7I4MvRdd7Bwo1JAzamHuAGETlHksSGD5
	4gJTehcerlMYuE2o0LW+JahXdT1mv/VLGouIdcPLwN3oGA75bnV8oWUrHkOULp7GnnNCfjHnjVR
	MgS+77qRcQGXWlW/Dss1KRlKjKqch96MeE1ewXlVjhoZfABYs15f57FUStZ+jbxI9VueYLLwjqs
	u1ZDdlQfa8t9uIGz5lK5J0T0htLiJXIal3UYMt8J/MWnFBQG5lYHWlUtB8qtkHJSZrTkkWJHNRp
	GbM9W3IqGi3tQX2IjX63DCILEerB0JjHzv2gWDN4iRfUyjGRI7UN/ZHpLbWprjHxXzf+xMLpXIO
	Pbwlc8htxp/7RpG3UDScRZcMFTRXl2VSp8CTrrfT7xrEufR+nubYwRjoJ0NZrV3+viaoGAqc0rx
	0oMlif6W5U3tHNlho2dE1PjDKkYDR8uuAKmDmkYO8nAb0hZxD1TuvHOnxhV+jjmsce7u5mKX6En
	eQI3PcpxgZ9tkl7GqunJ9mbdiziN+JJQ+gGuuths/QXIXeyK7qWDc8T3suAwOgOZQuTiBvQSUj5
	Q2W4awXpzVJzPgCWWbrdaHrFJic=
X-Received: by 2002:a05:701a:cc41:20b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1b621bdb00bmr2190995c88.28.1797128731600;
        Sat, 12 Dec 2026 18:25:31 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm10199722c88.0.2026.12.12.18.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:25:30 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>, stable@vger.kernel.org
Subject: Re: [PATCH v2 6/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
In-Reply-To: <20261205032627.4745-7-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:54:20 +0530
Message-ID: <v74xudd7.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-7-songmuchun@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Muchun Song <songmuchun@bytedance.com> writes:

> PowerPC radix vmemmap population can reuse an existing PMD mapping for
> a device DAX range marked HVO-enabled. The reused mapping is ordinary:
> its tail struct pages are not remapped to the shared tail page.
>
> Leaving the section marked HVO-enabled makes memmap_init_zone_device()
> treat the range as optimized and skip initializing real tail struct pages
> that remain in use. This first triggers a zone mismatch warning, then
> faults while initializing the pageblock flags:
>
>   WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
>   Call Trace:
>     memmap_init_zone_device+0x164/0x430
>     memremap_pages+0x43c/0x93c
>     devm_memremap_pages+0x3c/0xa4
>     dev_dax_probe+0x264/0x3d0
>     dax_bus_probe+0x140/0x1c8
>
>   BUG: Kernel NULL pointer dereference on read at 0x00001400
>     __set_pfnblock_flags_mask.constprop.0+0x34/0x160
>     memmap_init_zone_device+0x358/0x430
>
> Without these diagnostics, the uninitialized metadata remains latent until
> userspace accesses the device DAX range and triggers a later panic.
>
> Mark the section non-HVO when reusing a PMD mapping so its state matches
> the actual vmemmap layout and core ZONE_DEVICE code initializes all real
> struct pages.
>
> The Fixes target predates the section-based vmemmap optimization
> infrastructure, so this patch cannot be applied directly to some older
> kernels. Older kernels instead need to pass the vmemmap bounds to a
> range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
> a PMD leaf overlaps the range. This reuses the existing mapping normally
> and makes core ZONE_DEVICE code initialize all real tail entries.
>
> Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
> Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reported-by: Pavithra <pavrampu@linux.ibm.com>
> Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
> Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)

Right. I was under the assumption that this fix was already taken.

