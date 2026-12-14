Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266541;
	b=Eal8Wgvqr8jbCQz5vqszvkOMgHt8/+h7jxl1tMymlppLJ1eCXkfmqbzmM6JdP0TiG3gN
	 MurOH0x1mTpJGV70G8dUIab8JHGF2KNgDIdVL9w16JLFdno4j9IFgkv6yTFMhYwj01T/+
	 NpWQS14J16h2723ktzz5CmisBSG73pGVlhpHILDmc+dSUOlRVOzAW2Ezm7N2gJ7xMEWVh
	 8qAn7bor/op/fUZeOtMhD09FOPDipjXIMhHsj4IyZU7RvTFEXuW5Nsc2WkfY8SbUSFNcJ
	 hQUHnjKqmcSVKVckd6hykf9pqHs7UPm94//5Ms7Qz07inoB/VvFCtyjpqDLQXJsj/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266541;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QletNwN0WqBQXn+6QqaQXtNrAbcWjiq575x3PQ2yUoA=;
	b=tTYz7q+6s+/W1skztaDPVKSo9r6LvAyfn03M5j9WIJSouGLSSfeLFWow0604OqmFZG3q
	 0dgL2BywILWjPC63GXRMStYZ3nGRiL5rx1CDDcgAMwYfsBAq8ejKhfS/IjEZwSfW66Pnx
	 kOzcfbHWl8PwJk+/TUlxmBWGsu12zHB91ssCqGZNcO2JbKxbDZUB5/Xg7vpxY27yxVHy9
	 QrtmMvq0vZ2wxycsebekb5rwHJI159qEEjdWkcBeX7fueOQM+MduFqu8cCLVXnVZrifAr
	 LbKi+zr8R/bf1tVF7YpXkND55lL23b7Rv6Ob+svGPoSDHvtw2OBd3BWUZBzdEq0BLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VL3N3rY1;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC69060A380E;
	Mon, 14 Dec 2026 16:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC69060A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VL3N3rY1
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A27681476;
	Mon, 14 Dec 2026 08:42:17 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C60EC3F628;
	Mon, 14 Dec 2026 08:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266540; bh=7Pf/7iXxDUm3G0syGdoYDxaFQfIBzo3ljgqTMhYSr2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VL3N3rY1WJ5flrLoLK6O7nHngdUvkN/uNMhqPVDpE0iOKKlWO5N5g/Yn/2c7Wrnvj
	 X8M0QNzWtDycJPdLkR4f1NCXBjN+ERq+flLRGHmXc8yHngkQwDOy5D33nlJWorPfJb
	 OajR7nL1cSZ8gyQria30P6IVByGJXPkU9ZTB5xzI=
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
Subject: [PATCH v1 03/14] mm: synchronize pending TLB flushes before installing page tables
Date: Mon, 14 Dec 2026 16:41:43 +0000
Message-ID: <20261214164156.176202-4-ryan.roberts@arm.com>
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

A PMD may be none while translations through its previous entry are
still cached. Zapping a huge PMD can leave its invalidation in an
mmu_gather after dropping the PMD lock. Reclaiming an empty PTE table
can similarly clear the PMD and defer the invalidation. Either way,
pmd_install() can acquire the lock and link a new PTE table before the
old translations have been invalidated.

For most architectures, this is not a problem (actually in general it
could lead to loss of coherency if different CPUs transiently translate
the same VA to different PAs, but I think the only way this particular
race can be triggered is via a syscall (e.g. MADV_DONTNEED) which
doesn't guarantee coherency if user space concurrently accesses the
memory the syscall is operating on).

But arm64 requires break-before-make (BBM) here (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1).

Introduce ARCH_NEEDS_TLB_FLUSH_FOR_BBM and sync_tlb_flush_for_bbm(). If
the arch opts in, flush the mm if it has any pending tlb flushes when we
install the table. Apply the same check when linking a PMD table on
architectures that can zap a transparent huge PUD.

This could have been done more optimally if pmd_install() had the VMA
and VA, but it's a lot of churn to add those, so let's live with
flushing the whole mm here, on the assumption that installing a PTE
table is fairly rare, and racing a concurrent flush is even rarer.

Fixes: af07484863e0 ("ARM64: mm: THP support.")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/Kconfig              |  8 ++++++++
 include/linux/mm_inline.h | 24 ++++++++++++++++++++++++
 mm/memory.c               |  3 +++
 3 files changed, 35 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..d06e2e264a05 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -1110,6 +1110,14 @@ config HAVE_ARCH_HUGE_VMALLOC
 	depends on HAVE_ARCH_HUGE_VMAP
 	bool
 
+config ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+	bool
+	help
+	  For architectures like arm64, which require break-before-make
+	  semantics when changing a page-table entry. This ensures any pending
+	  TLB invalidation is completed before installing a replacement present
+	  page-table entry.
+
 config ARCH_WANT_HUGE_PMD_SHARE
 	bool
 
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 034575d7c5ea..7009d24f7e1b 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -11,6 +11,10 @@
 #include <linux/leafops.h>
 #include <linux/page_idle.h>
 
+#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+#include <asm/tlbflush.h>
+#endif
+
 /**
  * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
  * @folio: The folio to test.
@@ -821,6 +825,26 @@ static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
 	return atomic_read(&mm->tlb_flush_pending) > 1;
 }
 
+/**
+ * sync_tlb_flush_for_bbm() - Synchronize an address space for break-before-make
+ * @mm: Address space.
+ *
+ * A non-present page-table entry can still have a cached translation if the
+ * thread that cleared it dropped the page-table lock before flushing. On
+ * architectures requiring break-before-make, flush the whole mm before setting
+ * replacement ptes if the mm has a pending invalidation.
+ *
+ * Context: The caller must hold the page-table lock protecting the entries
+ * until the replacement is installed.
+ */
+static inline void sync_tlb_flush_for_bbm(struct mm_struct *mm)
+{
+#ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
+	if (unlikely(mm_tlb_flush_pending(mm)))
+		flush_tlb_mm(mm);
+#endif
+}
+
 #ifdef CONFIG_MMU
 /*
  * Computes the pte marker to copy from the given source entry into dst_vma.
diff --git a/mm/memory.c b/mm/memory.c
index bf132a3bef2e..20a4b10a374e 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -427,6 +427,7 @@ void pmd_install(struct mm_struct *mm, pmd_t *pmd, pgtable_t *pte)
 	spinlock_t *ptl = pmd_lock(mm, pmd);
 
 	if (likely(pmd_none(*pmd))) {	/* Has another populated it ? */
+		sync_tlb_flush_for_bbm(mm);
 		mm_inc_nr_ptes(mm);
 		/*
 		 * Ensure all pte setup (eg. pte page lock and page clearing) are
@@ -7181,6 +7182,8 @@ int __pmd_alloc(struct mm_struct *mm, pud_t *pud, unsigned long address)
 
 	ptl = pud_lock(mm, pud);
 	if (!pud_present(*pud)) {
+		if (IS_ENABLED(CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD))
+			sync_tlb_flush_for_bbm(mm);
 		mm_inc_nr_pmds(mm);
 		smp_wmb(); /* See comment in pmd_install() */
 		pud_populate(mm, pud, new);
-- 
2.43.0

