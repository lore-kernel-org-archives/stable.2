Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748863;
	b=FlMv4eUOyEqmYp4YSujaj/sw8Z+Id3dnwhmoUHG2FxyYZlFiPZTg4+YxmfW9rvzzLw4f
	 +EiAmbGohxfbS9Q85uRCA127JRUMT2AlI5VKiWgTTXjVgTE1hQFHFvtBG4HEQkUJTDAkY
	 U3nD/3B6VNqEJKJPg42GhmRGozYD5CcIWKaJxYbJ7YCdJM7936r4SMU3tLaOvYTjj7C2T
	 ZLxhmuLP+ghoSAIXsNi7+wPzSU84jtdYMz209ezw/FkRsPa5hvkQ1OpYJeN/5l3IhwiTP
	 dbr1v70VHaAnHXHXBo14ZjMZZd9aWNCa74StvV1f8APM0DaW5xn23L5z5ouHHXzlZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zUse+ZAKsePTol8GS/rTDqBF2d9APp+dTEOHLruHKGk=;
	b=AOGWyOC8IqlTLNrR06Nnf3idWGmjCnIzTs9m3zauCW1k9Od7tZO85X00GSAe0mYMDu0B
	 zJRMT/S4vkAmiRZDAczl9FV6RaFHEd8QpZz4HX0PjyB8DMJ6972iAjyCTHFnheGeC0Ubo
	 zgUIM/HNtKPVDY8Xh7VcAHEkFzPenG8I6GI4K+bfNJ1i91V1vATYu57JzwSX6JIQpiNh+
	 xzvVEcRaYMwp0MZWEMsc7UkTAQD0sd3gUkW7LRhZ0dUx8zQj+nnyRLjc4EkeCCba9hqQW
	 Z7umOXmnQsRW7em6/XUK/u3lzM6tYlmf7tN/xqBiR1K6XXYHUoM5n3WBo5+f4nxZYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiQU2nZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5348606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiQU2nZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A0D1F0092B;
	Tue,  8 Dec 2026 16:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748862;
	bh=zUse+ZAKsePTol8GS/rTDqBF2d9APp+dTEOHLruHKGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EiQU2nZD5sQEd//AivCh+3YhlJYil420Gicfi4A2n0HGKPekKVm6sbbcJC35LwwIZ
	 AXAJMmqkfSBdOCQdZ62Sfi2Jh0Iy13BAm5rvxIdUyRDFH7RFBAX29pnozqsOkPSKEv
	 HFLdt1NnAimEbkqLNAniSyw+pIrjhB8/nU+Trh42rTOG5dF2Ru73OigSI9+pAahgGa
	 +h8hQUbbhTKD0rAuJdQYnc71cAd2LLfjpr+POhfYiC31XlMxLo5nCylTDOSbsKj+UY
	 sWKOZwohjQ94rjsfbwT1eHzJ76RqeBCVoj9eAD7fIHMF+FS5DScOYR806mnV1QBlmQ
	 ZAypeAJf5WoWw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
Date: Tue,  8 Dec 2026 11:54:20 -0500
Message-ID: <20261208165352.2927644-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120726-backshift-abrasion-f5d8@gregkh>
References: <2026120726-backshift-abrasion-f5d8@gregkh>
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
[ sashal: Passed 1 to the helper because the PTE walker splits large folios and retries with a single PTE mapping. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 19 +++++---------
 mm/internal.h    |  2 ++
 mm/madvise.c     | 64 +++++++++++++++++++++++++-----------------------
 3 files changed, 42 insertions(+), 43 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index c9b40d69ff1fd..325ca00a8a749 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1600,6 +1600,7 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
 	return 0;
 }
 
+#ifdef CONFIG_ADVISE_SYSCALLS
 /*
  * Return true if we do MADV_FREE successfully on entire pmd page.
  * Otherwise, return false.
@@ -1630,21 +1631,13 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	}
 
 	folio = pfn_folio(pmd_pfn(orig_pmd));
-	/*
-	 * If other processes are mapping this folio, we couldn't discard
-	 * the folio unless they all do MADV_FREE so let's skip the folio.
-	 */
-	if (folio_estimated_sharers(folio) != 1)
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
+		if (folio_estimated_sharers(folio) != 1 || !folio_trylock(folio))
+			goto out;
 		folio_get(folio);
 		spin_unlock(ptl);
 		split_folio(folio);
@@ -1653,9 +1646,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		goto out_unlocked;
 	}
 
-	if (folio_test_dirty(folio))
-		folio_clear_dirty(folio);
-	folio_unlock(folio);
+	if (!madvise_free_try_prepare_folio(folio, 1))
+		goto out;
 
 	if (pmd_young(orig_pmd) || pmd_dirty(orig_pmd)) {
 		pmdp_invalidate(vma, addr, pmd);
@@ -1673,6 +1665,7 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 out_unlocked:
 	return ret;
 }
+#endif /* CONFIG_ADVISE_SYSCALLS */
 
 static inline void zap_deposited_table(struct mm_struct *mm, pmd_t *pmd)
 {
diff --git a/mm/internal.h b/mm/internal.h
index e2ec067fc3369..13705e9cfc6c0 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -17,6 +17,8 @@
 
 struct folio_batch;
 
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
+
 /*
  * The set of flags that only affect watermark checking and reclaim
  * behaviour. This is used by the MM to obey the caller constraints
diff --git a/mm/madvise.c b/mm/madvise.c
index b7f5bbfb5c91d..eb8c76fe16592 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -620,6 +620,38 @@ static long madvise_pageout(struct vm_area_struct *vma,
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
 
@@ -704,36 +736,8 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 			continue;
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
-			 * If folio is shared with others, we mustn't clear
-			 * the folio's dirty flag.
-			 */
-			if (folio_mapcount(folio) != 1) {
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
+		if (!madvise_free_try_prepare_folio(folio, 1))
+			continue;
 
 		if (pte_young(ptent) || pte_dirty(ptent)) {
 			/*
-- 
2.53.0

