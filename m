Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751384;
	b=IeMUVEPeRCc6Mv78y8+XsEODTSGg4OGhg5bmuOek48jgxfqmAxXf5zWHbAV+3VchzJ4y
	 PDysvx4kYYYpU0xojcUfnoh8hyiSpdzSBTEJ1vRRccKJkNgBXzc+9CkwLT6pxXd6/7za8
	 HHoxZyaPYMTazvPspeRYDZIbqnxJfQieHd+lWQ4j06nnhAW0adox9+HzksFLJa6Qfc3QY
	 kKBbz2NHkGKXeQfKgHK8Em72+XxlI7HKUaIxmgaRMom5qAHxLQ+1s23FRg1ByKLihlGcX
	 WFS/agSCXd7/I0hDQVVm40/p0POTIEYipYS2awT+Wo1Ndlnd82rRunfJLDq+ygFsrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+Kysp2qwqwiwybTgiC/jcxCuD1pdlXBD6aQpwuuC1EY=;
	b=qy4FX5DUvvPWXJ8ZSN060uDid2CgHzaBn9gwtmCjKnT6LIPHhMzrAr89iCwCN82gpq2T
	 Bg7qLJ0V0RrXKcHPV/urJVNrBwZ1JdEim7OORQogUdLMyCKJe1FtcvrXrsH34c2233IMj
	 gh27TlinDqEGJR5PcSx9Nj2OtR9UES9efMYJXINEkZNzPBaYcpvUc4rEFhVQCsl7jcHGf
	 Z3xXxksJG7aP04qfJWx709DXJ04ntx2RYGqn7akTit++y+1gyifMeGZDJhVEMgc1P/Y2N
	 N8og0omGmZ0OgdV9xnAk0hJL0gAnwnQewnvsOM51jm7Aud5tKb7zVbEqa2sJJw6UujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWQCzw6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91ADE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWQCzw6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7DF1F00936;
	Tue,  8 Dec 2026 17:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751384;
	bh=+Kysp2qwqwiwybTgiC/jcxCuD1pdlXBD6aQpwuuC1EY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eWQCzw6wYsU52MX4xQLH4YtOYZyQg8R+Xn2kbbGyG9RIB/5i17m0Ibhvnn1IB1hkR
	 ApwvCXNBqB7ipiO5a8JwajUp3nOUmWumulExDBXIFA8heayqsTS5N3OazVPQaX1JWN
	 nPTYCJ7+ZHO6BOUHaFAMfTaUckeuMfxrp0kEbI92Mh66rhBpxSx7c8ovephA2cZsDI
	 CKShFvV8sTeAMXf92s0Yg4K4oBmFe7194F1UkU6UWEj8K2ubp/gXEUsUfPrFO0pQrF
	 +FrhyBG/NGQBNGVGxwko8GGKYhRIYh4vAzturcArJxghpi1XXPY6XBrA68cK2LtoKo
	 lVbYBfB7mzu0Q==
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
Subject: [PATCH 6.1.y] mm/huge_memory: flush dirty file PMDs before removing rmap
Date: Tue,  8 Dec 2026 12:36:22 -0500
Message-ID: <20261208173548.3189197-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120740-gulf-sleeve-e136@gregkh>
References: <2026120740-gulf-sleeve-e136@gregkh>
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
[ sashal: Used the existing gather configuration in place of the missing delayed-rmap flag in the page-based zap_huge_pmd(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/asm-generic/tlb.h |  2 ++
 mm/huge_memory.c          | 25 ++++++++++++++++++++++---
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index ac0c89a6df2c6..1efe6c510e59b 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -265,6 +265,8 @@ extern bool __tlb_remove_page_size(struct mmu_gather *tlb, struct page *page,
 				   int page_size);
 #endif
 
+#define tlb_can_delay_rmap() (!IS_ENABLED(CONFIG_MMU_GATHER_NO_GATHER))
+
 /*
  * struct mmu_gather is an opaque type used by the mm code for passing around
  * any data needed by arch specific code for tlb_remove_page.
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 08ea68bcf7461..95884406feb65 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1653,6 +1653,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 {
 	pmd_t orig_pmd;
 	spinlock_t *ptl;
+	bool flush_early;
 
 	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
 
@@ -1668,16 +1669,26 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	orig_pmd = pmdp_huge_get_and_clear_full(vma, addr, pmd,
 						tlb->fullmm);
 	tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
+	/*
+	 * Stale writable translations must be gone before writeback can
+	 * observe that this dirty file PMD has been unmapped.
+	 */
+	flush_early = tlb_can_delay_rmap() && !tlb->fullmm &&
+		      pmd_present(orig_pmd) && pmd_dirty(orig_pmd) &&
+		      vma->vm_file && mapping_can_writeback(vma->vm_file->f_mapping);
 	if (vma_is_special_huge(vma)) {
 		if (arch_needs_pgtable_deposit())
 			zap_deposited_table(tlb->mm, pmd);
+		if (flush_early && vma_is_fsdax(vma))
+			tlb_flush_mmu_tlbonly(tlb);
 		spin_unlock(ptl);
 	} else if (is_huge_zero_pmd(orig_pmd)) {
 		zap_deposited_table(tlb->mm, pmd);
 		spin_unlock(ptl);
 	} else {
 		struct page *page = NULL;
-		int flush_needed = 1;
+		bool queue_page = true;
+		bool force_flush = false;
 
 		if (pmd_present(orig_pmd)) {
 			page = pmd_page(orig_pmd);
@@ -1688,7 +1699,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 			VM_BUG_ON(!is_pmd_migration_entry(orig_pmd));
 			entry = pmd_to_swp_entry(orig_pmd);
 			page = pfn_swap_entry_to_page(entry);
-			flush_needed = 0;
+			queue_page = false;
 		} else
 			WARN_ONCE(1, "Non present huge pmd without pmd migration enabled!");
 
@@ -1702,6 +1713,12 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 
 			if (pmd_present(orig_pmd) && pmd_dirty(orig_pmd))
 				folio_mark_dirty(page_folio(page));
+			if (flush_early) {
+				force_flush = __tlb_remove_page_size(tlb, page,
+								     HPAGE_PMD_SIZE);
+				queue_page = false;
+				tlb_flush_mmu_tlbonly(tlb);
+			}
 		}
 
 		/* Remove the rmap after transferring the dirty bit to the folio. */
@@ -1711,8 +1728,10 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		}
 
 		spin_unlock(ptl);
-		if (flush_needed)
+		if (queue_page)
 			tlb_remove_page_size(tlb, page, HPAGE_PMD_SIZE);
+		else if (force_flush)
+			tlb_flush_mmu(tlb);
 	}
 	return 1;
 }
-- 
2.53.0

