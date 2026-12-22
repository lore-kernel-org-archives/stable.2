Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970801;
	b=wv97ZSUYrSEOuZ+ARha84dLqWvRNwz3Az3f0hxy1o4g8qrPUOGlhFodq3eBw0yeL6E4k
	 Txx+aMtozo6FUsGRRkmIg3lVutUozM2F8cRtPPT+RSJldV/KHEWRTxT1mX0kJIrcRn5m1
	 fOygogeZRIANoAsGtPa0i+JYV+eBtNdNO0MfRa73uwh2NfvPKZfw3+ID0OAdY3sZgUYQB
	 wWhbd1VH6uJ6qmA7nKcuUt67ESYYXNPPJIbuRGyv85bBrBYv++H5kvRv9RFJDtP5s43y/
	 1AfGXX5+bBKt+wIoo3BG4Y7KIolBS+lc5QkvrBs93ZrGTdflSQ2mxcNVX06QQf3QrRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vJvJ4OIFDDE3UKn2eCgCN5s30r2MPJCofHWwEiMPRMQ=;
	b=rSYmQLuW/zqdofry6x4wjogdE19uiEQCPw+dNSW4M5xeoM9azqran30JBzn85ULjti2U
	 vgRmayW9v6kEAjzVatnL3fTyavFQEEVuIgfvGDWJeGep4t96tXdVSrZpZWJVj3KkoEamJ
	 tKpEIS0I6mw9Z5VoEM4rEz/6srcly2lprBQzqkJUlNGllhV/m0yDG0NaWMGEsA9Fik5y3
	 QDKUUIxxhGIOIkWQnoW82O6Nz2qPefK6UiEkqkJHwhfv2Cjlio+Im1jrgRcgbkwIUzBPQ
	 4gCrH1kfxO7i3XqOG10/GPsXlTCvEZihfE7FIdY3EhVKioPA8zwjUCWRoihR/ipPr/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2fLPKJR;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0518606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0518606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2fLPKJR
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8dd58ed59so11434617b3.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970799; x=1798575599; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJvJ4OIFDDE3UKn2eCgCN5s30r2MPJCofHWwEiMPRMQ=;
        b=z2fLPKJRLFktBnNYS0kGxGCNWFm8sOUlz473qvKMlVRGmC56ENRb7iFlgW+2Gu6Gz2
         Rtz1q/Eo4bCWwxx3QqF47oroSZYWwLPwlLHCRcIV+gpVTUVjjrlK+pnyPImWJFJbf/Z+
         tEzSE69J1gcf3Zr5zN1PR7c9KzQsFdOy8FDaRrhgVNFHcK4W64Kf/GHnkglOMIL83vdf
         WlDQjN+iZIjQQm9P70CPrs7mP85tkNuektesblgnppXJr4dztcLNkxQwXtOGoNYCIv3a
         1zWQVnZFMRb0ZlUrDR9uYqjtGvfrjcHNC7x2A023jC8MjYdjygEPwJ+uLJXVsEJ2cx5h
         +9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970799; x=1798575599;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJvJ4OIFDDE3UKn2eCgCN5s30r2MPJCofHWwEiMPRMQ=;
        b=vCBFvaCZeRgQHXC4VTgaO8/6ATtOippyN0AXSZtpeVAhriUuaaSI+pJVsN/6Mf35Ca
         w+1n6z9RIfdQBrl+oz0jPmkyRf5R7L7e+Q9wThhzzeoY1WMc9PQyMBgxxCT0KGaiwPNn
         0S8kzNUi3gX06yYpnJhIbSdtxjDMvgATdjot7drkegkezlUi/vNJ4r3TV3AnnbPDwtWZ
         jkvsUkz/oFCIjHX42V6xr21I/C6qLcohBVWp4Ex9yIDBSBi5NKv+7K2Hnx9okmMe7xm8
         nr06h0QZFIBOgEmDHC8r2U6zeiNVXFQfpE8XWkFOeDpzOggearq7NM0UjwSrd5X6m4xp
         eI8Q==
X-Forwarded-Encrypted: i=1; AL+hErFhlKrQZWx/WOF44W0tndqvxTbu51iJ8GZxygRbXJQFhSw/ryDn6nRtcCXvIK/QcxovMu1nsZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTtlopx4Xv2AbEPFTqL5JkGJjTRx1HnYl31NW4zeISEFfVkJ6N
	L83pQ+zLhuBa4+gTD4lC9M7Gj3rYIWNy5+mUDFvyd1M73ID4rvzVk+Cm
X-Gm-Gg: AZFdTZfSrfvq2w3GRbSHgqGq5+vtPayinqPipnyZdNjV/GL8o+FdN9qgPz1bmr3RYFj
	MK94cd/g2GObUKGLG9o5EZqrK3BGXsEvGPZVIKWEXjrOUGfHfEEDHKbsQGzL6fa3FAF11c7M4o9
	mqyAQdfvLiE7VZiLGA5ZwR92BqGQjwM48ICtWHyDH+KOsh2dtipLJcYnWWiTvthcTfSOpMmGk9K
	V/WC4O6ZIc6NUg2fBCgP3C9bt2trwJTFKroHS/LO4RbroIgOd5my0ntg2jhNvBNaUV5sA9LV3th
	ZOKPhB3R4ecsSQXAWVeNMU2SryJZ0aJ+jGohJrSnbLnu0EQtYwUg0lv2BqzejpP3EpeVSDx65W4
	BKQtd/JqBgVNX+iUc00b/w/PIqanp80U4WpdZmDE4SL82tgan9lLjyuyDtE8o2GbJ2T5u8EiJvj
	9ZIaPoj+MGobGkm+9Frv5zDzMiw24EJgGaQEUW4IzOLtboc05dkkdu0N0QaEV1wECujZK0ujznZ
	m1jnB7FXOs4JmmNcKLnB1thAdEgAMkxkhuhgo9vbJWrmNdFKqdiLlJjuqEm/RZ1BW4G9UeXlI7p
	aEwGFKf/9ef1GNA52PGqYuQAl6oW8d1O53zQOzVQ5XDZ7UcHglNkSf8gdDRj2Q0hkiGxxMoTe8T
	74iugnkIH4fmjbOfKxS86vcEfabnFh1tRuH1TktKOYjvn26KvZsL6SZFCapv4yV9kA+1sj/IKCT
	90rbNr8yqy
X-Received: by 2002:a05:690c:785:b0:8b9:450:b621 with SMTP id 00721157ae682-8b9193ac757mr8912017b3.96.1797970799256;
        Tue, 22 Dec 2026 12:19:59 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d9418392sm4501956d50.3.2026.12.22.12.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:19:58 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:19:57 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:52 -0500
Subject: [PATCH 2/7] parisc: sba_iommu: fix mappings of more than
 BITS_PER_LONG IOVA pages
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-b4-parisc-sba-iommu-v1-2-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4963; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=BrWbaac+l3HYtibFxZ8tlipXEX3ZtCj2Vw2JmUbImQA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bqd73Uvk/h25Ivjj7RsTuEoy7pXti6yv2aFoLie6w
 /PjtZfbOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU/3Nm+F/0I4T0UzFduxNnUFzAsqZRU58OsG1c87cNwuDTp6K62f+x/Df54e3cu2
 SHaqrL7Z/esQSn3Cjc3Zk3lmTOTYmYomPt8TyAAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

sba_search_bitmap() and sba_free_range() handle a request as a mask
within one word of the resource bitmap, so they only work for up to
BITS_PER_LONG IOVA pages (256 KB with 4 KB IOVA pages). A larger
request computes RESMAP_MASK() with a negative shift count and marks at
most one word busy, while sba_map_phys() and sba_alloc() go on to write
PDIR entries for the whole range. The next allocation then reuses the
unmarked tail of the range and overwrites the PDIR entries of a mapping
that is still live.

TTM maps (or, when it uses dma_alloc_attrs(), allocates) each
high-order page of its pool as a single mapping, and radeon allocates
its 512 KB PCI GART table with dma_alloc_coherent(). On a C8000
(Pluto) with a Radeon 9100 on a Mercury rope, every 1 MB GTT buffer
that radeon test=1 allocates got an IOVA only 256 KB above the
previous one:

  PCI GART of 512M enabled (table at 0x000000004B240000).
  bind off=0x0      pages=1   dma=0x4b280000-0x4b281000
  bind off=0x1000   pages=256 dma=0x4b2c0000-0x4b3c0000
  bind off=0x101000 pages=256 dma=0x4b300000-0x4b400000
  bind off=0x201000 pages=256 dma=0x4b340000-0x4b440000

so the GART table, the fence page, the ring and the test buffers all
aliased each other, and after a dozen buffers the GPU read through a
PDIR entry that a later unmap had invalidated. The IOC logs an error on
the rope and the machine takes an HPMC.

Allocate such requests as whole words and free them a word at a time.
Align them to their size in words rounded up to a power of two: the
single PCOM purge in sba_mark_invalid() rounds its range up the same
way, so it then starts at the mapping and covers all of it.

Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/parisc/sba_iommu.c | 53 ++++++++++++++++++++++++++++++++++------------
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index cece5b4ecdef..b5c5394d7bed 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -28,6 +28,7 @@
 #include <linux/dma-map-ops.h>
 #include <linux/scatterlist.h>
 #include <linux/iommu-helper.h>
+#include <linux/log2.h>
 /*
  * The semantics of 64 register access on 32bit systems can't be guaranteed
  * by the C standard, we hope the _lo_hi() macros defining readq and writeq
@@ -357,20 +358,40 @@ sba_search_bitmap(struct ioc *ioc, struct device *dev,
 #endif
 
 	if (bits_wanted > (BITS_PER_LONG/2)) {
-		/* Search word at a time - no mask needed */
-		for(; res_ptr < res_end; ++res_ptr) {
+		/*
+		 * Search a word at a time - no mask needed.
+		 * A request for more than BITS_PER_LONG entries takes
+		 * several whole words, aligned to the next power of two
+		 * so that sba_mark_invalid() can purge it with one PCOM.
+		 */
+		unsigned long nwords = DIV_ROUND_UP(bits_wanted, BITS_PER_LONG);
+		unsigned long align = roundup_pow_of_two(nwords);
+		unsigned long idx, i;
+
+		idx = res_ptr - (unsigned long *)ioc->res_map;
+		res_ptr = (unsigned long *)ioc->res_map + ALIGN(idx, align);
+		for (; res_ptr + nwords <= res_end; res_ptr += align) {
 			tpide = ptr_to_pide(ioc, res_ptr, 0);
 			ret = iommu_is_span_boundary(tpide, bits_wanted,
 						     shift,
 						     boundary_size);
-			if ((*res_ptr == 0) && !ret) {
-				*res_ptr = RESMAP_MASK(bits_wanted);
-				pide = tpide;
-				break;
-			}
+			if (ret)
+				continue;
+			for (i = 0; i < nwords; i++)
+				if (res_ptr[i])
+					break;
+			if (i < nwords)
+				continue;
+
+			for (i = 0; i < nwords - 1; i++)
+				res_ptr[i] = ~0UL;
+			res_ptr[i] = RESMAP_MASK(bits_wanted -
+						 i * BITS_PER_LONG);
+			pide = tpide;
+			break;
 		}
 		/* point to the next word on next pass */
-		res_ptr++;
+		res_ptr += nwords;
 		ioc->res_bitshift = 0;
 	} else {
 		/*
@@ -498,18 +519,24 @@ sba_free_range(struct ioc *ioc, dma_addr_t iova, size_t size)
 	unsigned long *res_ptr = (unsigned long *) &((ioc)->res_map[ridx & ~RESMAP_IDX_MASK]);
 
 	int bits_not_wanted = size >> IOVP_SHIFT;
+	unsigned long m;
 
-	/* 3-bits "bit" address plus 2 (or 3) bits for "byte" == bit in word */
-	unsigned long m = RESMAP_MASK(bits_not_wanted) >> (pide & (BITS_PER_LONG - 1));
-
-	DBG_RES("%s( ,%x,%x) %x/%lx %x %p %lx\n",
+	DBG_RES("%s( ,%x,%x) %x %x %p %lx\n",
 		__func__, (uint) iova, size,
-		bits_not_wanted, m, pide, res_ptr, *res_ptr);
+		bits_not_wanted, pide, res_ptr, *res_ptr);
 
 #ifdef SBA_COLLECT_STATS
 	ioc->used_pages -= bits_not_wanted;
 #endif
 
+	/* ranges of more than BITS_PER_LONG entries start word-aligned */
+	while (bits_not_wanted > BITS_PER_LONG) {
+		*res_ptr++ = 0UL;
+		bits_not_wanted -= BITS_PER_LONG;
+	}
+
+	/* 3-bits "bit" address plus 2 (or 3) bits for "byte" == bit in word */
+	m = RESMAP_MASK(bits_not_wanted) >> (pide & (BITS_PER_LONG - 1));
 	*res_ptr &= ~m;
 }
 

-- 
2.56.1

