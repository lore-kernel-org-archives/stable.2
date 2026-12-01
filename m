Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126291;
	b=HU61dCwderyoGSAsE7tbfNPg+3E1DKSH9zPgefTpIDzkrzDSZSbYtgObKJm0kFbpHQaa
	 Q2BpfjFJcWB4Demwvi9PaKUG2uSUtKanpY92CZCNRu1V8x1vlgmiXkQXRKSaaSAx+A4Gs
	 FCqT+5G5v0/N7j3noiwJv13LuK6l0ckjSzDTiivPjsV7dGigDBOhmMQypb95P5F5D6iuA
	 fDemtha15gkgJdkh+12WIZCaN+D9OI1g0oQW0HgmgCq1j4LZHJbo75GnNzR8Lvhc6Fe/N
	 xzyxw9RHS8lTlj9rG24VNfJ5h5zG10HW6h4cxPlKyXA7n/DnBHFoRARS7MM46EEGY0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
	b=XBxC0JR6EmGSpOEcc6MtuwjiQdPZaq0zwqw3K6m6rCe85RpcC1GDZehyZALQXYcNQ5yC
	 P/6PFBd0WT25ZiBE3atmDDjl6DIejABeo95BFI4O0OWnXKxazhoo0XWGAivM9tF8rswA8
	 b7yHcnHEevlZNELfMUWP20vC8qqN7G3cGELpCDwD+5ywRnSgi7zZ5l7c6VA8IrayD6QfA
	 DpWbQbpbnGYRGhxGaBFkFmyDum7oJ2Qv1T3sH29EUCzhrxuJihlIDH/qccrvZra/v84GD
	 xs7GT85CYiIlkafXy6hmDtehVB7pieZ3e7jA1UKfi6B5VDAtNzHyHB2qeKE2AWgnCMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WAB0jN1b;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB34606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WAB0jN1b
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04e3bf46dso87258875ad.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126290; x=1796731090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
        b=WAB0jN1bb9qVSqxPym8LLMIzuCqvmVdCEj9QCWqiecget7dKHA3MxhieKoUraqcxrK
         5OWup+zYk0rPv7FHefR5u3se48IIxOAa6GisG6mw6VRoOG48qH1jXx6OQKIn5q6fhVif
         G0hKHuIE+lWMMRKb/2t7cTE+6aKFHzuAHo5NNyl8GiEFYEzFe9A5Nyp7RM5EYy7zE3MS
         EvhSBH36mhXegEUVUVQTqTNpdGHZwSkxM5bAs9pETMfjHT+6jbVMJ+of8kOODWiShn9B
         87N8LUSLTZ/GMCghSdVqeDA18LzPhgg5srWR8cCBPp38I2d2F+/cyg5sv+EZgCuLLkRh
         SUow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126290; x=1796731090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGh6XfQH3RIM4kgvUyyCK061C+QNSDm3+cUhFnAcXIw=;
        b=N9nxXUSqxfz+Mu+xI4H60OaNtOIxl+ST5GFQTANuvRPOhHf0k7fx9B9jtkOKe3sJGj
         h78ZKnkDrUigNiwe78FpzbxG2BMcNilm4dwzNt7WRee2A32lLV0E9CawffBlj4A1nXvl
         i+e1VOMJJ3bbixOKpqI/D+lh+naylIAkNlb7KefeMhkHTU6OrgXS4kkCre/smQGoB+6V
         3X0GwYbIyW2e/9WK9jwctD7MQtXsv55DnglX/uuSy6MMFDp6g4YJJLSDgY8B8SGE9mqV
         9783YxF7ClyWY6kftJYrFUhm4FQTGY00qjV390Tl337hAQDxjzbwASD+PB+HUEowkRf8
         i8Bg==
X-Forwarded-Encrypted: i=1; AL+hErE26rgWKLg/Zkv8j/6KBKPBsIhT55eV6pAtteaV1k7EAxNlPuok1+QL5S+i31ypWVRS1a3t0Q0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+40TvCb5/UXDdRdBAnvGVvXUW6w8mA5v+7RiWJzHJBUq8XSOfm
	OadA9DQUKm1umMQiBz7IoLeu9JnTsPYLt+U3281028rJIYcUrYNPMsxUUa6qt9BMlww=
X-Gm-Gg: AZFdTZc9P8NKWHUsmncMfWaR8S3Foe3jKmgMXczcevwKkvyIYFdzk6P2o35VG3n+T4Q
	qD/z8nADO2ShNoxyYwFGOrO726uxngJEgfHBTJHT2SjdQoe69QuDF0h+u02pkuunYsSanv5+y6l
	EHr2Dk9+5sCGjlMj/mg1LISakDxJSnWiuFVMbu2vhX4sj96rQpUKkuR24Vfw2K1jjNZl1ntRc4A
	gOOqW/cj3YiQUkxWrz6r4F/wj5Sosfyj9uSKWmZ2bCOz82vc4Vzh/1Im/dAltqVVfhtGXo9oZ81
	fhJEFJeavLDsxzybaeInXaiavBjr500IVTixfPvyzZ96H0M0rjPaKm6KJ9NRYhMTVj96jXKA1HJ
	e0oR4b173E/oaEARq6SXd3YE8hfOmWL7JAuK9mFwXBzBbx2ElIn/tqDIhf053QqbJr7DpxhU3jp
	QhMXc4SwyB40e4QpFYNsLxFwkASzVX1vVXOv2Yxfkj5jbJY5XFQgqYp74uWf6UtKEgHY8eRncop
	6Nqkjxt+ExNr0Q7QdSNcGfC9dzu0ci3KrFqI3NjbArfTcgmYqnkNo8dHhFvXmCwnQng48FZ5t0v
	lizoiHmVaM98KmbbtJBJGIIb2EA02j7wHRBuUUcudOOfZSi4vx0=
X-Received: by 2002:a17:903:41cd:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f03f239407mr375891885ad.44.1796126290122;
        Tue, 01 Dec 2026 03:58:10 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:09 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH 5/7] powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Tue,  1 Dec 2026 19:56:49 +0800
Message-ID: <20261201115651.3400202-6-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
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
---
 arch/powerpc/mm/book3s64/radix_pgtable.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/mm/book3s64/radix_pgtable.c b/arch/powerpc/mm/book3s64/radix_pgtable.c
index 63f369d296b4..23deabb53e09 100644
--- a/arch/powerpc/mm/book3s64/radix_pgtable.c
+++ b/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1255,7 +1255,16 @@ static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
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

