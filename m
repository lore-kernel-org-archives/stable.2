Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266535;
	b=sNt+BpR/tPJKiJrcYL3/fgXCNOITQCrQxomuhKIiV5IdTs7zZgrv1+bTJj54Z3zJunKf
	 yn+FV0J3Z3cO90DwrGZmQsdEswGtKWwnAWi45nuU6R54lupF6Op2MIxQU5fje4bkVG6E1
	 /hJYfQ8urMl4X+tf2XV8IQ2BTg36Ysoqw2vwbNL5JAC/cHjfE4cCBvS69yxJQM6a8uQO/
	 tjzGCNbBr3dgfrTGDot3jSf01hK1r2Ovj/+CHL15B4imyta/eNbEF+0BSD+6hUkx9Tc1S
	 myJvy+PX21WX9Z7hQqeDpZFiD42FQhNQQycH2Br95baDf5rAoji9OcGjA+epACThe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266535;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ojL8LSyHYx7n2q3bS/hbZOHQU+Dnk/48be9Qesur2YA=;
	b=DLDyRI+sNiVYJts/tKgTF6D2urWfUP2cd0DYhGfW4LrnV7DMx0omDSKi3pZHjlDs5z0G
	 qECy24C1Lcp+Wlfc2EnQdKK4QNMLAgmQcN02ht08PyS6XfNZU/fwGBZw+xzmAQIhmP2o7
	 MfhcbcaULTy38UxnbOGUUwc3rcs4s4AftP45qd8ivKwzEOTNsNANuKTv2C2ubfOsW7ICw
	 kPHFtyjq35WLJCsYUgGN5D+d2dtSYzlPn13jR2hUvhQ/KtkmAe5j6MuGcORa0tig/Pmuo
	 g0PjtgF4kApxTEv1DH25GMe+IadXEtZ1lWJJwjbfU6ZPuHnxJF9eXyYx6Xz/0u0r+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rNN209ra;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 516B9606A682;
	Mon, 14 Dec 2026 16:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516B9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rNN209ra
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F2D951758;
	Mon, 14 Dec 2026 08:42:11 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 20FCF3F628;
	Mon, 14 Dec 2026 08:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266534; bh=dBB7XLPTeGaBAz/IN4MzX46ZwvB0IgYJZX2MyjnbgxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=rNN209raOvBH+ZvBqPfnW+GQ86hhiiAjlGZBLFFLx38zKdRM8BG+1zpw+GKXSxJil
	 Sb3f4B8zU7RtQGwDav0+KeoFISjPIS7fMqzGHmGf0xaDjAJ4P+9IPfpqj5UJ9OsR+8
	 pGvKqG91hz9V8lc/phGdccsO+xH8zi0nFl/PzNoM=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v1 01/14] mm/migrate_device: flush the TLB before dropping the PTL to split a folio
Date: Mon, 14 Dec 2026 16:41:41 +0000
Message-ID: <20261214164156.176202-2-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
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

migrate_vma_collect_pmd() replaces present PTEs with migration entries
and batches the TLB flush across the PTEs it collects. Normally it
flushes before releasing the page-table lock. If the walk encounters a
large folio, however, it drops the lock to split that folio while a
flush for earlier PTEs can still be outstanding.

A concurrent zap can clear one of those migration entries without
waiting for the locked source folio. Since the entry is non-present,
clearing it does not itself require a TLB flush. A subsequent fault can
then map a different page at the same address while another CPU can
still read from the old page through its cached translation. This
effectively breaks coherency and applies to at least x86 and arm64,
(presumably all architectures are affected). Additionally, on arm64,
installing the new mapping can also violate the architecture's
break-before-make requirements.

Flush the collected range under the PTL before dropping it in either
split path, as the normal exit already does. This ensures that a zap
taking the same lock can remove a migration entry only after the old
translation has been invalidated. On retry, start a new batch at the
address of the folio that required splitting.

CPU 0 (device migration)   CPU 1 (same mm)          CPU 2 (same mm)
========================   ======================   ====================
                                                    VA -> A cached
migrate_vma_collect_pmd()
  Replace PTE for A with
  a migration entry.
  Drop PTL to split a
  later folio. TLB flush
  for VA still pending.
                           madvise(MADV_DONTNEED)
                             zap_nonpresent_ptes()
                             Clear migration entry.
                           Subsequent access faults:
                             do_anonymous_page()
                             Map VA -> B.
                                                    Load VA using stale
                                                    translation VA -> A.
  Flush collected range.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/migrate_device.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index c2c5dbe603d8..dd03f6a6f667 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -256,18 +256,16 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 
 		if (ret == -EAGAIN)
 			goto again;
-		if (ret == 0) {
-			if (unmapped)
-				flush_tlb_range(walk->vma, start, end);
+		if (ret == 0)
 			return 0;
-		}
 	}
 
-	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);
+	ptep = pte_offset_map_lock(mm, pmdp, addr, &ptl);
 	if (!ptep)
 		goto again;
 	lazy_mmu_mode_enable();
-	ptep += (addr - start) / PAGE_SIZE;
+	start = addr;
+	unmapped = 0;
 
 	for (; addr < end; addr += PAGE_SIZE, ptep++) {
 		struct dev_pagemap *pgmap;
@@ -312,16 +310,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 				if (folio != fault_folio)
 					folio_get(folio);
 				lazy_mmu_mode_disable();
+				/* A zap and refault can replace our entries after unlock. */
+				if (unmapped)
+					flush_tlb_range(vma, start, addr);
 				pte_unmap_unlock(ptep, ptl);
 				ret = migrate_vma_split_folio(folio,
 							  migrate->fault_page);
 
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
+				if (ret)
 					return migrate_vma_collect_skip(addr, end, walk);
-				}
 
 				goto again;
 			}
@@ -361,16 +358,15 @@ static int migrate_vma_collect_pmd(pmd_t *pmdp,
 				if (folio != fault_folio)
 					folio_get(folio);
 				lazy_mmu_mode_disable();
+				/* A zap and refault can replace our entries after unlock. */
+				if (unmapped)
+					flush_tlb_range(vma, start, addr);
 				pte_unmap_unlock(ptep, ptl);
 				ret = migrate_vma_split_folio(folio,
 							  migrate->fault_page);
 
-				if (ret) {
-					if (unmapped)
-						flush_tlb_range(walk->vma, start, end);
-
+				if (ret)
 					return migrate_vma_collect_skip(addr, end, walk);
-				}
 
 				goto again;
 			}
-- 
2.43.0

