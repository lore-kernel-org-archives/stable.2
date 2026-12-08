Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747615;
	b=YASrFfhhGar0JHdT6P5xzfCHUFvapWW4NAqLrr9wPc5qOMSTl4UxprIz6h7dPSJjldoV
	 6TNkguUTXrLD2j3STKjKNwjiSt52CpTUTDMGsRFpizE8ZGtetdFJJuc6tjVq9eKs0U1Yc
	 HaLlSyb7oRvtHWl7nRXHLcV6VPruLSLEQZuahC5AKep7r2APNdehQHUTg8PhNTI/ymp0c
	 54xBwL0Mat1cAcRbBrCjQfOG5FAvMA1Qiaw/kFtD8EMO2KvxUOT7KhgOKxZpfMsrLar+G
	 lZnOLVdG1b8j5dYiY5mkDGz3t3Dg5SuCAImR41ipmL3823GCAvYcz7+RkfkAZIW0EGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3boP9+nj/GPBdm2FDIqutLTc+7IYAJsaKinPStWEeJE=;
	b=0ONGN+obhPdR5BNQQdMjGGUZBODxzzzwkd4ivuFXigP5SuXkAsydZFnaWuDVxn+DGifU
	 ZPKJOBsxlFLqwH8E8HfpW/G+fzp87mKWQMyvwXx6q5ABdig5VLZc8PUm1HM1XBLG/2kVM
	 LNZ79tOj4GtIn+U7QV5x/wNsbYiUGWq6GWsnRvs07H5llHN0RPFRPcdSD649YYBB/VIUp
	 dIH15NSSC2CgQJRYpwaKjRLYkC/Lh4WJcVhrfqGk8i0u1h9asTmKaPpJ8Ba6JGiXHHd4M
	 mU3aQfVHlJ0rujYxo1EMkYCnYIxRQmzm0cZmFl6c/pz2ef6werkCtDOaTf9ZkKlXK4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thkdzzr5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E22606A339
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thkdzzr5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825931F00A11;
	Tue,  8 Dec 2026 16:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747614;
	bh=3boP9+nj/GPBdm2FDIqutLTc+7IYAJsaKinPStWEeJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Thkdzzr5wtPFHofKMYYJ7bDOPsHUXnoAoghhf3IXbxU/Mr8fYgU2AeEidDjmBp0M7
	 1yVlooIQE2khnxPZgxJQV5vKCbC5sQZ2Qg5Ksmj84S3WYD7W/ocP74nQwYJ65BF5hS
	 V42jeRChKlXWUaCIAxYVpfYrO/bRCpEm/davvG5EEkPOfK4ryZCnRL6Qr1QQDfXRR6
	 6aoFsibKOfFImSsZKFhJd3izLu9i+626aUar0YPK4qyGAnNnnab1ERMvXg4Bsj0V2G
	 GU1Zy/7pDISI2utou9gdOvIeJlaxJhRvuBXcsGNcCUPhhr5Vy+4IOF9BcthMEqxLQc
	 Q0plnbFM+6g1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
Date: Tue,  8 Dec 2026 11:33:32 -0500
Message-ID: <20261208163259.2878071-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120724-pretty-flanked-f437@gregkh>
References: <2026120724-pretty-flanked-f437@gregkh>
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

[ Upstream commit 18d1998802d770b29ec112175e0608f6c4bb0bdb ]

After MADV_FREE cleared the dirty flag of an anonymous folio, reclaim will
later free the folio without writing it back if no mappings are dirty.

If our folio is still in the swap cache, the swap entries then point at
swap slots that were never written, exposing stale content of the swap
device. Bad.

madvise_free_pte_range() therefore frees the swap slots first, and skips
the folio if that is impossible. madvise_free_huge_pmd() does not, and a
PMD-mapped THP can be in the swap cache if try_to_unmap() failed during
reclaim, for example due to a racing mlock().

Further, madvise_free_huge_pmd() checks whether the THP is mapped by
other processes before taking the folio lock. Another process that still
has swap entries for the THP can concurrently map it from the swap cache,
and we might end up clearing the dirty flag of a shared folio.

Fix it by factoring out the folio handling of madvise_free_pte_range()
into madvise_free_try_prepare_folio(), and using it for PMD-mapped THPs
as well. Hopefully this prevents further bugs.

For PMD-mapped THPs, this change implies:

1. We free the swap slots of a THP in the swap cache, and skip the THP if
   that is impossible.
2. We check the mapcount under the folio lock.
3. We no longer lock and check THPs that are neither dirty nor in the
   swap cache, just like for PTE-mapped folios.

For PTE-mapped folios, this means:

4. We check the mapcount once before taking the folio lock, to not lock
   folios that are mapped by other processes.

Only compile madvise_free_huge_pmd() with CONFIG_ADVISE_SYSCALLS to keep
!CONFIG_ADVISE_SYSCALLS builds working.

Chris and Sashiko reported the missing swap cache handling for PMD-mapped
THPs, the other issue was found by code inspection.

This has medium urgency.

Fixes: bd4c82c22c36 ("mm, THP, swap: delay splitting THP after swapped out")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/sashiko-outbox-202086@kernel.org/
Acked-by: Michal Hocko <mhocko@suse.com>
Acked-by: Usama Arif <usama.arif@linux.dev>
Link: https://patch.msgid.link/20261119-madv_free_thp-v1-1-a312919e1ee5@kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Placed the helper prototype beside existing folio declarations because folio_mark_lazyfree() is declared in a different header. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 19 +++++---------
 mm/internal.h    |  1 +
 mm/madvise.c     | 65 +++++++++++++++++++++++++-----------------------
 3 files changed, 41 insertions(+), 44 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 28c65d5309f35..a541432cf80b7 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2236,6 +2236,7 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
 	return 0;
 }
 
+#ifdef CONFIG_ADVISE_SYSCALLS
 /*
  * Return true if we do MADV_FREE successfully on entire pmd page.
  * Otherwise, return false.
@@ -2266,21 +2267,13 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	}
 
 	folio = pmd_folio(orig_pmd);
-	/*
-	 * If other processes are mapping this folio, we couldn't discard
-	 * the folio unless they all do MADV_FREE so let's skip the folio.
-	 */
-	if (folio_maybe_mapped_shared(folio))
-		goto out;
-
-	if (!folio_trylock(folio))
-		goto out;
-
 	/*
 	 * If user want to discard part-pages of THP, split it so MADV_FREE
 	 * will deactivate only them.
 	 */
 	if (next - addr != HPAGE_PMD_SIZE) {
+		if (folio_maybe_mapped_shared(folio) || !folio_trylock(folio))
+			goto out;
 		folio_get(folio);
 		spin_unlock(ptl);
 		split_folio(folio);
@@ -2289,9 +2282,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		goto out_unlocked;
 	}
 
-	if (folio_test_dirty(folio))
-		folio_clear_dirty(folio);
-	folio_unlock(folio);
+	if (!madvise_free_try_prepare_folio(folio, 1))
+		goto out;
 
 	if (pmd_young(orig_pmd) || pmd_dirty(orig_pmd)) {
 		pmdp_invalidate(vma, addr, pmd);
@@ -2309,6 +2301,7 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 out_unlocked:
 	return ret;
 }
+#endif /* CONFIG_ADVISE_SYSCALLS */
 
 static inline void zap_deposited_table(struct mm_struct *mm, pmd_t *pmd)
 {
diff --git a/mm/internal.h b/mm/internal.h
index bd513f35b139a..3f680c7786eb1 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -442,6 +442,7 @@ void folio_rotate_reclaimable(struct folio *folio);
 bool __folio_end_writeback(struct folio *folio);
 void deactivate_file_folio(struct folio *folio);
 void folio_activate(struct folio *folio);
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 
 void free_pgtables(struct mmu_gather *tlb, struct ma_state *mas,
 		   struct vm_area_struct *start_vma, unsigned long floor,
diff --git a/mm/madvise.c b/mm/madvise.c
index c500f1cbd4987..6f9503f67b2f6 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -659,6 +659,38 @@ static long madvise_pageout(struct madvise_behavior *madv_behavior)
 	return 0;
 }
 
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings)
+{
+	if (!folio_test_swapcache(folio) && !folio_test_dirty(folio))
+		return true;
+
+	if (folio_mapcount(folio) != nr_mappings || !folio_trylock(folio))
+		return false;
+
+	/*
+	 * KSM folios can gain new mappings at any time, so we must
+	 * not clear their dirty flag.
+	 */
+	if (folio_test_ksm(folio))
+		goto unlock;
+
+	/*
+	 * Check under the folio lock that the folio is exclusive: we own all
+	 * mappings, and there are no references from swap entries.
+	 */
+	if (folio_mapcount(folio) != nr_mappings)
+		goto unlock;
+	if (folio_test_swapcache(folio) && !folio_free_swap(folio))
+		goto unlock;
+
+	folio_clear_dirty(folio);
+	folio_unlock(folio);
+	return true;
+unlock:
+	folio_unlock(folio);
+	return false;
+}
+
 static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 				unsigned long end, struct mm_walk *walk)
 
@@ -752,37 +784,8 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 			}
 		}
 
-		if (folio_test_swapcache(folio) || folio_test_dirty(folio)) {
-			if (!folio_trylock(folio))
-				continue;
-			/*
-			 * KSM folios can gain new mappings at any time, so we must
-			 * not clear their dirty flag.
-			 */
-			if (folio_test_ksm(folio)) {
-				folio_unlock(folio);
-				continue;
-			}
-
-			/*
-			 * If we have a large folio at this point, we know it is
-			 * fully mapped so if its mapcount is the same as its
-			 * number of pages, it must be exclusive.
-			 */
-			if (folio_mapcount(folio) != folio_nr_pages(folio)) {
-				folio_unlock(folio);
-				continue;
-			}
-
-			if (folio_test_swapcache(folio) &&
-			    !folio_free_swap(folio)) {
-				folio_unlock(folio);
-				continue;
-			}
-
-			folio_clear_dirty(folio);
-			folio_unlock(folio);
-		}
+		if (!madvise_free_try_prepare_folio(folio, folio_nr_pages(folio)))
+			continue;
 
 		if (pte_young(ptent) || pte_dirty(ptent)) {
 			clear_young_dirty_ptes(vma, addr, pte, nr, cydp_flags);
-- 
2.53.0

