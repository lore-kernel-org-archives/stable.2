Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750219;
	b=AOzkEsIQtqANLH9UjiTDYCLFQJBjjGsXW6QQE2WI0uJclTRKcw7dvk5Bc+2CvwfD5kUF
	 BZKqZupdpvFdJaNAetlDzF9TJmkwsut9wtwDeyXygx1vZYU88kuNYxqMiW1qxkHGEr4sL
	 iXHosG/QZFXVg1aXFyWz24hjUm6VounAf8b/8yynMbf5RlYeCqR4L/dqk9ypT2clmMTD7
	 043zAypYacmAreExw0cN+Ysm1EW8n5mWsNOsv9vCMMdSHGfvFEq2hQ1KkuUgrz+x1WqKb
	 oJey/A67IB2w/iMxhfYjLNdDrvgoZyejU3oP/UkEsTq2j0CFdHNRQHt/UKlYKUA/mxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HFidPIsglZnIhfhA8qQ67/mdzJ9WUUWjDvyNXe4992s=;
	b=N9KPGk6rvejwWVMTM2Uwmrrsm/JsJmONEy64n7Mb0k4H5zrsZQA7c6jwDQcrpLOIvOeP
	 ypM5rGPkiUDGljpmCbA9V6/EKshea9WbzvL0SyuNR1dDwnYRWhBjZsqvm80Z81CU+iS1L
	 o3VpJzfGOVtuEt0TstzQszaD9hZBj+lTggmrpU+Xoc5v/ZmWGHaKC/k2wR2VrkHy34anc
	 rw9PPjLCKphQctS5NwmXffq+ZRPxUw1KOEYP3KQg5UjT7NMlAfwoaO6aYO38yQ8F57QmG
	 RAAz8JNlCaiBMEs21IacJ8CKM0bXNl7t9e4sKrveVpdJsG4cRH/DHXubDQ4Gs/czDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PccacwDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372A5606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PccacwDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1751F0092B;
	Tue,  8 Dec 2026 17:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750218;
	bh=HFidPIsglZnIhfhA8qQ67/mdzJ9WUUWjDvyNXe4992s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PccacwDdmjd3Oa1SrnJWVbEcFlTU7NSLaut59Y/nPrYoeBVgkqipyT5pMmweUit6m
	 VjcA2ANuhKRucAUFOMe5vJbREI2VcOKMRECP2A1AaXTSn/YsYXbKahz3PF2gYSSzvq
	 QcN+TzdEA2GQxMiuAdN4HBlZnrh8al6J4pO0OgrSLUj8ydGIXO/74K+W7zOACqZHhb
	 DwcP6BRBXCHxXWsr4Ji88eWKZTVRG6rp0bXl27wjTpeQsNNwJf6+nH8kDG831x4TGd
	 Bw77vtTKO5hnQ02jj8/zPwhGNKRJFUFUWirHVAVRFeFM9XD918Kkj3J41RIUB16udk
	 TkTgHsF+Sv+RA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/huge_memory: flush dirty file PMDs before removing rmap
Date: Tue,  8 Dec 2026 12:16:56 -0500
Message-ID: <20261208171629.3090828-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120737-ocean-stump-7872@gregkh>
References: <2026120737-ocean-stump-7872@gregkh>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit c818150bf00b0b42ff02bffc6a2c36d4f0ff7a52 ]

Unmapping a file PMD can lose concurrent stores when it races with
writeback. zap_huge_pmd() removes rmap and drops the PMD lock before the
gather flushes the TLB. Writeback can then clean the folio while another
thread can still write through a stale writable TLB entry. Those stores
do not fault and dirty the folio again. Filesystem DAX has the same
problem with its dirty tags.

Commit 5df397dec7c4 ("mm: delay page_remove_rmap() until after the TLB
has been flushed") fixed the same race for PTEs by adding delayed rmap
removal to the mmu_gather infrastructure. The PMD path still removes
rmap before flushing.

Flush the TLB under the PMD lock before removing rmap for dirty file
PMDs. Skip the early flush at address-space teardown, when no users
remain, and for mappings without writeback, including shmem and device
DAX.

Use tlb_can_delay_rmap() to share the PTE path's architecture checks.
On s390, clearing the entry already handles TLB synchronization, and
__tlb_remove_page_size() immediately drops the mapping reference, so
rmap must be removed first. Make the predicate side-effect-free and set
the gather's delayed_rmap flag when an entry is actually queued for
delayed rmap removal.

Queue the folio before the early flush, while the gather still has a
valid range. Keep batching references and drain a full batch only after
dropping the PMD lock. The early flush resets the gather's TLB state,
so draining the batch does not flush that range again.

Although writing to files through mmap is generally discouraged,
unmapping such mappings may become slower: each dirty file PMD now
requires a TLB flush under the PMD lock. Future work should properly
extend the delayed-rmap machinery to PMDs and hold the PMD spinlock
across multiple entries, so their TLB invalidations and rmap removals
can be batched.

Fixes: 4b4bb46d00b3 ("dax: clear dirty entry tags on cache flush")
Cc: stable@vger.kernel.org
Reported-by: Kiryl Shutsemau <kas@kernel.org>
Closes: https://lore.kernel.org/linux-mm/aoWw_iKEDLjKL2jr@thinkstation/
Reported-by: Chris Mason <mason@kernel.org>
Link: https://git.kernel.org/linus/5df397dec7c4c08c23bd14f162f1228836faa4ce
Suggested-by: Lance Yang <lance.yang@linux.dev>
Suggested-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Fixes: 2d6692e642e7 ("drm/i915: Start writeback from the shrinker")
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261116-dirty_file_pmd-v2-2-571883053174@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Applied the folio-removal changes directly in zap_huge_pmd() because the upstream helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/asm-generic/tlb.h | 10 +++-------
 mm/huge_memory.c          | 23 +++++++++++++++++++++--
 mm/memory.c               |  2 +-
 mm/mmu_gather.c           |  2 ++
 4 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index 649fae9a486bc..0358316bedfeb 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -292,11 +292,7 @@ extern bool __tlb_remove_page_size(struct mmu_gather *tlb, struct page *page,
 bool __tlb_remove_folio_pages(struct mmu_gather *tlb, struct page *page,
 		unsigned int nr_pages, bool delay_rmap);
 
-/*
- * This both sets 'delayed_rmap', and returns true. It would be an inline
- * function, except we define it before the 'struct mmu_gather'.
- */
-#define tlb_delay_rmap(tlb) (((tlb)->delayed_rmap = 1), true)
+#define tlb_can_delay_rmap() (true)
 extern void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma);
 
 #endif
@@ -306,8 +302,8 @@ extern void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma);
  * delay anything. That is used on S390, which flushes remote
  * TLBs synchronously.
  */
-#ifndef tlb_delay_rmap
-#define tlb_delay_rmap(tlb) (false)
+#ifndef tlb_can_delay_rmap
+#define tlb_can_delay_rmap() (false)
 static inline void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma) { }
 #endif
 
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 28c65d5309f35..1ec865ad7b52f 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2351,6 +2351,8 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	} else {
 		struct folio *folio = NULL;
 		int flush_needed = 1;
+		bool delay_rmap = false;
+		bool force_flush = false;
 
 		if (pmd_present(orig_pmd)) {
 			struct page *page = pmd_page(orig_pmd);
@@ -2380,13 +2382,28 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 			 * Use flush_needed to indicate whether the PMD entry
 			 * is present, instead of checking pmd_present() again.
 			 */
-			if (flush_needed && pmd_dirty(orig_pmd))
+			if (flush_needed && pmd_dirty(orig_pmd)) {
 				folio_mark_dirty(folio);
+				/*
+				 * Remove rmap after the TLB flush if stale TLB entries
+				 * could still be used to write to a mapping that
+				 * supports writeback.
+				 */
+				if (!tlb->fullmm && vma->vm_file &&
+				    mapping_can_writeback(vma->vm_file->f_mapping))
+					delay_rmap = tlb_can_delay_rmap();
+			}
 			if (flush_needed && pmd_young(orig_pmd) &&
 			    likely(vma_has_recency(vma)))
 				folio_mark_accessed(folio);
 		}
 
+		if (delay_rmap) {
+			force_flush = __tlb_remove_page_size(tlb, &folio->page,
+							     false, HPAGE_PMD_SIZE);
+			tlb_flush_mmu_tlbonly(tlb);
+		}
+
 		/*
 		 * Only present folios are rmappable. Remove the rmap after
 		 * transferring young+dirty to the folio.
@@ -2397,7 +2414,9 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		}
 
 		spin_unlock(ptl);
-		if (flush_needed)
+		if (force_flush)
+			tlb_flush_mmu(tlb);
+		else if (flush_needed && !delay_rmap)
 			tlb_remove_page_size(tlb, &folio->page, HPAGE_PMD_SIZE);
 	}
 	return 1;
diff --git a/mm/memory.c b/mm/memory.c
index ac6c4130656c8..7df73519cc814 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1655,7 +1655,7 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 		ptent = get_and_clear_full_ptes(mm, addr, pte, nr, tlb->fullmm);
 		if (pte_dirty(ptent)) {
 			folio_mark_dirty(folio);
-			if (tlb_delay_rmap(tlb)) {
+			if (tlb_can_delay_rmap()) {
 				delay_rmap = true;
 				*force_flush = true;
 			}
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index 026553511d4e0..9a225c938d478 100644
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -168,6 +168,8 @@ static bool __tlb_remove_folio_pages_size(struct mmu_gather *tlb,
 	struct mmu_gather_batch *batch;
 
 	VM_BUG_ON(!tlb->end);
+	if (delay_rmap)
+		tlb->delayed_rmap = 1;
 
 #ifdef CONFIG_MMU_GATHER_PAGE_SIZE
 	VM_WARN_ON(tlb->page_size != page_size);
-- 
2.53.0

