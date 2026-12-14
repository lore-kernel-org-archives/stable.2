Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266564;
	b=TNxTTFUIwOdnC85gZ375wWRlR5y+ivAEfLPVbX61+fW5XyWsuCuxnh8IPKfVGpvEjQ/9
	 Q8hw1qhdMwk6u2U0OajvB1tcQ8RonGnKatouL7VFpDS/B30Ablx4Ffgoet9/iaCGgGHcX
	 Z/dDsWVVdgQiPR52b1bfdosLzov/Dn+DSaAcOCUcfrm1vgoRCgMvdPAByAB6XoXkGppUx
	 UqpzR2S458WEuglfqEeXvoNPBs6XXYc8anGSSuMjzsK1HYXUvfeL2V1UL4bjt2vbUvAt8
	 0FLKAskWeCJkZl3GutudFibVZolaM0WxYv4PkP7eEOj/jaAm1cswEMsSEKm+dBTC+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266564;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLsdT7FnRASmWRiu+PFF3kCA4LSa3A5RIoPWEqnx794=;
	b=HFQmAUeknDw0j1jKY4WLXtsKHU8PU0gWFi6LmwaNvv04wlbRBGckj3UztEo6vwzEcVR+
	 9d8oQgK9OEuYUcQFU+pUPokSdN9/HjM5WkjqOBV6IvuR22liJF+8k/X+6KTjDlS9lnvDJ
	 WaybQBIFx7SePSV6b3OikKE0a6R47Z6NM0XtFFws0vGPpUJwhlFoYqvIuOt7WrBg1ug41
	 iiq6hQRNlGvY7p9XMfR0uou3s0itKJI4wDvf0pntwb/fid3xPAqa+/QFIiqFrZ37KPs+6
	 RkZGfRlbaX/8Nj1a5W1e3vyFPSWi07S9gvxxeZzOeSVYb/pthw0CBJUolDGcHt0XB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Sg5MLhL0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87D10606A681;
	Mon, 14 Dec 2026 16:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D10606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Sg5MLhL0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 39B591758;
	Mon, 14 Dec 2026 08:42:40 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5F7693F628;
	Mon, 14 Dec 2026 08:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266562; bh=sim9CiESVIFodaa5VauJYk/eVngkZfnozSZF+G8NNuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sg5MLhL0+pud7jsEbpJS+L/dVAwZHGQca/6hhJ6OdNW8IlgQ23bL7cbrkMHkDeE9b
	 TVgVruK6a69Nk02cM9OjllVjJ5AuCgaz5HfFqqJb0DfBijU7BXyK0caZoV1q+KU8aZ
	 IeyTOE7LXVjGcSXVD/tgGjHhXMx6N7Xa4DlIlW60=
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
Subject: [PATCH v1 11/14] arm64/mm: Preserve contiguous PTE layout on reclaim rollback
Date: Mon, 14 Dec 2026 16:41:51 +0000
Message-ID: <20261214164156.176202-12-ryan.roberts@arm.com>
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

Reclaim can reinstall an aligned batch of ordinary PTEs as contiguous
PTEs without invalidating the old translations.

For example, on a system with 4K pages and without BBML3, a task caches
a 4K translation for one page of an aligned 64K lazyfree folio mapped
with ordinary PTEs. The system enters reclaim (either via vmscan or
MADV_PAGEOUT). try_to_unmap_one() clears all 16 PTEs, then rolls back
because the folio has an extra reference. set_ptes() reinstalls the
mapping as a contiguous block while the old 4K translation is still
cached. When the task resumes, a TLB miss on another page in the block
can fill a 64K translation that overlaps the cached 4K translation.

Preserve the old layout on rollback. After unfolding any partial edge
blocks, have the clear sample PTE_CONT from the first whole block, if
one exists. Restore whole contiguous blocks and write ordinary PTEs
directly for a batch with no contiguous blocks left. The restore can
then reuse any cached translations without an extra TLB invalidation.

Fixes: 354dffd29575c ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/include/asm/pgtable.h | 10 ++++++++++
 arch/arm64/mm/contpte.c          | 18 +++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 8bd036b379f1..a7bced9b9b8f 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1713,6 +1713,16 @@ static __always_inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 	}
 }
 
+#define restore_ptes restore_ptes
+static __always_inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
+				pte_t *ptep, pte_t pte, unsigned int nr)
+{
+	if (pte_valid_cont(pte))
+		contpte_set_ptes(mm, addr, ptep, pte, nr);
+	else
+		__set_ptes(mm, addr, ptep, pte, nr);
+}
+
 static inline void pte_clear(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep)
 {
diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index be78d8602e51..a00a724c63a0 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -501,8 +501,24 @@ pte_t contpte_get_and_clear_full_ptes(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep,
 				unsigned int nr, int full)
 {
+	unsigned long first = ALIGN(addr, CONT_PTE_SIZE);
+	unsigned long end = addr + nr * PAGE_SIZE;
+	bool cont = false;
+	pte_t pte;
+
 	contpte_try_unfold_partial(mm, addr, ptep, nr);
-	return __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
+
+	/*
+	 * Whole blocks in a restorable batch have the same PTE_CONT value.
+	 * Sample the first whole block to record the layout left by unfolding.
+	 */
+	if (first < ALIGN_DOWN(end, CONT_PTE_SIZE)) {
+		pte = __ptep_get(ptep + PFN_DOWN(first - addr));
+		cont = pte_valid_cont(pte);
+	}
+
+	pte = __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
+	return cont ? pte_mkcont(pte) : pte_mknoncont(pte);
 }
 EXPORT_SYMBOL_GPL(contpte_get_and_clear_full_ptes);
 
-- 
2.43.0

