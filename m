Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266546;
	b=NsGbFLXhZ73Oqu5QLRq6TChzXqvSH94TR2T+mGWGeY8iGUodZaR3QDD54oJkPBQdJiLK
	 7jPHPMrG4CW9lefHVYoM4HMDhhidFvmzBABWpthgzuMEkjDjoGhVA/xd/bWkbTPlEznWF
	 +cEIaIaSCgWLSXEZ7iX94GhYLZMvxJujNgEXkj+vx4os+HB5eo4nhVDWvuCQy87oTxatS
	 RjBZq7JLS/byOQH5vNZBI0C2UlvDDm+3X/6n9kgnFijTBrLcS4511aD3NE/fKwp/tBvlr
	 nX/swvxKezdpzauH63QHH3TOcizvvMSblBhT+mlQU2RL5j82PXzWoaz/u2VtzkyhaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266546;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVU/UgS/C4Gb8Vfy0hrS3kJOMIUq4X5iRETXRDmqelg=;
	b=ebl37iYMU6ivLev6k6VZh23Nwqpv2/Jvaahs/5xDErDNTeuCXrInCT6nevGq/87Ib8yO
	 KHtna4pGhQrKTSBbQL7F2u45TbG/3p3ahKqrBT798ZmIW949JWrYp3xvslWNj9PPjuJfD
	 u+UoR5ZDsSaDjr4TlWBJxrL6dTYWrCJzuOZR4uk7bt+xcoh/PcVVjg/amQBHeaAp7mRAj
	 0MQ/yorj5IP/tcnG6tH69ufa33J44/GV8jUNm5mzPL96oF7KEvgXQ6YYqC8t6Hb9dB3Rw
	 KnEEjBTpC3SPEtFGn1KBkmjV35Z72Fosffxg6Evb3c27rse0P/XnZMbujMGidAlx0wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KJMN1YGr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76B21606A32E;
	Mon, 14 Dec 2026 16:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B21606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KJMN1YGr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5237B1764;
	Mon, 14 Dec 2026 08:42:23 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 76CD23F8C6;
	Mon, 14 Dec 2026 08:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266546; bh=ErxayDhTiLMaYaNt/GWi6/gzgEV7/AdbDU/o/sphYnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KJMN1YGr43eheQqMnoLBRCcIsk/isuSOfaVX6e82Iv/+wkk8Kcsdc67+34MiVIplB
	 H2wExlW+7zTArNrUj6OjiGKtGJSS6VlaTDQNWOEPvOtFieU+xXPNQeI/az9+D1NeRC
	 N5rdXLc+inWDJFimBuIPfF194vWs4jurwLSA+Spw=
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
Subject: [PATCH v1 05/14] mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs
Date: Mon, 14 Dec 2026 16:41:45 +0000
Message-ID: <20261214164156.176202-6-ryan.roberts@arm.com>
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

MADV_DONTNEED can clear a huge PTE and release its page-table lock
before mmu_gather flushes the old translation. For a private hugetlb
VMA, the lock that would serialize a fault against the unmap lives in
the reservation map. A private MAP_NORESERVE mapping can have no
reservation map, so a fault can acquire the page-table lock, find the
PTE empty and install a new mapping while the old translation is still
cached. A userfaultfd fill can do the same.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Fixes: 3a47c54f09c4 ("hugetlbfs: revert use i_mmap_rwsem for more pmd sharing synchronization")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/hugetlb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..8ace76d4b77c 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6239,6 +6239,8 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 */
 	if (unlikely(userfaultfd_wp(vma) && pte_is_uffd_wp_marker(vmf->orig_pte)))
 		new_pte = huge_pte_mkuffd(new_pte);
+
+	sync_tlb_flush_for_bbm_range(vma, vmf->address, huge_page_size(h));
 	set_huge_pte_at(mm, vmf->address, vmf->pte, new_pte, huge_page_size(h));
 
 	hugetlb_count_add(pages_per_huge_page(h), mm);
@@ -6790,11 +6792,11 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	if (wp_enabled)
 		_dst_pte = huge_pte_mkuffd(_dst_pte);
 
+	sync_tlb_flush_for_bbm_range(dst_vma, dst_addr, size);
 	set_huge_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte, size);
 
 	hugetlb_count_add(pages_per_huge_page(h), dst_mm);
 
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 	if (!folio_in_pagecache)
-- 
2.43.0

