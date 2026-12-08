Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749375;
	b=JorPVUf5apvgEbxgq5n9N1v6yXJOG7+nsv2kLHTbhyUxLQi6NuVT0ur4+uQQJHa90aek
	 gn0zBjYYGJ9vzAucKl4s8sQEd1tS2h1fzo5C8oP5uN/d8FJlTh4L2LcBVH++eVaJhCpAf
	 CMiZlogFjaY1irCZswsg/jbyicowJ2ex2VTNZfGClcG/5Zy4xuoDNSeZFTAzUSkQ41BOY
	 L6f1y3vI1hm0j9GqK+ij/AAJzfu+YXAZUE0PzPlbmG2OuJf/jawij++yd4/C0eCsQ9gRB
	 pO+8SUOzrG9wy8mCkQY2AdcDtrEUDsXzurJ1YwBzxnhtDQi83RonvXLK7BoiH4ksGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Es6bv/2Lad4dEtJOty9q8tdR6YFjek+ybAG45N04vig=;
	b=tCMTBQ2uuhvI7TDOqWBLp4rHwUSkE2g4Ba4iDTXWV7fuiZquHRJL9ZWQnICaoya9/2dr
	 dsFQi0pAc5in4jcDwMNEZkE6TWT1y/egT+jrep8SWh/mjKsxDTJx03ZSHQOSM1WrZyyqK
	 BuEokOGpb9Mcd1g6F/ON6NRVgytyHsyxyD9YehXE0RM8TZxPGGG5IyZl5F7SqudGeku9X
	 VPq3IMfVtfpP09WtSCbwOex5IynebDuP7SikxG4bvoXDxdIEcy5qRnUgmV+VL8v7Bbhdn
	 gWIDCgfS5t/uerNVUX5lMcqycY1rI9XAym/nj/ywnHJZf1JTu0klFQb3yIFzoW+p15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT4Ednib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7BE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT4Ednib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88C7A1F0092B;
	Tue,  8 Dec 2026 17:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749375;
	bh=Es6bv/2Lad4dEtJOty9q8tdR6YFjek+ybAG45N04vig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JT4EdnibR72PNL0zmJYtOZIhVyGacWWJjqkxKXAvHmZPTpoPcuNDS4S/CFhcIEVwK
	 9d0siRndIcRKtbFIUyC8bluPxhjbHDss8CcO29Nyu9OqEQb6p0JpAWd+qi54KcFnpV
	 0t/VITb9nAof38gK6Z/znFLyujtqC+Q1cD5TmpB1SbRXT+wCkUmIThX+GjxuUbF5iP
	 +MA/i4ApsM2WkX/sFwW+YgLaaxT9j4NumDIO4sxTrtvlMXpENZi3o+Kwsd75rItNob
	 8tWlJLIbyS5eGbQmBGgKGRroLS778ZDT6fMzo1pMce/JalpfErVHLbm2oJicQYU+Ks
	 q6bZKtbr1LzIg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
Date: Tue,  8 Dec 2026 12:02:53 -0500
Message-ID: <20261208170219.2973971-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120727-daunting-unsteady-414d@gregkh>
References: <2026120727-daunting-unsteady-414d@gregkh>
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
[ sashal: Adapted the full-PMD helper call to pass page_folio(page) because the local path uses struct page. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 18 +++++---------
 mm/internal.h    |  1 +
 mm/madvise.c     | 64 +++++++++++++++++++++++++-----------------------
 3 files changed, 41 insertions(+), 42 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 08ea68bcf7461..c14c62585c19f 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1565,6 +1565,7 @@ vm_fault_t do_huge_pmd_numa_page(struct vm_fault *vmf)
 	return 0;
 }
 
+#ifdef CONFIG_ADVISE_SYSCALLS
 /*
  * Return true if we do MADV_FREE successfully on entire pmd page.
  * Otherwise, return false.
@@ -1595,21 +1596,14 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	}
 
 	page = pmd_page(orig_pmd);
-	/*
-	 * If other processes are mapping this page, we couldn't discard
-	 * the page unless they all do MADV_FREE so let's skip the page.
-	 */
-	if (total_mapcount(page) != 1)
-		goto out;
-
-	if (!trylock_page(page))
-		goto out;
 
 	/*
 	 * If user want to discard part-pages of THP, split it so MADV_FREE
 	 * will deactivate only them.
 	 */
 	if (next - addr != HPAGE_PMD_SIZE) {
+		if (total_mapcount(page) != 1 || !trylock_page(page))
+			goto out;
 		get_page(page);
 		spin_unlock(ptl);
 		split_huge_page(page);
@@ -1618,9 +1612,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		goto out_unlocked;
 	}
 
-	if (PageDirty(page))
-		ClearPageDirty(page);
-	unlock_page(page);
+	if (!madvise_free_try_prepare_folio(page_folio(page), 1))
+		goto out;
 
 	if (pmd_young(orig_pmd) || pmd_dirty(orig_pmd)) {
 		pmdp_invalidate(vma, addr, pmd);
@@ -1638,6 +1631,7 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 out_unlocked:
 	return ret;
 }
+#endif /* CONFIG_ADVISE_SYSCALLS */
 
 static inline void zap_deposited_table(struct mm_struct *mm, pmd_t *pmd)
 {
diff --git a/mm/internal.h b/mm/internal.h
index 5ac9e0cc8774b..80969073e4cef 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -104,6 +104,7 @@ void folio_rotate_reclaimable(struct folio *folio);
 bool __folio_end_writeback(struct folio *folio);
 void deactivate_file_folio(struct folio *folio);
 void folio_activate(struct folio *folio);
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 
 void free_pgtables(struct mmu_gather *tlb, struct maple_tree *mt,
 		   struct vm_area_struct *start_vma, unsigned long floor,
diff --git a/mm/madvise.c b/mm/madvise.c
index 77dfca84d27ae..545c3bc9200b3 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -590,6 +590,38 @@ static long madvise_pageout(struct vm_area_struct *vma,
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
 
@@ -674,36 +706,8 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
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
+		if (!madvise_free_try_prepare_folio(folio, folio_nr_pages(folio)))
+			continue;
 
 		if (pte_young(ptent) || pte_dirty(ptent)) {
 			/*
-- 
2.53.0

