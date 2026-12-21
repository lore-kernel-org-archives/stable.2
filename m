Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854168;
	b=W2g7Go0RotblCU8Q0psoLdmeXvuVp64dPH7zYaSUA6Y5IBnwPATjlqJWPBQADe4dsT/x
	 eIKyOTLtBTiCZ0mHvca8v49D1MQU28vhSDo2NvcL7y8AfbcCb1M4fnyRZpjkHwvNgnd9p
	 nP27y5qp473nxrmzxkAZMx7fpH+TZ2lyIoNeQiyRSO6kkbGg3ULfgpqSvPvzYImRl63YH
	 jOYdfIkGsX+8zRwK7mcGMFRLjcs3WtlieuiNMiCWx2SwM4BmkkWaI7BugCNbb7OHs2euR
	 biByHHR2eWXAODALviEOWk3eKGoeyo/oNJAUwPOrl/j3we+mVxJS7TULRIcAPR3T8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854168;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=neiAyDBBxsnne6HH5UVemLsIpqd6YAi2zF/xez26oP8=;
	b=zMXaE2K1q/xyeobtP1/ZwEkVprUIoxn+bGlCrjHjgbs0z1mClkxhE9mTXVG720/QhqJm
	 Lc6OOyzAtRWYLe8OOkqgPVuhf0CJ6Xd4BbZbSsFPJr5yjJV9au6qS+Fk0B0oVXF4fF4g6
	 h6e7RehZ0nLnezNZQx7wnnSZqoMXRLRKJkePk5qN1SWDD6NaejazPsR8+nNjGyh+uFKmC
	 6tBcDKpBCDogsRp9GZtDHWragRSWNewFxf7CD2Cm5z3v6deXxftYAQnskw8f1VYY4pnPm
	 p6Eko8y4cKRi0fN+gDVhiXwrmf9I93W1Bpe7AGZNe0NBa4nKN8kXu0maaQCHGCV7fpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hv6GgoBP;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E47A606A333;
	Mon, 21 Dec 2026 11:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E47A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hv6GgoBP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854168; x=1829390168;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=neiAyDBBxsnne6HH5UVemLsIpqd6YAi2zF/xez26oP8=;
  b=hv6GgoBPtXgZfbhXR/wX5MT/4MK2Ic4RhaGEA+9A2JLm1S7DL8z4ariK
   oYoLKYLy0HuThG15nmQTukV5WawV03cDoQEMFhyOaj/YmCgAjKDe4l/5o
   qFSUdQCqdJSvaRawx27pvydCCWoOUARJbFCnPDIkxk8BmAD8SMmOWGgkM
   yrSLJAeq2n/PN4EHjycIc2d3MaXNsMipdzxvrk3u0ekqx/bpt6uPSyCQP
   4EhRgvQ2g+NX/SPMGfucW0WEgtzi0ltz88NY1bHi6ucPEFEN5heWK692I
   fuY8/JV4ampnHKB/AfY6s7ibmzZ952dk8vZP6ZHY5PYvUDpHOTwsa4fRq
   Q==;
X-CSE-ConnectionGUID: SLamol90Qai5nH19W7tOQw==
X-CSE-MsgGUID: Pdj91aeATBOhlvf7CNRxQQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37573175"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:04 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:23459]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id d1d569c1-6be0-41e7-a20d-2b1fc7844f36; Mon, 21 Dec 2026 11:56:03 +0000 (UTC)
X-Farcaster-Flow-ID: d1d569c1-6be0-41e7-a20d-2b1fc7844f36
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:03 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:02 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>, "Jose A.
 Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>, "Pedro
 Falcato" <pfalcato@suse.de>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 1/6] mm: limit pagecache folio refcount when mapping pages
Date: Mon, 21 Dec 2026 11:55:39 +0000
Message-ID: <20261221115544.3245732-2-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit 26b8f029ce5224dd5c5f45a4bc964a209c259914 ]

With large file folios, overflowing the folio mapcount and refcount
became possible more easily. For anon folios it is currently not really
an issue: each large anon folio can only be mapped once into a process; on
4k kernels it would be more processes than usually allowed on a system,
and on 16k or 64k kernels the processes alone would consume hundreds of
GiB. Something to be sorted out at some point, but it's not as urgent.

Being able to overflow the refcount is not really big news, but it's about
time that we do something about it because some modern technology might
find ways to abuse it :)

One of the enablers for that was commit ddc58f27f9ee ("mm: drop tail page
refcounting"), however, file thp support was added later.

File folios can be mapped multiple times into the same process, allowing
for processes to hold many references to the same folio.

As a short-term solution, let's introduce two folio refcount limits:
one for ordinary consumers and one for admins. Leave some headroom
before the refcount goes negative, which we really don't want (having
the mapcount go negative is also not expected).

Start reporting SIGBUS and a ratelimited warning if we run into limits.
When restoring mappings from migration entries, instead zap the pte/pmd
entry. We allow for slightly exceeding the limit to keep things simpler.

During fork(), prefer not copying page table entries over failing fork.
For fault-around, check in next_uptodate_folio() before trying to lock
the folio.

Export folio_ref_count_over_limit_slowpath() using EXPORT_SYMBOL_GPL
right away so modules can use it through try_get_page(), where we will
use it next.

Use has_capability_noaudit(current, CAP_SYS_RESOURCE),
so filesystem credential overrides do not affect access to the admin
reserve, and to not generate auditing messages simply because we access
optional reserves.

Don't grant access to the admin reserve from kernel threads, from
interrupt context, where "current" is just the interrupted task, or with
IRQs disabled, as even unaudited capability checks can take locks.

This is far from ideal, but better than all easy alternatives we can
backport comfortably. For now it fixes the big problem: letting
the refcount (+mapcount) go negative and cause trouble.

This is only a temporary fix. Keep the mapping checks explicit and
separate from reference acquisition: most are expected to disappear when
we rework the underlying refcounting.

Check order 0 folios as well for consistency: each
folio_add_file_rmap*() and folio_dup_file_rmap*() needs a prior check.

Adjust the check in folio_get() to just check for invalid refcounts and
drop folio_ref_zero_or_close_to_overflow(): we really don't want
negative refcounts or negative mapcounts. Convert to VM_WARN_ON_FOLIO as
we touch it.

Also, just document -EHWPOISON for copy_present_ptes() while at it.

Note: When zapping file migration entries, uffd-wp is preserved using PTE
markers, but uffd-rwp protection is lost because there is no corresponding
marker. try_to_unmap() already has the same problem when unmapping file
folios, so we'll happily ignore it.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-1-ad3deef0bd23@kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[ Backport to 6.6.y: adapted to 6.6, which predates the fork PTE-copy
  batching rework and the folio_or_pfn insert paths:

  - copy_present_pte(): the check lands in the file branch of the
    un-batched function; uffd-wp is preserved with
    pte_install_uffd_wp_if_needed() (6.6 has no cond_install_uffd_wp_ptes()
    and no uffd-rwp); copy_pte_range() aborts on any negative return and
    the -EBUSY error chain gained -ENOMEM. 6.6 has no -EHWPOISON in the
    fork copy path (that came with 658be46520ce4 upstream), so the
    EHWPOISON documentation line and chain term are dropped.
  - finish_fault(): the check sits inside the !vmf_pte_changed() block,
    guarded by page == vmf->page (6.6 predates the is_cow rework), with
    a new unlock: label.
  - insert_page_into_pte_locked(), do_set_pmd() and remove_migration_pmd()
    are still page-based: the checks use page_folio().
  - remove_migration_pte(): reads the old PTE explicitly for
    pte_install_uffd_wp_if_needed(), as 6.6 assigns old_pte only later.
  - huge_memory.c: the insert_pmd()/insert_pud()/copy_huge_pud() hunks
    have no counterpart - 6.6 has no file-folio PMD/PUD insert path (only
    pfn/devmap), so only remove_migration_pmd() is changed, like the
    linux-6.12.y backport.
  - folio_ref_count_over_limit[_slowpath]() take a non-const folio:
    6.6's folio_mapcount()/folio_mapping() have no const variants; the
    slowpath lives in mm/swap.c (mm/folio.c does not exist yet).
  - FOLIO_REF_COUNT_FLUSH_LIMIT is already in 6.6.y via the mmu_gather
    backport; this patch carries the folio_get() adjustment itself. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 include/linux/mm.h | 36 ++++++++++++++++++++++++++++++++----
 mm/filemap.c       |  2 ++
 mm/huge_memory.c   | 11 +++++++++++
 mm/memory.c        | 31 +++++++++++++++++++++++++++++--
 mm/migrate.c       | 12 ++++++++++++
 mm/swap.c          | 26 ++++++++++++++++++++++++++
 mm/userfaultfd.c   |  4 ++++
 7 files changed, 116 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index edd6e52e85ee2..8cf942948971f 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1440,9 +1440,37 @@ static inline bool put_devmap_managed_page(struct page *page)
 	return put_devmap_managed_page_refs(page, 1);
 }
 
-/* 127: arbitrary random number, small enough to assemble well */
-#define folio_ref_zero_or_close_to_overflow(folio) \
-	((unsigned int) folio_ref_count(folio) + 127u <= 127u)
+/* Leave separate reserves for administrators and concurrent reference gains. */
+#define FOLIO_REF_COUNT_LIMIT		(INT_MAX - (1U << 26))
+#define FOLIO_REF_COUNT_ADMIN_LIMIT	(INT_MAX - (1U << 25))
+
+bool folio_ref_count_over_limit_slowpath(struct folio *folio,
+		unsigned int ref_count);
+
+/**
+ * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * @folio: The folio.
+ *
+ * Check before adding page table mappings or other significant refcount users
+ * to pagecache folios (!hugetlb), either before acquiring references or
+ * afterwards with rollback if the operation is refused.
+ *
+ * Checking other folios does no harm.
+ *
+ * This check is an approximation; we leave some headroom such that concurrent
+ * increments, batches, temporary references, or other bounded refcount
+ * consumers are not a problem.
+ *
+ * Return: True if the caller should refuse the operation, false otherwise.
+ */
+static inline bool folio_ref_count_over_limit(struct folio *folio)
+{
+	const unsigned int ref_count = folio_ref_count(folio);
+
+	if (likely(ref_count < FOLIO_REF_COUNT_LIMIT))
+		return false;
+	return folio_ref_count_over_limit_slowpath(folio, ref_count);
+}
 
 #define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
 
@@ -1456,7 +1484,7 @@ static inline bool put_devmap_managed_page(struct page *page)
  */
 static inline void folio_get(struct folio *folio)
 {
-	VM_BUG_ON_FOLIO(folio_ref_zero_or_close_to_overflow(folio), folio);
+	VM_WARN_ON_FOLIO(folio_ref_count(folio) <= 0, folio);
 	folio_ref_inc(folio);
 }
 
diff --git a/mm/filemap.c b/mm/filemap.c
index ebac2fb355b65..8f37f16039422 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3488,6 +3488,8 @@ static struct folio *next_uptodate_folio(struct xa_state *xas,
 			continue;
 		if (!folio_try_get(folio))
 			continue;
+		if (unlikely(folio_ref_count_over_limit(folio)))
+			goto skip;
 		/* Has the page moved or been split? */
 		if (unlikely(folio != xas_reload(xas)))
 			goto skip;
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index c9b40d69ff1fd..1acb9aaaddba1 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3349,10 +3349,21 @@ void remove_migration_pmd(struct page_vma_mapped_walk *pvmw, struct page *new)
 	unsigned long haddr = address & HPAGE_PMD_MASK;
 	pmd_t pmde;
 	swp_entry_t entry;
+	struct folio *folio = page_folio(new);
 
 	if (!(pvmw->pmd && !pvmw->pte))
 		return;
 
+	if (!folio_test_anon(folio) && unlikely(folio_ref_count_over_limit(folio))) {
+		/* Leave the file mapping absent so it can be faulted in. */
+		pmd_clear(pvmw->pmd);
+		if (arch_needs_pgtable_deposit())
+			zap_deposited_table(mm, pvmw->pmd);
+		update_hiwater_rss(mm);
+		add_mm_counter(mm, mm_counter_file(&folio->page), -HPAGE_PMD_NR);
+		return;
+	}
+
 	entry = pmd_to_swp_entry(*pvmw->pmd);
 	get_page(new);
 	pmde = mk_huge_pmd(new, READ_ONCE(vma->vm_page_prot));
diff --git a/mm/memory.c b/mm/memory.c
index 35a9457042bad..697a0a019c479 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -919,6 +919,8 @@ copy_present_page(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 /*
  * Copy one pte.  Returns 0 if succeeded, or -EAGAIN if one preallocated page
  * is required to copy this pte.
+ * Returns -ENOMEM if the file folio refcount is too high and the PTE must
+ * not be copied.
  */
 static inline int
 copy_present_pte(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
@@ -950,6 +952,17 @@ copy_present_pte(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 		}
 		rss[MM_ANONPAGES]++;
 	} else if (page) {
+		if (unlikely(folio_ref_count_over_limit(folio))) {
+			/*
+			 * VM_MIXEDMAP may contain pages inserted by a driver at mmap
+			 * time, with no fault handler to restore a missing PTE.
+			 */
+			if (dst_vma->vm_flags & VM_MIXEDMAP)
+				return -ENOMEM;
+			/* Preserve uffd-wp protection when faulting the page back in. */
+			pte_install_uffd_wp_if_needed(dst_vma, addr, dst_pte, pte);
+			return 0;
+		}
 		folio_get(folio);
 		page_dup_file_rmap(page, false);
 		rss[mm_counter_file(page)]++;
@@ -1085,8 +1098,9 @@ copy_pte_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 		/*
 		 * If we need a pre-allocated page for this pte, drop the
 		 * locks, allocate, and try again.
+		 * Other errors abort the copy after releasing the page table locks.
 		 */
-		if (unlikely(ret == -EAGAIN))
+		if (unlikely(ret < 0))
 			break;
 		if (unlikely(prealloc)) {
 			/*
@@ -1114,7 +1128,7 @@ copy_pte_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 			goto out;
 		}
 		entry.val = 0;
-	} else if (ret == -EBUSY) {
+	} else if (ret == -EBUSY || ret == -ENOMEM) {
 		goto out;
 	} else if (ret ==  -EAGAIN) {
 		prealloc = page_copy_prealloc(src_mm, src_vma, addr);
@@ -1837,6 +1851,8 @@ static int insert_page_into_pte_locked(struct vm_area_struct *vma, pte_t *pte,
 	if (!pte_none(ptep_get(pte)))
 		return -EBUSY;
 	/* Ok, finally just insert the thing.. */
+	if (unlikely(folio_ref_count_over_limit(page_folio(page))))
+		return -EOVERFLOW;
 	get_page(page);
 	inc_mm_counter(vma->vm_mm, mm_counter_file(page));
 	page_add_file_rmap(page, vma, false);
@@ -4340,6 +4356,9 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct page *page)
 	if (unlikely(PageHasHWPoisoned(page)))
 		return ret;
 
+	if (unlikely(folio_ref_count_over_limit(page_folio(page))))
+		return VM_FAULT_SIGBUS;
+
 	/*
 	 * Archs like ppc64 need additional space to store information
 	 * related to pte entry. Use the preallocated table for that.
@@ -4394,6 +4413,9 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct page *page)
  * @page: The first page to create a PTE for.
  * @nr: The number of PTEs to create.
  * @addr: The first address to create a PTE for.
+ *
+ * For file mappings, the caller must check folio_ref_count_over_limit()
+ * before installing PTEs.
  */
 void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		struct page *page, unsigned int nr, unsigned long addr)
@@ -4520,6 +4542,10 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 	if (likely(!vmf_pte_changed(vmf))) {
 		struct folio *folio = page_folio(page);
 
+		if (page == vmf->page && unlikely(folio_ref_count_over_limit(folio))) {
+			ret = VM_FAULT_SIGBUS;
+			goto unlock;
+		}
 		set_pte_range(vmf, folio, page, 1, vmf->address);
 		ret = 0;
 	} else {
@@ -4527,6 +4553,7 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 		ret = VM_FAULT_NOPAGE;
 	}
 
+unlock:
 	pte_unmap_unlock(vmf->pte, vmf->ptl);
 	return ret;
 }
diff --git a/mm/migrate.c b/mm/migrate.c
index ec2960712170c..45e875137dc1d 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -208,6 +208,18 @@ static bool remove_migration_pte(struct folio *folio,
 		}
 #endif
 
+		if (!folio_test_anon(folio) && !folio_test_hugetlb(folio) &&
+		    unlikely(folio_ref_count_over_limit(folio))) {
+			/* File contents remain available for a later fault. */
+			pte_t old_migration_pte = ptep_get(pvmw.pte);
+			pte_clear(vma->vm_mm, pvmw.address, pvmw.pte);
+			pte_install_uffd_wp_if_needed(vma, pvmw.address,
+						      pvmw.pte, old_migration_pte);
+			update_hiwater_rss(vma->vm_mm);
+			dec_mm_counter(vma->vm_mm, mm_counter_file(&folio->page));
+			continue;
+		}
+
 		folio_get(folio);
 		pte = mk_pte(new, READ_ONCE(vma->vm_page_prot));
 		if (folio_test_hugetlb(folio))
diff --git a/mm/swap.c b/mm/swap.c
index 8fde1a27aa482..7be7f87fc08e0 100644
--- a/mm/swap.c
+++ b/mm/swap.c
@@ -150,6 +150,32 @@ void put_pages_list(struct list_head *pages)
 }
 EXPORT_SYMBOL(put_pages_list);
 
+bool folio_ref_count_over_limit_slowpath(struct folio *folio,
+		unsigned int ref_count)
+{
+	if (ref_count >= FOLIO_REF_COUNT_ADMIN_LIMIT)
+		goto over_limit;
+	/* Background threads must not consume admin reserves. */
+	if (current->flags & PF_KTHREAD)
+		goto over_limit;
+	/* Neither must interrupt contexts on behalf of the interrupted task. */
+	if (!in_task())
+		goto over_limit;
+	/* Capability checks are not safe with IRQs disabled. */
+	if (irqs_disabled())
+		goto over_limit;
+	/* Use the task's credentials, which filesystem overrides cannot change. */
+	if (has_capability_noaudit(current, CAP_SYS_RESOURCE))
+		return false;
+
+over_limit:
+	pr_warn_ratelimited("folio:%p refcount:%d mapcount:%d mapping:%p index:%#lx reached refcount limit\n",
+			    folio, (int)ref_count, folio_mapcount(folio),
+			    folio_mapping(folio), folio->index);
+	return true;
+}
+EXPORT_SYMBOL_GPL(folio_ref_count_over_limit_slowpath);
+
 typedef void (*move_fn_t)(struct lruvec *lruvec, struct folio *folio);
 
 static void lru_add_fn(struct lruvec *lruvec, struct folio *folio)
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 0a5c1dc97f62a..3cc74edcc9965 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -111,6 +111,10 @@ int mfill_atomic_install_pte(pmd_t *dst_pmd,
 
 	folio = page_folio(page);
 	if (page_in_cache) {
+		if (unlikely(folio_ref_count_over_limit(folio))) {
+			ret = -ENOMEM;
+			goto out_unlock;
+		}
 		/* Usually, cache pages are already added to LRU */
 		if (newly_allocated)
 			folio_add_lru(folio);
-- 
2.50.1

