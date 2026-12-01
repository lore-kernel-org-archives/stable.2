Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126025;
	b=RzFLoDmjEH44rVHFaCwszMM1FwgUmpbqmC7g875Ju2g9etaWddwWtHD9h2UL8DcezdFx
	 V5ZwZ2q9OWQGVAAM+gpQ3vAdHbfilFa+igUVSa8lE/lZ4MGZIZwAX2KxEAVhb259Viddh
	 txI8tmPD8COJ+omint6eqor1FID/rm4HbkT+o4z/pC8MFgI3wnZrYq5ymKvqmQokLXw3Z
	 YyLClud6SyGHQXN72O52LvH+V9hue97DF3Xk5aFv6Yc+ofsA+59cnnC5C7Ej2xJUlfhew
	 Jr35YFLAUKDUPZwRDpB+8MwFbu2VDAXXnLYEBHqp4b4bMo2wVt44Rew4uruXEsLWrIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
	b=jhYPa2W54pXljYjYKPSvbiOgFyueVKJOy8isDkoyu/Ar3qsHCSpIk0P8aUukDsJ0VPDU
	 AafrMV2xAfl3/EW5/Eyu97Xiz1t8+Ji7FLY52WMcnRyFf8MMOv8hfvGkbvcasH1Sjsbu9
	 i6/PAAD16vuCsA0mk8vb1HROgsN7Dp9Xjp9m8McCQ0BKQ4a8n2J1FngJH3Pij7o6+OB25
	 dii2tMLg5DC/7P07u78NRRMdEiVipJXMb1njNURUn/CtRSqHVCfDZJ3JDnYURicypxc2i
	 GbA8Fawl4ngCwWgjFmUS13lLvMwSXnRqN/hZNjhB9vPIOL1BUz+YdlVMUKVVaxGJP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBBT6Jn1;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6225606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6225606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBBT6Jn1
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso83527645e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126023; x=1796730823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
        b=rBBT6Jn1S7R53A+3kOZRN62aSSlth1BecuuU+BCFxeadUU/C6M0G0dAyJm5C3WtqAl
         GUYkrT+rXKt2zF6cxNea8E4SrL4KhnKuNM836uyXZmImR4VvpZyO9fdNha4guta7+G5U
         sLHPyho2MARFEgAxY7D6hZ5/+CWlqufF0k3OSaoQv6qXXS4F0TFcn7QwzkyHJSZjM8xN
         AY/iz+8f0pT/LHrsfoBsiUSUqpxR4UV+Q7uwbKwx4HE37WwDtue1wmQ+jznvfXVwAQRM
         YdrerGa7eJqiUnt7AjeQDpvJRJlwT8bPox9Kv7KojP/izlt48COZWI8QwMpwsRnrwnHs
         sfbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126023; x=1796730823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/mQszcsScWe1VAB1dOzq06IF2cleGbNvSwDxHXK3E4=;
        b=SnkDXgwWcjmJ9brPwVa7g4IbShHUks45wGiZFk3vTTwkUDY+iBRlYjaStw2kiVRk/i
         qKJn/t0YvY6ujhGsefuSUMhkio7TG1glV6p+RU0c1kxZoWNH1wvSblMc1kcmS7/ikbFD
         i5Z/JIy5QCXk/KHqRoE/pM2G9GqcRdmI4YnBfX1UBBaP7ClnoFBQNGz4zarHngNYSgpC
         KSdRIyCga1FNHYwN5BzbKBVBLXrAJt8xsgykzhSOuQ9ksDNeoP7nGhCnvdx5/CsJ7TUL
         8e5UMCy23+KM9Hl+wwTMNc17qOUdHtRMjcAGKsdysC5S/7vY5r6FVMU6P+2RDCC+nc3g
         5CAA==
X-Forwarded-Encrypted: i=1; AL+hErFPe/TiMPN/tGYuHSP4O0lNuKSHi6Zgpx8Jgesl6ZEXUGdvEw8VomLhcLDwVNoZzMV+Zg9OM3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EXaDXcemkRQ/s3y4cNoBKiELt/iKun8VyGJ6/SiGqpPQdirtS
	BREZZbywjIx2RR3Fs9vu6r/9YZC1u7P/Pcb9/8FTDDFYV0mMURXn1JGM
X-Gm-Gg: AZFdTZfryN+GvkiMO/dFvBUAwRrMr4h1zVRss1zBEAv7aH1iKLPrXRUQSui5tPzuwHr
	nTFk9Y7M4fL1y/OG4GWkxtaWIQeGvuDdzozh7aB/dZI2fdXz06RmNdm3Od8SwPdNBhZ/rNb+T7w
	+5pywM7DNxclMhQw/MfdY+OE8wkx2vt4LrCLQ5q2uGQE7FX/Y8qyxhjIbbAxPJcSe5wcxTO3vpI
	Le//WIA6jjkp/Ai2fKYPls1ArpewGZr+tGvsok2LutS/O/p/m5fV4LAV39dKHq50UAOOakQO4Dj
	IPW5Z5QT+woWKIb9Zr8niU53fRtuaXpbBzQ9iGO/Fwqpl9zKSXy2BTVlCQtbM/VgyM8Q30LARgs
	jmfXDEeGEz/NVQhqUUtiB/UyytLyF/6B4TuTueBXXuS3TIxh9NecO28ovNivcc88XUba+anJJMD
	RomwKKndmdaZghJxIMH5inr2H7fmHckbwvAWH0445J46knqbLMGiDxuTX4B5inSyivS6fBEFqD+
	apg9aVhQpJockryzvD+DBwiWZ1/xO1hFsU0HOgKkDL+MB5GpKw1vUJjf3Y7/O9FwgIE3otULRxy
	d6NyrPFBS4mQBixC6qDjTTcJcMEC/e+ex0GKTntij/+G2iwBi/91oHeZYunj6p+vRgE=
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bb8881fbd2mr736303325e9.28.1796126023044;
        Tue, 01 Dec 2026 03:53:43 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:42 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Kiryl Shutsemau <kas@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
Date: Tue,  1 Dec 2026 12:53:20 +0100
Message-ID: <20261201115332.88194-3-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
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

try_collapse_pte_mapped_thp() calls set_huge_pmd() with the folio
locked. When there is no PMD table, set_huge_pmd() allocates the
missing p4d/pud/pmd tables there.

Allocating with __GFP_FS while holding a folio lock can deadlock in
reclaim, so allocate these page tables in a NOFS scope.

Fixes: f8a01513f574 ("mm/khugepaged: do not fail collapse_pte_mapped_thp() on SCAN_PMD_NULL")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
---
Changes in v3:
- rename nofs_flags to flags, one-line comment (Lorenzo)
- drop the memcg v1 example from the changelog (Lorenzo)

Changes in v2:
- allocate in a NOFS scope instead of before locking the folio (David)
- the deposit table is handled in do_set_pmd() now
- new subject, was "mm/khugepaged: allocate page tables before locking
  the folio"

v2: https://lore.kernel.org/20261127091344.113688-3-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-2-azpijr@gmail.com

 mm/khugepaged.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e8..d7fd5e471783 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1839,14 +1839,15 @@ static enum scan_result set_huge_pmd(struct vm_area_struct *vma, unsigned long a
 	mmap_assert_locked(vma->vm_mm);
 
 	if (!pmdp) {
+		unsigned int flags;
+
+		/* Folio is locked, so avoid deadlock against concurrent reclaim */
+		flags = memalloc_nofs_save();
 		pgdp = pgd_offset(mm, addr);
 		p4dp = p4d_alloc(mm, pgdp, addr);
-		if (!p4dp)
-			return SCAN_FAIL;
-		pudp = pud_alloc(mm, p4dp, addr);
-		if (!pudp)
-			return SCAN_FAIL;
-		pmdp = pmd_alloc(mm, pudp, addr);
+		pudp = p4dp ? pud_alloc(mm, p4dp, addr) : NULL;
+		pmdp = pudp ? pmd_alloc(mm, pudp, addr) : NULL;
+		memalloc_nofs_restore(flags);
 		if (!pmdp)
 			return SCAN_FAIL;
 	}
-- 
2.56.1

