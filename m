Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266566;
	b=aJ2xTMLgMTv8O8UQBV8JIBRESLOCHHv8E5PV4AtaTJ39KNn9MIhs4iBh4C6zzjRe/38b
	 YGwtZcN5Xs97p8el6cg9pOBzbzSvdJAFBJ5kHiaxRln3fsUv8gYDrpP5Q/IPsler6bhPc
	 NKezSY5M/BRNu0f/Yrpy1VbGpqrkdG7gtet11NjFCo1JRZFGYQmo/tMJOmrkqMYnJ76bS
	 v3NPVw/XQdzLflYXvww1Jm4LqCmp2E3j4C/UFAY3ylp5j1ANppqW9aHKk24hvEx3hjY/+
	 lKdk3gg7BDGYLGK0ti9kHazniWRm4S5cUShMa406dd86A4kfa1uwyMPfLXr7OWOu8Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266566;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3YjIhtrpyvIepmtY1ZupNx2W94EUENnR88t3rOYdcLc=;
	b=BTEVuiUfg61RrUCESPaBGZvQsC2dw/Kz6M98pR5HCBjALY700aKltF1sS4hpzJ45y5vv
	 IBupnwJxUUVG+9zM1LAuWmrQLtc3ucV2bRalveB9Kc/fPrssc9kB1ZP5oBpT8QyryFJ58
	 SeD9m9QraOB6iWcgfpw58HGlfNxdX/EKqGJqCF/frR20pPpVUEfK90m/ZyQG74kn3odZa
	 3r/Gztt6HDR03mSKBikg8Tmt3K/NZesj/NPTmybCtM7L1ebJNBtvcUNfjqgYXzKa3MzCi
	 CgOzeq+gCoMcMeYH+WQlFUOOs+v3Ptp/XPpmY1zQBApyvluPsvKM4KkHqf4HPcQiLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="PScf/1ad";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65564606A6AB;
	Mon, 14 Dec 2026 16:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65564606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PScf/1ad
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 10452143D;
	Mon, 14 Dec 2026 08:42:43 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3739F3F8C6;
	Mon, 14 Dec 2026 08:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266565; bh=5oLB5tB1FW5dJz5b4UYOrwVUEKRsfMhlufAX6/MWf9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PScf/1adpclmHDZiQQ7vfnTWVEGGK0N+k9a/7hcB0uh8jpPmL5Fn4BuopG0TcqRhr
	 6R4d02wcC6jJG9LVI2Ve1iujQMeItmNb0PNsTBKflHg7MnE36GY5vWUcaz0AJcavp3
	 ERuLnpyRsL8iKQGHCIrtnhoe3CDy/NrHlV4kL3Jw=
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
Subject: [PATCH v1 12/14] arm64/mm: Preserve contiguous PTE layout across protection changes
Date: Mon, 14 Dec 2026 16:41:52 +0000
Message-ID: <20261214164156.176202-13-ryan.roberts@arm.com>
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

Using set_ptes() to commit protection changes can alter the contiguous
layout before the old translations have been invalidated. This can fold
ordinary PTEs or split a contiguous block when a commit covers only part
of the range cleared at the start of the transaction.

A PROT_NONE transition can also lose track of the old layout. For
example, on a system with 4K pages and without BBML3, marking a 64KB
contiguous block PROT_NONE for NUMA hinting drops PTE_CONT. If a hint
fault takes the no-migration path before the queued TLBI completes, the
first single-PTE restore skips the unfold and can install a valid 4K PTE
while another CPU still holds the old 64K translation.

Solve these issues by preserving PTE_CONT for whole blocks, including
present-invalid blocks, and teach the contpte helpers to recognize those
blocks. On systems without BBML3, invalidate partial commit edges when
they may split a block that the clear covered in full. A later
single-PTE update of a PROT_NONE block now unfolds it before publishing
the new PTE.

Fixes: 7efa1cd5f89b5 ("arm64: add batched versions of ptep_modify_prot_start/commit")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/arm64/include/asm/pgtable.h | 28 +++++++++++++++++--------
 arch/arm64/mm/contpte.c          | 13 ++++++------
 arch/arm64/mm/mmu.c              | 36 +++++++++++++++++++++++++++++++-
 3 files changed, 61 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index a7bced9b9b8f..c3f4cf827295 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -182,6 +182,12 @@ static __always_inline bool pte_present(pte_t pte)
  * Returns true if the pte is valid and has the contiguous bit set.
  */
 #define pte_valid_cont(pte)	(pte_valid(pte) && pte_cont(pte))
+
+/*
+ * Returns true if the pte is present (including present-invalid) and has the
+ * contiguous bit set.
+ */
+#define pte_present_cont(pte)	(pte_present(pte) && pte_cont(pte))
 /*
  * Could the pte be present in the TLB? We must check mm_tlb_flush_pending
  * so that we don't erroneously return false for pages that have been
@@ -1574,9 +1580,6 @@ extern void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long ad
  * The contpte APIs are used to transparently manage the contiguous bit in ptes
  * where it is possible and makes sense to do so. The PTE_CONT bit is considered
  * a private implementation detail of the public ptep API (see below).
- * Single-PTE transparent contpte helpers use pte_valid_cont() to identify
- * grouped PTEs; explicit contiguous-encoding users such as hugetlb manage
- * their entries separately.
  */
 extern void __contpte_try_fold(struct mm_struct *mm, unsigned long addr,
 				pte_t *ptep, pte_t pte);
@@ -1613,6 +1616,8 @@ static __always_inline void contpte_try_fold(struct mm_struct *mm,
 	 * code mostly modifies ranges from low to high, so this is the likely
 	 * the last modification in the contig range, so a good time to fold.
 	 * We can't fold special mappings, because there is no associated folio.
+	 * The pte_valid() check excludes present-invalid ptes; don't fold those
+	 * to avoid the extra tlb flushes.
 	 */
 
 	const unsigned long contmask = CONT_PTES - 1;
@@ -1630,14 +1635,14 @@ static __always_inline void contpte_try_fold(struct mm_struct *mm,
 static __always_inline void contpte_try_unfold(struct mm_struct *mm,
 				unsigned long addr, pte_t *ptep, pte_t pte)
 {
-	if (unlikely(pte_valid_cont(pte)))
+	if (unlikely(pte_present_cont(pte)))
 		__contpte_try_unfold(mm, addr, ptep, pte);
 }
 
 #define pte_batch_hint pte_batch_hint
 static inline unsigned int pte_batch_hint(pte_t *ptep, pte_t pte)
 {
-	if (!pte_valid_cont(pte))
+	if (!pte_present_cont(pte))
 		return 1;
 
 	return CONT_PTES - (((unsigned long)ptep >> 3) & (CONT_PTES - 1));
@@ -1666,6 +1671,10 @@ static inline pte_t ptep_get(pte_t *ptep)
 {
 	pte_t pte = __ptep_get(ptep);
 
+	/*
+	 * For the PROT_NONE (present-invalid) case, HW cannot update the
+	 * access/dirty bits, so no need to gather.
+	 */
 	if (likely(!pte_valid_cont(pte)))
 		return pte;
 
@@ -1677,6 +1686,7 @@ static inline pte_t ptep_get_lockless(pte_t *ptep)
 {
 	pte_t pte = __ptep_get(ptep);
 
+	/* See comment in ptep_get(). */
 	if (likely(!pte_valid_cont(pte)))
 		return pte;
 
@@ -1694,7 +1704,7 @@ static inline void set_pte(pte_t *ptep, pte_t pte)
 	 */
 	pte_t orig_pte = __ptep_get(ptep);
 
-	WARN_ON_ONCE(pte_valid_cont(orig_pte));
+	WARN_ON_ONCE(pte_present_cont(orig_pte));
 	__set_pte(ptep, pte_mknoncont(pte));
 }
 
@@ -1717,7 +1727,7 @@ static __always_inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 static __always_inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
 				pte_t *ptep, pte_t pte, unsigned int nr)
 {
-	if (pte_valid_cont(pte))
+	if (pte_present_cont(pte))
 		contpte_set_ptes(mm, addr, ptep, pte, nr);
 	else
 		__set_ptes(mm, addr, ptep, pte, nr);
@@ -1818,7 +1828,7 @@ static inline bool ptep_clear_flush_young(struct vm_area_struct *vma,
 {
 	pte_t orig_pte = __ptep_get(ptep);
 
-	if (likely(!pte_valid_cont(orig_pte)))
+	if (likely(!pte_present_cont(orig_pte)))
 		return __ptep_clear_flush_young(vma, addr, ptep);
 
 	return contpte_clear_flush_young_ptes(vma, addr, ptep, 1);
@@ -1874,7 +1884,7 @@ static inline int ptep_set_access_flags(struct vm_area_struct *vma,
 
 	entry = pte_mknoncont(entry);
 
-	if (likely(!pte_valid_cont(orig_pte)))
+	if (likely(!pte_present_cont(orig_pte)))
 		return __ptep_set_access_flags(vma, addr, ptep, entry, dirty);
 
 	return contpte_ptep_set_access_flags(vma, addr, ptep, entry, dirty);
diff --git a/arch/arm64/mm/contpte.c b/arch/arm64/mm/contpte.c
index a00a724c63a0..fc5ee8c0dd04 100644
--- a/arch/arm64/mm/contpte.c
+++ b/arch/arm64/mm/contpte.c
@@ -456,12 +456,13 @@ void contpte_set_ptes(struct mm_struct *mm, unsigned long addr,
 	 * The set_ptes() spec guarantees that when nr > 1, the initial state of
 	 * all ptes is not-present. Therefore we never need to unfold or
 	 * otherwise invalidate a range before we set the new ptes.
-	 * contpte_set_ptes() should never be called for nr < 2.
+	 *
+	 * For present-invalid PTEs, preserve PTE_CONT for whole blocks so later
+	 * updates can invalidate any stale contiguous TLB entries. Create new
+	 * contiguous blocks only for valid PTEs.
 	 */
-	VM_WARN_ON(nr == 1);
-
-	if (!mm_is_user(mm) || !pte_valid(pte)) {
-		VM_WARN_ON_ONCE(!pte_valid(pte) && pte_cont(pte));
+	if (!mm_is_user(mm) || (!pte_valid(pte) && !pte_present_cont(pte))) {
+		VM_WARN_ON_ONCE(!pte_present(pte) && pte_cont(pte));
 		return __set_ptes(mm, addr, ptep, pte, nr);
 	}
 
@@ -514,7 +515,7 @@ pte_t contpte_get_and_clear_full_ptes(struct mm_struct *mm,
 	 */
 	if (first < ALIGN_DOWN(end, CONT_PTE_SIZE)) {
 		pte = __ptep_get(ptep + PFN_DOWN(first - addr));
-		cont = pte_valid_cont(pte);
+		cont = pte_present_cont(pte);
 	}
 
 	pte = __get_and_clear_full_ptes(mm, addr, ptep, nr, full);
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..e30c01edfc7f 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -2336,7 +2336,41 @@ void modify_prot_commit_ptes(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t *ptep, pte_t old_pte, pte_t pte,
 			     unsigned int nr)
 {
-	set_ptes(vma->vm_mm, addr, ptep, pte, nr);
+#ifdef CONFIG_ARM64_CONTPTE
+	VM_WARN_ON(pte_cont(old_pte) != pte_cont(pte));
+
+	if (pte_present_cont(old_pte)) {
+		unsigned long end = addr + nr * PAGE_SIZE;
+
+		/*
+		 * A commit can cover only part of the range cleared at start
+		 * and split a block that was cleared in full. Invalidate the
+		 * addresses which may be transitioning contpte -> !contpte
+		 * before installing their PTEs.
+		 */
+		if (!IS_ALIGNED(addr | end, CONT_PTE_SIZE) &&
+		    !system_supports_bbml3()) {
+			unsigned long head_end = ALIGN(addr, CONT_PTE_SIZE);
+			unsigned long tail_start = ALIGN_DOWN(end, CONT_PTE_SIZE);
+
+			if (addr < head_end)
+				__flush_tlb_range(vma, addr, min(head_end, end),
+						  PAGE_SIZE, 3, TLBF_NOWALKCACHE);
+
+			if (tail_start < end && tail_start >= head_end)
+				__flush_tlb_range(vma, tail_start, end,
+						  PAGE_SIZE, 3, TLBF_NOWALKCACHE);
+		}
+
+		contpte_set_ptes(vma->vm_mm, addr, ptep, pte, nr);
+	} else {
+		__set_ptes(vma->vm_mm, addr, ptep, pte, nr);
+		if (nr == 1)
+			contpte_try_fold(vma->vm_mm, addr, ptep, pte);
+	}
+#else
+	__set_ptes(vma->vm_mm, addr, ptep, pte, nr);
+#endif
 }
 
 void ptep_modify_prot_commit(struct vm_area_struct *vma, unsigned long addr, pte_t *ptep,
-- 
2.43.0

