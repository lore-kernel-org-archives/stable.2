Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752220;
	b=R8GQZsssea5RwCsuNrDEo1V25DE83og/grsfyCsnQxNlWPhubwnrn79YIzorQhgpgwQu
	 7i7AfOtBJYycehPm69jkkT0R4RMmxU4NwGvxKLWjWWNNvY/XStSZVBtlPxuySDaWzba6T
	 qtTXzBU+EbXSVA3aKbB5N9fJ2JTwWWj2kYwPgyFxHGhylu/6La+FiXKlMRMKXy29npUQm
	 RbqutT47oGSplvQ2TUlH0vdWqjnjOdD8ha5bPvBO89AAFR+t+Sh1P991c7RVvpb9u0xSm
	 ZwAf15XUOOZmZQV6DDfZtiNVyjZr7J66V5zRKX714S6DseMBbTD/hSBa69MwFIfr9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rbWOOsVcdNnzS3HWCtiUQ2FiqFH6dp02nxKj4NZD7B0=;
	b=ecJr/V6u8PB0r9io+FrN0k0Ljyp1dl406D9CWUfroAl7ak2pIVdFrVUPyz+Xb+eGQABc
	 cvwaHu7cDg9ocJSrj6GsnUVUAF0AvbMt6Mk6jtAZ37JAIw/IS+HiEnjtQwjGRq89+g0sg
	 bMnE6yDEFNUg2AMdqqymkwBunQfctbzMXD0mrDvPCgrdKX+AI/B/c0rfOlg2JOJeJRZtv
	 SC5n0yj6cEPhbTPSeCbQykyWW+DWd1tArIEqmaax26OIYelN5s27ltqD495xszqeCmXEP
	 SxuxQV6oa1+1ktnWwmTIyxHKoS/uIZsvp/OQqt1r2BGWjA4wT/c/1PSulkUeemfXN1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erHvbH6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F32C606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erHvbH6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D381F0092B;
	Tue,  8 Dec 2026 17:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752220;
	bh=rbWOOsVcdNnzS3HWCtiUQ2FiqFH6dp02nxKj4NZD7B0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=erHvbH6IXg6sYZ6EI5vYTse8+dzoSdRjKiwlxf4QZ0kecIqfrTa9RdSpOkeLCdx67
	 mcyx6XKM8B4nvt/UewzYwWPSgFe8ZwdG0jg/+zUiDgo0uQktZiAAg4DszHyWchOkOg
	 8Ye+P7clIag+0jvkK/cIxdJ3FtfcJ/nvzNnV0QlFfNO6Pc3gs5V9NVqGKuhwBTli4O
	 bv0Am7k4cUUWf9FyxqvsuyXA1yBT2FwvjArmvFczfs5FVQaT/5Rx76mSAAGruT8OU7
	 VgeoiQtfb0ZedLKm2/8F0RtILsNbAFr+GkwAByEu7CquPrInXjhyULk4O8anXvkTQ1
	 sVPOdKwnk3RhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhijian Han <hanzhijian1991@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] mm: fix typos in various comments
Date: Tue,  8 Dec 2026 12:50:17 -0500
Message-ID: <20261208174937.3240523-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120734-troubling-granular-d825@gregkh>
References: <2026120734-troubling-granular-d825@gregkh>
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

From: Zhijian Han <hanzhijian1991@gmail.com>

[ Upstream commit c2d4ccfbba3fab536d7fccd8d96675d325bb4bc5 ]

Fix spelling errors found by codespell in several mm source files:

- "aray" -> "array" in include/linux/mm.h
- "indiciate" -> "indicate" in include/linux/mm_types.h
- "aggresive" -> "aggressive" in include/linux/mm_types.h
- "progated" -> "propagated" in mm/huge_memory.c
- "Pressumably" -> "Presumably" in mm/hugetlb.c
- "fime" -> "time" in mm/hugetlb.c
- "farest" -> "farthest" in mm/list_lru.c
- "trivally" -> "trivially" in mm/madvise.c
- "atmost" -> "at most" in mm/memcontrol.c
- "splited" -> "split" in mm/memory-failure.c
- "appliable" -> "applicable" in mm/memory.c
- "incase" -> "in case" in mm/page_io.c
- "contigous" -> "contiguous" in mm/vmalloc.c
- "probablity" -> "probability" in mm/kfence/core.c
- "possesss" -> "possesses" in mm/util.c

No functional changes.

Link: https://lore.kernel.org/20260922031843.2857104-1-hanzhijian1991@gmail.com
Signed-off-by: Zhijian Han <hanzhijian1991@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 65f208e1e608 ("mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mm.h       | 2 +-
 include/linux/mm_types.h | 4 ++--
 mm/huge_memory.c         | 2 +-
 mm/hugetlb.c             | 4 ++--
 mm/kfence/core.c         | 2 +-
 mm/list_lru.c            | 2 +-
 mm/madvise.c             | 2 +-
 mm/memcontrol.c          | 2 +-
 mm/memory-failure.c      | 2 +-
 mm/memory.c              | 2 +-
 mm/page_io.c             | 2 +-
 mm/util.c                | 2 +-
 mm/vmalloc.c             | 2 +-
 13 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 1bfe2cd069891..8f55e9abc91e6 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4687,7 +4687,7 @@ static inline void mmap_action_simple_ioremap(struct vm_area_desc *desc,
  * @desc: The VMA descriptor for the VMA requiring kernel pags to be mapped.
  * @start: The virtual address from which to map them.
  * @pages: An array of struct page pointers describing the memory to map.
- * @nr_pages: The number of entries in the @pages aray.
+ * @nr_pages: The number of entries in the @pages array.
  */
 static inline void mmap_action_map_kernel_pages(struct vm_area_desc *desc,
 		unsigned long start, struct page **pages,
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 44e6639818378..8c76cada9c976 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -759,7 +759,7 @@ static inline struct anon_vma_name *anon_vma_name_alloc(const char *name)
 /*
  * While __vma_enter_locked() is working to ensure are no read-locks held on a
  * VMA (either while acquiring a VMA write lock or marking a VMA detached) we
- * set the VM_REFCNT_EXCLUDE_READERS_FLAG in vma->vm_refcnt to indiciate to
+ * set the VM_REFCNT_EXCLUDE_READERS_FLAG in vma->vm_refcnt to indicate to
  * vma_start_read() that the reference count should be left alone.
  *
  * See the comment describing vm_refcnt in vm_area_struct for details as to
@@ -1979,7 +1979,7 @@ enum {
 /*
  * MMF_HAS_PINNED: Whether this mm has pinned any pages.  This can be either
  * replaced in the future by mm.pinned_vm when it becomes stable, or grow into
- * a counter on its own. We're aggresive on this bit for now: even if the
+ * a counter on its own. We're aggressive on this bit for now: even if the
  * pinned pages were unpinned later on, we'll still keep this bit set for the
  * lifecycle of this mm, just for simplicity.
  */
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index a5385be50128a..11c1fdd772ee9 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3471,7 +3471,7 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 				swp_entry = make_readable_device_private_entry(
 							page_to_pfn(page + i));
 			/*
-			 * Young and dirty bits are not progated via swp_entry
+			 * Young and dirty bits are not propagated via swp_entry
 			 */
 			entry = swp_entry_to_pte(swp_entry);
 			if (soft_dirty)
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 4d17e0b177d5e..ef626994231e1 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5414,7 +5414,7 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
 			int rc = vma_needs_reservation(h, vma, address);
 
 			if (rc < 0)
-				/* Pressumably allocate_file_region_entries failed
+				/* Presumably allocate_file_region_entries failed
 				 * to allocate a file_region struct. Clear
 				 * hugetlb_restore_reserve so that global reserve
 				 * count will not be incremented by free_huge_folio.
@@ -5645,7 +5645,7 @@ static vm_fault_t hugetlb_wp(struct vm_fault *vmf)
 	 * In order to determine where this is a COW on a MAP_PRIVATE mapping it
 	 * is enough to check whether the old_folio is anonymous. This means that
 	 * the reserve for this address was consumed. If reserves were used, a
-	 * partial faulted mapping at the fime of fork() could consume its reserves
+	 * partial faulted mapping at the time of fork() could consume its reserves
 	 * on COW instead of the full address range.
 	 */
 	if (is_vma_resv_set(vma, HPAGE_RESV_OWNER) &&
diff --git a/mm/kfence/core.c b/mm/kfence/core.c
index 90925c646c4c2..55d5c114eadf6 100644
--- a/mm/kfence/core.c
+++ b/mm/kfence/core.c
@@ -156,7 +156,7 @@ atomic_t kfence_allocation_gate = ATOMIC_INIT(1);
  * allocations of the same source filling up the pool.
  *
  * Assuming a range of 15%-85% unique allocations in the pool at any point in
- * time, the below parameters provide a probablity of 0.02-0.33 for false
+ * time, the below parameters provide a probability of 0.02-0.33 for false
  * positive hits respectively:
  *
  *	P(alloc_traces) = (1 - e^(-HNUM * (alloc_traces / SIZE)) ^ HNUM
diff --git a/mm/list_lru.c b/mm/list_lru.c
index 2f0c4ef6ad2f4..6eeacd7acf6f9 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -587,7 +587,7 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 	 */
 	do {
 		/*
-		 * Keep finding the farest parent that wasn't populated
+		 * Keep finding the farthest parent that wasn't populated
 		 * until found memcg itself.
 		 */
 		pos = memcg;
diff --git a/mm/madvise.c b/mm/madvise.c
index b2d669d95e36b..302bf7fbd495f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -1307,7 +1307,7 @@ static bool is_discard(int behavior)
  * We are restricted from madvise()'ing mseal()'d VMAs only in very particular
  * circumstances - discarding of data from read-only anonymous SEALED mappings.
  *
- * This is because users cannot trivally discard data from these VMAs, and may
+ * This is because users cannot trivially discard data from these VMAs, and may
  * only do so via an appropriate madvise() call.
  */
 static bool can_madvise_modify(struct madvise_behavior *madv_behavior)
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 642d594ec6267..43b0a7e0eaa9e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -713,7 +713,7 @@ struct memcg_vmstats {
  *
  * 2) Flush the stats synchronously on reader side only when there are more than
  *    (MEMCG_CHARGE_BATCH * nr_cpus) update events. Though this optimization
- *    will let stats be out of sync by atmost (MEMCG_CHARGE_BATCH * nr_cpus) but
+ *    will let stats be out of sync by at most (MEMCG_CHARGE_BATCH * nr_cpus) but
  *    only for 2 seconds due to (1).
  */
 static void flush_memcg_stats_dwork(struct work_struct *w);
diff --git a/mm/memory-failure.c b/mm/memory-failure.c
index a857c267de848..e0b31a7314e50 100644
--- a/mm/memory-failure.c
+++ b/mm/memory-failure.c
@@ -2539,7 +2539,7 @@ int memory_failure(unsigned long pfn, int flags)
 	/*
 	 * We're only intended to deal with the non-Compound page here.
 	 * The page cannot become compound pages again as folio has been
-	 * splited and extra refcnt is held.
+	 * split and extra refcnt is held.
 	 */
 	WARN_ON(folio_test_large(folio));
 
diff --git a/mm/memory.c b/mm/memory.c
index 0b93d66d0da0a..5b52e448a58b8 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5156,7 +5156,7 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 	 * have changed, so sub pages might got charged to the wrong cgroup,
 	 * or even should be shmem. So we have to free it and fallback.
 	 * Nothing should have touched it, both anon and shmem checks if a
-	 * large folio is fully appliable before use.
+	 * large folio is fully applicable before use.
 	 *
 	 * This will be removed once we unify folio allocation in the swap cache
 	 * layer, where allocation of a folio stabilizes the swap entries.
diff --git a/mm/page_io.c b/mm/page_io.c
index 88962571cb931..9f5f952800b9b 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -135,7 +135,7 @@ static bool is_folio_zero_filled(struct folio *folio)
 	for (i = 0; i < folio_nr_pages(folio); i++) {
 		data = kmap_local_folio(folio, i * PAGE_SIZE);
 		/*
-		 * Check last word first, incase the page is zero-filled at
+		 * Check last word first, in case the page is zero-filled at
 		 * the start and has non-zero data at the end, which is common
 		 * in real-world workloads.
 		 */
diff --git a/mm/util.c b/mm/util.c
index e31eb565445cb..fb4793b579345 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1253,7 +1253,7 @@ EXPORT_SYMBOL(__compat_vma_mmap);
 /**
  * compat_vma_mmap() - Apply the file's .mmap_prepare() hook to an
  * existing VMA and execute any requested actions.
- * @file: The file which possesss an f_op->mmap_prepare() hook.
+ * @file: The file which possesses an f_op->mmap_prepare() hook.
  * @vma: The VMA to apply the .mmap_prepare() hook to.
  *
  * Ordinarily, .mmap_prepare() is invoked directly upon mmap(). However, certain
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index bea9f76ed7e74..aa79958d30f7c 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3681,7 +3681,7 @@ vm_area_alloc_pages(gfp_t gfp, int nid,
 	/*
 	 * Initially, attempt to have the page allocator give us large order
 	 * pages. Do not attempt allocating smaller than order chunks since
-	 * __vmap_pages_range() expects physically contigous pages of exactly
+	 * __vmap_pages_range() expects physically contiguous pages of exactly
 	 * order long chunks.
 	 */
 	while (large_order > order && nr_remaining) {
-- 
2.53.0

