Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266561;
	b=qfpDnSvhwH4xoApYpcNROyRgVIZzmkHPZm0D6J+Em64kJ5Ae60b0t2krXoT8hsZHzrWp
	 YAs83l0CZCKdgiRV55QxGA6hEEY0OSdFPiIAdKcYNUhq+AGgsXm+zFJ+OgporzYbbyDpl
	 DVqhk1cxzrdDWE+Urpt58Ozfjjc0IUE5CnmuLOuu72fWKFOTCeywPYqNec7blKRmf1X5q
	 LjloMNhT7kaWZomnvibm35rs9TQAb5mUAlPE+GvUsZasKI01wpRodjVJz1CUl/j2KSHT9
	 Wf8E2zYoFwj1NNdmhLE1O9AtPjw17OZZhd49rgHo8CoyX8l4v4V0AapXjl8K8ClgNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266561;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0qqKE+E5NXPYb+HEImumfAQyvIrgQb4oy4HO9UuqPjM=;
	b=lZHCC8opgtsqGO6hvYpNRzctogdV69fnVV4eNj/GSHbvXCK06jFSYp8CNZT+6blu9vhV
	 3Y9a5CQ26zwkhtMInFK7V5mOl6ip2FZykHafEyu1/x48gat2SF5rDDcm8a5MODCiwYWAo
	 sPyiE5oTTqJKVV79ZISTX1ewxeJfYyL1WVtfWoOMg6AASdfyijg24hCrwSDR+R88CWdPo
	 81FzEn1++Z7ya71VI7Xz8LMyOM0EnoqbgjnA/Q9bMVhK8R9oRp5r6ynXlkEVOX7md4Q6E
	 cf8icbmSZpe5Pezd++yTNuxOAxctl8XvSgtGNgsuHc0/N+ZPwoiivReGWozE8VZOcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SmHTgrsd;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3852606A692;
	Mon, 14 Dec 2026 16:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3852606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SmHTgrsd
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 63847143D;
	Mon, 14 Dec 2026 08:42:37 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 869DE3F628;
	Mon, 14 Dec 2026 08:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266560; bh=p+HqxHPa+9VpbuHPw9QVVLp8nARIwAjlGbYq5UELna0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SmHTgrsdMk56WeuSuLxyxNqTWSE+hGA+Ygarh9BcVPV91nzrDVyv2h28798/q8kYh
	 gWVZhjxlMCVkD0XODOyl7M74OHcx8RLvnSu9u7Ee+QKJbUxWIN1ufSxwcy+ialPhW/
	 Qc/ED5Mg6LnzJodV0j0f+aAeja24E8VdUKn70C78=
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
Subject: [PATCH v1 10/14] mm: Introduce restore_ptes() for reclaim rollback
Date: Mon, 14 Dec 2026 16:41:50 +0000
Message-ID: <20261214164156.176202-11-ryan.roberts@arm.com>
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

Reclaim can clear present PTEs and then restore them under the same page
table lock if unmapping fails. This rollback can leave old translations
in the TLB, so give architectures a way to restore the original layout
if the architecture supports multiple layouts (e.g. page vs contpte
mappings for arm64).

Require restore_ptes() to match the preceding clear and take its
unmodified return value. Default to set_ptes() and use the new helper
for present PTEs in the anonymous reclaim rollback path.

arm64 will override this new helper in the next commit.

Fixes: 354dffd29575c ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 include/linux/pgtable.h | 27 +++++++++++++++++++++++++++
 mm/rmap.c               |  7 ++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 8ea9c4b8395c..231567806650 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -930,6 +930,33 @@ static inline pte_t get_and_clear_ptes(struct mm_struct *mm, unsigned long addr,
 	return get_and_clear_full_ptes(mm, addr, ptep, nr, 0);
 }
 
+#ifndef restore_ptes
+/**
+ * restore_ptes - Restore a batch of PTEs after clearing them.
+ * @mm: Address space the pages are mapped into.
+ * @addr: Address of the first page in the range.
+ * @ptep: Page table pointer for the first entry.
+ * @pte: Unmodified PTE returned by the matching clear.
+ * @nr: Number of entries to restore.
+ *
+ * Restore the exact range cleared by get_and_clear_ptes() or by
+ * get_and_clear_full_ptes() with full set to 0. Pass the same @mm, @addr,
+ * @ptep and @nr as for the clear. All entries must still be non-present.
+ * Before the clear, the entries must have been identical apart from their
+ * PFNs and young and dirty bits.
+ *
+ * May be overridden by the architecture.
+ *
+ * Context: The caller holds the same page table lock continuously from the
+ * clear through the restore.
+ */
+static inline void restore_ptes(struct mm_struct *mm, unsigned long addr,
+		pte_t *ptep, pte_t pte, unsigned int nr)
+{
+	set_ptes(mm, addr, ptep, pte, nr);
+}
+#endif
+
 #ifndef clear_full_ptes
 /**
  * clear_full_ptes - Clear present PTEs that map consecutive pages of the same
diff --git a/mm/rmap.c b/mm/rmap.c
index 7fb38703faa2..aff7ab59ebc7 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2390,7 +2390,12 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 		} else if (folio_test_anon(folio)) {
 			if (!ttu_anon_folio(vma, folio, page, address,
 					    pvmw.pte, pteval, nr_pages)) {
-				set_ptes(mm, address, pvmw.pte, pteval, nr_pages);
+				if (pte_present(pteval))
+					restore_ptes(mm, address, pvmw.pte,
+						     pteval, nr_pages);
+				else
+					set_ptes(mm, address, pvmw.pte, pteval,
+						 nr_pages);
 				goto walk_abort;
 			}
 
-- 
2.43.0

