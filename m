Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266544;
	b=wZR9iS3IWRmZdxh4ogtCOqAPOTG5K9eE+x4oCO19nxrk8i0MfdfYPd8/5qyCnBgVeTWc
	 paqpPmMMLcINFKiRzjgUCODDiJBUna6uoq19m/DbbNbK+fSQmSj1EyQgTGXI1/piEqn1G
	 0fzCQ055Wp1w5x/jfB25mXwHiYmq5INMiZ8RvEEU9aJWBe++yD+Q64fxvdOqqyNMKuT7r
	 NePDt89sNb1vEMC5W/HqXP7kMnYPT3Tb4jwaUwoIR8PKBv9ooXPuSuv2W6agMYy6eWaVP
	 4/jrSakiA6kBe2o3KyPIy9A6oSafOeKGpKkfy7fYa/v6aVxJpEJ8YEKdHtd4x5BYhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266544;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rD8bJ5XbVEShz0G9ObtSBk1K10tQ+AHOxDWFDZA1jJc=;
	b=3StiF7XFo6oIW4KOyiozmy9YswWepRdq4xlTIF+RgtjeS3yrYCh4iccsTmzDQZj1DmsL
	 Aa2m9dex676YuLzMaAJ7Cnk4XWk145+dD25opM5dWfvRtYa4rYN3hIW2VD4fb7ZW4InZb
	 sLBMDbFFA+EBRyJQ7IiCUk96nXmORe1cI2+OPfbVLsgJ+aetVGyRsQipMA+VWP7o5cqev
	 jyhzDSabL6EhJ05hXaBPNTfpoDuXdBdJQx8StEwj2wtiQpyNQ5GJsuyqJjsTaHsjrvZoJ
	 AIaQfpvXkg8JdxZmfH2ytq9E3L9jn5O0vaDWwQbBQaWvZhbohXEgp91acr/vJ5VY5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=amhIOjeB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB20360A2636;
	Mon, 14 Dec 2026 16:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB20360A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=amhIOjeB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 76A401758;
	Mon, 14 Dec 2026 08:42:20 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9EE743F628;
	Mon, 14 Dec 2026 08:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266543; bh=w6LaWodhvj1C7UHYdOY4pJAiJsTDw/6pELN6fz1rc3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=amhIOjeBP1v4nmVghI94DboO0lcIJ+DyiEtQkYUVveVsqJuws44kFW8QcpFT/qwNM
	 V7sCxVREjpMm7uoVPX7S2Lky/PANEP4JqsQumR4KKaYwe2GUs2r6F42RCwYlHxg93x
	 4QBP3R32HkYzKTVb5z6J1fiCx65a8UWDh+quToTE=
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
Subject: [PATCH v1 04/14] mm: synchronize pending TLB flushes before installing fault mappings
Date: Mon, 14 Dec 2026 16:41:44 +0000
Message-ID: <20261214164156.176202-5-ryan.roberts@arm.com>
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

Page-cache invalidation can clear a file PTE and drop the PTL before its
mmu_gather flushes. If the old folio is removed from the cache, a read
fault can install a different folio at the same address. The
pending-flush check for private write faults does not cover that read.

MADV_DONTNEED can likewise leave an empty slot with its old translation
still cached. An anonymous fault can fill it with a new folio or the
zero page. File faults, including fault-around, can fill several PTEs,
and both file and anonymous faults can install a huge PMD. The page and
PFN insertion helpers also serve fault handlers, including device DAX,
that can refill a cleared PTE, PMD or PUD.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Add sync_tlb_flush_for_bbm_range() for callers that have a VMA and know
the extent of the replacement. If the arch opts in, flush the extent if
the VMA has any pending tlb flushes.

Fixes: 58d0ba578bc3 ("arm64: TLB maintenance functionality")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 include/linux/mm_inline.h | 26 ++++++++++++++++++++++++++
 mm/huge_memory.c          |  4 ++++
 mm/memory.c               | 16 ++++++++++------
 3 files changed, 40 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 7009d24f7e1b..89b54b880f20 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -834,6 +834,9 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
  * architectures requiring break-before-make, flush the whole mm before setting
  * replacement ptes if the mm has a pending invalidation.
  *
+ * Prefer sync_tlb_flush_for_bbm_range() if the caller has the vma and knows
+ * the range.
+ *
  * Context: The caller must hold the page-table lock protecting the entries
  * until the replacement is installed.
  */
@@ -845,6 +848,29 @@ static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
 #endif
 }
 
+/**
+ * sync_tlb_flush_for_bbm_range() - Synchronize a range for break-before-make
+ * @vma: VMA containing the range.
+ * @start: First virtual address in the range.
+ * @size: Size of the range in bytes.
+ *
+ * A non-present page-table entry can still have a cached translation if the
+ * thread that cleared it dropped the page-table lock before flushing. On
+ * architectures requiring break-before-make, flush the range before setting
+ * replacement ptes if the vma has a pending invalidation.
+ *
+ * Context: The caller must hold the page-table lock protecting the entries
+ * until the replacement is installed.
+ */
+static inline void sync_tlb_flush_for_bbm_range(struct vm_area_struct *vma,
+						unsigned long start, unsigned long size)
+{
+#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+	if (unlikely(mm_tlb_flush_pending(vma->vm_mm)))
+		flush_tlb_range(vma, start, start + size);
+#endif
+}
+
 #ifdef CONFIG_MMU
 /*
  * Computes the pte marker to copy from the given source entry into dst_vma.
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index ea700c7cfd06..a683a08c4357 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1458,6 +1458,7 @@ static vm_fault_t __do_huge_pmd_anonymous_page(struct vm_fault *vmf)
 			return ret;
 		}
 		pgtable_trans_huge_deposit(vma->vm_mm, vmf->pmd, pgtable);
+		sync_tlb_flush_for_bbm_range(vma, haddr, HPAGE_PMD_SIZE);
 		map_anon_folio_pmd_pf(folio, vmf->pmd, vma, haddr);
 		mm_inc_nr_ptes(vma->vm_mm);
 		spin_unlock(vmf->ptl);
@@ -1557,6 +1558,7 @@ static void set_huge_zero_folio(pgtable_t pgtable, struct mm_struct *mm,
 	entry = folio_mk_pmd(zero_folio, vma->vm_page_prot);
 	entry = pmd_mkspecial(entry);
 	pgtable_trans_huge_deposit(mm, pmd, pgtable);
+	sync_tlb_flush_for_bbm_range(vma, haddr, HPAGE_PMD_SIZE);
 	set_pmd_at(mm, haddr, pmd, entry);
 	mm_inc_nr_ptes(mm);
 }
@@ -1701,6 +1703,7 @@ static vm_fault_t insert_pmd(struct vm_area_struct *vma, unsigned long addr,
 		pgtable = NULL;
 	}
 
+	sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PMD_SIZE);
 	set_pmd_at(mm, addr, pmd, entry);
 	update_mmu_cache_pmd(vma, addr, pmd);
 
@@ -1835,6 +1838,7 @@ static vm_fault_t insert_pud(struct vm_area_struct *vma, unsigned long addr,
 		entry = pud_mkyoung(pud_mkdirty(entry));
 		entry = maybe_pud_mkwrite(entry, vma);
 	}
+	sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PUD_SIZE);
 	set_pud_at(mm, addr, pud, entry);
 	update_mmu_cache_pud(vma, addr, pud);
 out_unlock:
diff --git a/mm/memory.c b/mm/memory.c
index 20a4b10a374e..03bd72826301 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2551,6 +2551,7 @@ static int insert_page_into_pte_locked(struct vm_area_struct *vma, pte_t *pte,
 		inc_mm_counter(vma->vm_mm, mm_counter_file(folio));
 		folio_add_file_rmap_pte(folio, page, vma);
 	}
+	sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	set_pte_at(vma->vm_mm, addr, pte, pteval);
 	return 0;
 }
@@ -2953,6 +2954,7 @@ static vm_fault_t insert_pfn(struct vm_area_struct *vma, unsigned long addr,
 	/* Ok, finally just insert the thing.. */
 	entry = pte_mkspecial(pfn_pte(pfn, prot));
 
+	sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	set_pte_at(mm, addr, pte, entry);
 	update_mmu_cache(vma, addr, pte); /* XXX: why not for insert_page? */
 
@@ -5617,9 +5619,9 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 		}
 		if (vmf_orig_pte_uffd_wp(vmf))
 			entry = pte_mkuffd(entry);
-		set_pte_at(vma->vm_mm, addr, vmf->pte, entry);
 
-		/* No need to invalidate - it was non-present before */
+		sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
+		set_pte_at(vma->vm_mm, addr, vmf->pte, entry);
 		update_mmu_cache(vma, addr, vmf->pte);
 		goto unlock;
 	}
@@ -5666,6 +5668,7 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 		folio_put(folio);
 		return handle_userfault(vmf, VM_UFFD_MISSING);
 	}
+	sync_tlb_flush_for_bbm_range(vma, addr, nr_pages * PAGE_SIZE);
 	map_anon_folio_pte_pf(folio, vmf->pte, vma, addr,
 			      vmf_orig_pte_uffd_wp(vmf));
 unlock:
@@ -5863,8 +5866,8 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (arch_needs_pgtable_deposit())
 		deposit_prealloc_pte(vmf);
 
+	sync_tlb_flush_for_bbm_range(vma, haddr, HPAGE_PMD_SIZE);
 	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
-
 	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
 
 	/* fault is handled */
@@ -5924,7 +5927,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		VM_BUG_ON_FOLIO(nr != 1, folio);
 		/*
 		 * Concurrent zapping might have dropped the PTL but not flushed
-		 * the TLB yet. Flush before installing a new folio.
+		 * the TLB yet. Flush before installing a new folio. This also
+		 * covers BBM so no need to call sync_tlb_flush_for_bbm_range().
 		 */
 		if (mm_tlb_flush_pending(vma->vm_mm))
 			flush_tlb_page(vma, addr);
@@ -5932,10 +5936,10 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		folio_add_lru_vma(folio, vma);
 	} else {
 		folio_add_file_rmap_ptes(folio, page, nr, vma);
+		sync_tlb_flush_for_bbm_range(vma, addr, nr * PAGE_SIZE);
 	}
-	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
 
-	/* no need to invalidate: a not-present page won't be cached */
+	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
 	update_mmu_cache_range(vmf, vma, addr, vmf->pte, nr);
 }
 
-- 
2.43.0

