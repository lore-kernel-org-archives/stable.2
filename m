Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441244;
	b=EhkERmTNdDy5sFZGzBbf9UKdGc3YUV5qSYVHSZY6IiFDzsSF8bbOUXkQ0+hb60diXLMe
	 VNwUBt+7AozhQbakxBgxUYBvNUjhLKGuAH+y2jvT6+kCBa8CL2hSXv4fLoO6ZwdS02prZ
	 Le6YECSSW9oDtaQKFH41SZQeEdkDwGoFgCCu8JU7TnhdE2B8/eimlJgKjJOTd+D8UvXNC
	 fHviJeIItpbIFtMqfuqL9uDXG9lLd65JLdgGa9TOEZBS1WKab9UbXlZeuicUQBnaT7kVR
	 UB2xXBZVUYSGIu+tXtOFZe/mI1QYv1IEPeIj5znHi3iy8rvTZtGv6RSrR8brjzXSafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
	b=bkcmWsKvNCGxbUDpow94UjZljVpuMyYQYMZmjBEmq9UBHf16Jgkwo9sgn1H+YijJDwUs
	 bWvdZn7DQEVyfUi5zFU2FG6QhcpJvb1V1Iya6yR66n5y/OGBvjj0qMVhRiAjW0yZgZZqw
	 w7rCpFkD5o3CEV7BlhDjcVKY7Z5DPb9HK9D3kUalNBiunbNXCN1kcRtZWWR6C7dih6eTm
	 5+g3gO6LTjnnyJbi7kCstca6IqezkRTCRWMY8845mFFPTBQ0x5webcBi7EYaMMpe034SV
	 oaEqrv0f+VMuXQym20UUvw4uJaaS7bfx7t2sGH5nlXL4zT/4xUrh2ZmnN1VNMbffi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=V4WMv5yQ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B0D606A6BC
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B0D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=V4WMv5yQ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f046b0adc0so11514175ad.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441243; x=1797046043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
        b=V4WMv5yQtEPwOpJaxGoaUluScfTTmY76KPkTF+NJs7fthFR6MYCXIsSxBzjbiTa51g
         1pvwCbouZlWSVf8cMW8JoXo174DiY9wn2LBwAwwo7c0J013REre7JqNDyS0RZJNtSRrx
         5ATQ5CS5dWvFsEEcrGIAcyGKo4zP87s81nHCX5e2Aet1OdXj/MMVVLaO7qcaQAxMVsfa
         KTkEib7PnvZNggj3RBaXnD2Nde4eI3ZINyp5oAyIyeVCJ83k8w+RwExYzo1TkR7zshoU
         iFgXF+CeR3+lRETuYAJ2ylJk4fPYILT1SdG6M8OLvnzJQEuRtLQFsP1GzYjtqCfrIden
         LvSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441243; x=1797046043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GYtAOK0Ss8P9Tji3SCuf8r7baFbOccdABwMHvgTe4Q=;
        b=s+EJpoWmfHPcZbFlUo1ppocTNXsGaBb4IEOlzUo73pFJlCdBC53v69kwa1zmIjflgm
         mo2/o5gqmBTeKlXFwI7Z6+hFiKYXhgWhwSuiW/nQ9glm1oaNH4OU2pwg/0y7x2b/FXJ6
         EKH2Y7YlUp7Ns51xMAbnhHxi4XNZnnwAHKR2VrPYRhYCAik4jhV1JLCT/Ui0VxFuJWSH
         XGEIIVHR4wxdGDwilELhHglHCC4VkMNCIrFOYuCGqXVybMLiwrpej5VAUVxH/8GP58pm
         T4s2Ks/BXAEmKidMZGKtvaRb9wMd7djgreM7Ery88Yjm8DX+eungE3TGKAq//8Y8H/NN
         PZpg==
X-Forwarded-Encrypted: i=1; AL+hErFjXRa9pP1zyHARo25JXl8pvXsSFHjElJynTiyyFhfrQnx25E2VI92kYGHWipWM9lO74uG6PQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJiFe9jSQXlGdOgUoEMaTuCxJyKaoQ1KxyXK2fmIPIB+T/7dKs
	fukbjHovvkX6lflzKYLss/5S/fX7k40rYV4NbD9L92bzfFwNJ9zKMy9y9va8WFRHhw0=
X-Gm-Gg: AZFdTZcYjML9o/XjgY1HmUxE+op4HKQsEgQN7sn3C5meC0B2IjUT4qynH50qw4CUwjt
	hi+Se2hv611yh1rUCPOyJok8iQ0GXMjPMOH7XJHKvqcUldsfAjcSmWSG43Nx/R454u85GZoFXUY
	w0bChRnHApcS++3BrvfN6PxFltdc/S7S/GsBl18KD0Pj8dcn5/L1mBKD/4tYe7n6Farxo37bWY3
	wxfLFo/2SwqaCPUKDBzgzqiSQ7P00kYn2K6NNuNt0HpT0CxL012qNbMf4h466pe58w8bAoljUOZ
	/9wYbDnOgNT94M5NBue4nVK9FCw9sStlIx89uUeLq0TmLL7N+u9202bGnnuzOvK16z4yCMsTlgg
	STxgiji/1JGyrlHXtzqN5gBuXWy5F1jyZmWc7qmjMc2QbJWiaBolGds6xE57o4PM6Pg9kljGao6
	7HBO+BcNVESTEYo4XwWX0T67JbobTHWb/9JZIaH9r/q3QPgPMo6SrksKMb7p8Nch+FaLL/BeycK
	p6dbx6VAGamq2MKDj+mKrReqhOMQHMBy07GxNtJqBY7I7ExDdVQx2V6q1O176zSd5NU1Xre/m8N
	KQbulDQgZ9I7pxxo1fsWSE+f5+vfGev4l0BdHtSjUw4cVFlAW8SpvPI=
X-Received: by 2002:a17:90b:35c1:b0:3b5:a3:4425 with SMTP id 98e67ed59e1d1-3b5e067eb26mr3148323a91.42.1796441243097;
        Fri, 04 Dec 2026 19:27:23 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.27.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:27:22 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>,
	stable@vger.kernel.org
Subject: [PATCH v2 6/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Sat,  5 Dec 2026 11:26:26 +0800
Message-ID: <20261205032627.4745-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205032627.4745-1-songmuchun@bytedance.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

PowerPC radix vmemmap population can reuse an existing PMD mapping for
a device DAX range marked HVO-enabled. The reused mapping is ordinary:
its tail struct pages are not remapped to the shared tail page.

Leaving the section marked HVO-enabled makes memmap_init_zone_device()
treat the range as optimized and skip initializing real tail struct pages
that remain in use. This first triggers a zone mismatch warning, then
faults while initializing the pageblock flags:

  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
  Call Trace:
    memmap_init_zone_device+0x164/0x430
    memremap_pages+0x43c/0x93c
    devm_memremap_pages+0x3c/0xa4
    dev_dax_probe+0x264/0x3d0
    dax_bus_probe+0x140/0x1c8

  BUG: Kernel NULL pointer dereference on read at 0x00001400
    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
    memmap_init_zone_device+0x358/0x430

Without these diagnostics, the uninitialized metadata remains latent until
userspace accesses the device DAX range and triggers a later panic.

Mark the section non-HVO when reusing a PMD mapping so its state matches
the actual vmemmap layout and core ZONE_DEVICE code initializes all real
struct pages.

The Fixes target predates the section-based vmemmap optimization
infrastructure, so this patch cannot be applied directly to some older
kernels. Older kernels instead need to pass the vmemmap bounds to a
range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
a PMD leaf overlaps the range. This reuses the existing mapping normally
and makes core ZONE_DEVICE code initialize all real tail entries.

Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Chris Down and Lance Yang
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index f8217de00bff..6558fc74483f 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1229,7 +1229,16 @@ static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
 			return -ENOMEM;
 
 		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
+			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
+			struct mem_section *ms = __pfn_to_section(addr_pfn);
+
+			/*
+			 * Existing PMD mappings can cover the edges of a valid
+			 * HVO populate range. They are ordinary vmemmap mappings,
+			 * so the current section must not be treated as HVO-backed
+			 * when its struct pages are initialized later.
+			 */
+			section_set_compound_order(ms, 0);
 			next = pmd_addr_end(addr, end);
 			continue;
 		}
-- 
2.54.0

