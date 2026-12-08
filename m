Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750542;
	b=U5jdU0Gt8BOfDSvC4K6bMkR1g8RJNuDLYT3h1Wgxk5qBvO+RUgRyo3gSVxE3W2D0gbAY
	 gs/O5NU7XnctFhm/4TXEHm/wW4VvwY6ODdMlxrcamSmqx1HIFT+CyXe50pA2akD+6Di5o
	 dmQRblBFaox+cWER7eyBYDRQB13jsmZsg4z7GxTNFTMAuoRtVO77HydYkcSFBFxFRJ7ii
	 wcS4iFNGqyxnE5XhfsXCn58LUYm4xMlhe4tic7fk/dCpo1Z0LT7AMaoWqARo2EqF4DmMp
	 u1wfpXMoonSbA4ubBdoacc9/nrazMXYuIs1i+qG6aXCHAS+mqPa/F5DQgH935jXQLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g/0fHIhTCU7WsMmfm8RdKITt0ydRGRZbaW0RRYkcr8M=;
	b=dVD27mhwzsd0c8qRWVbm5JGcVvX8flKPJ91rqCpV1vVEoeituK5pWZZm3l/fLabepGUN
	 ga6EGobASnHKQOzo6tmD6Ds9JfTnQJ/FyXxoPNetP+Efk8FlU02NkL3njCpAcatwm/3DC
	 3ZwszwUjRN+Rp7C8/6lnVtW2ib3Ihtu5/ihGhxKPvjSRxInYVH+ZqgzMcsZN7htLyIpJU
	 jT7To1DVrUorlYXdVYiUhkaRmTEg/7XdSPnDHasHS1BE+Sf5qWVzqcF7FWs6IprC82qa8
	 gUJwyUwnlcLxej3HvR8Y2NrQE00O/a7oFmp9k9mgJ5E0uY0E/czLB6nlFaKzyFq0Lvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTplQ3zh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9495A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTplQ3zh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF091F00936;
	Tue,  8 Dec 2026 17:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750542;
	bh=g/0fHIhTCU7WsMmfm8RdKITt0ydRGRZbaW0RRYkcr8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LTplQ3zhNOXZVpZPXmK79eEhIp+cYh9POkHDN9NF3qrrY8MjybEU6hMwR6+Q2jQwe
	 c6+ah8puIfBXekXop0JY0jyRPFrz1VPRSmt6MSqTbj4elHfLxmNm/QJEGrcVRaxGCT
	 /owz2vYInLsTOz+mbGYSfF8TeJEbu/DyxwZ+ahPIClC29gInvMkvu7lbtvTR/iJ6go
	 glSi249ZExwNXi5D+sq/9Il7nO1ik0e4wfKUrxzGvs+AqqCPUQoeOJmPyiw1hMcqvk
	 z97GOUDMfzXXdr0fBEsXxrY+2S7i52QCCANVons2zbdPWmrqXQRQdePBffPxPaHkzP
	 MnbsEdxjKDMvQ==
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
Subject: [PATCH 6.12.y] mm/huge_memory: flush dirty file PMDs before removing rmap
Date: Tue,  8 Dec 2026 12:22:19 -0500
Message-ID: <20261208172149.3129926-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120738-seducing-relay-1091@gregkh>
References: <2026120738-seducing-relay-1091@gregkh>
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
[ sashal: Applied the upstream helper's flush ordering directly in the separate file folio and filesystem DAX branches of zap_huge_pmd(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/asm-generic/tlb.h | 10 +++-------
 mm/huge_memory.c          | 21 ++++++++++++++++++++-
 mm/memory.c               |  2 +-
 mm/mmu_gather.c           |  2 ++
 4 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index de1eb07e286a7..b9be57f5451ed 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -272,11 +272,7 @@ extern bool __tlb_remove_page_size(struct mmu_gather *tlb, struct page *page,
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
@@ -286,8 +282,8 @@ extern void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma);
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
index 5648ea00d94fa..95ed141bd32ec 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2097,6 +2097,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 {
 	pmd_t orig_pmd;
 	spinlock_t *ptl;
+	bool flush_early;
 
 	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
 
@@ -2113,9 +2114,18 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 						tlb->fullmm);
 	arch_check_zapped_pmd(vma, orig_pmd);
 	tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
+	/*
+	 * Flush under the PMD lock if stale TLB entries could still be
+	 * used to write to a file mapping that supports writeback.
+	 */
+	flush_early = tlb_can_delay_rmap() && !tlb->fullmm && vma->vm_file &&
+		      pmd_present(orig_pmd) && pmd_dirty(orig_pmd) &&
+		      mapping_can_writeback(vma->vm_file->f_mapping);
 	if (vma_is_special_huge(vma)) {
 		if (arch_needs_pgtable_deposit())
 			zap_deposited_table(tlb->mm, pmd);
+		if (flush_early && vma_is_fsdax(vma))
+			tlb_flush_mmu_tlbonly(tlb);
 		spin_unlock(ptl);
 	} else if (is_huge_zero_pmd(orig_pmd)) {
 		zap_deposited_table(tlb->mm, pmd);
@@ -2123,6 +2133,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	} else {
 		struct folio *folio = NULL;
 		int flush_needed = 1;
+		bool force_flush = false;
 
 		if (pmd_present(orig_pmd)) {
 			struct page *page = pmd_page(orig_pmd);
@@ -2140,6 +2151,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 			WARN_ONCE(1, "Non present huge pmd without pmd migration enabled!");
 
 		if (folio_test_anon(folio)) {
+			flush_early = false;
 			zap_deposited_table(tlb->mm, pmd);
 			add_mm_counter(tlb->mm, MM_ANONPAGES, -HPAGE_PMD_NR);
 		} else {
@@ -2157,12 +2169,19 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		 * transferring young+dirty to the folio.
 		 */
 		if (flush_needed) {
+			if (flush_early) {
+				force_flush = __tlb_remove_page_size(tlb, &folio->page,
+								     false, HPAGE_PMD_SIZE);
+				tlb_flush_mmu_tlbonly(tlb);
+			}
 			folio_remove_rmap_pmd(folio, &folio->page, vma);
 			WARN_ON_ONCE(folio_mapcount(folio) < 0);
 		}
 
 		spin_unlock(ptl);
-		if (flush_needed)
+		if (force_flush)
+			tlb_flush_mmu(tlb);
+		else if (flush_needed && !flush_early)
 			tlb_remove_page_size(tlb, &folio->page, HPAGE_PMD_SIZE);
 	}
 	return 1;
diff --git a/mm/memory.c b/mm/memory.c
index 87436da4a9f35..6e20fd7b138f9 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1509,7 +1509,7 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 		ptent = get_and_clear_full_ptes(mm, addr, pte, nr, tlb->fullmm);
 		if (pte_dirty(ptent)) {
 			folio_mark_dirty(folio);
-			if (tlb_delay_rmap(tlb)) {
+			if (tlb_can_delay_rmap()) {
 				delay_rmap = true;
 				*force_flush = true;
 			}
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index e5975ee8dac86..eed91ffabe6f3 100644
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

