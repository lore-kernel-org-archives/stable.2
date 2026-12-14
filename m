Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266553;
	b=zI6RDiuBWz6NQGdGDgp841JbP4x4GyYbYJlmechOhf7H5WAjZ3DvWamP/JBdQ1fDi+VE
	 7nIw6M73I7RSIu8onN2JBa9txrMrsjukQouVhAVCTghapwfgI27g4uO59LfAvTllO5IVh
	 ko/9vLvqe1trEtRora7j606NU0zxMfvMV40cr+auyYuCjveokrhNXwzqZDm329U0EO90K
	 6j7R2MOthTmpIHPvp1MUs1ek6Ee73cQ7dBFysn5hDauy/1f4yNP87PsODEI0PdQN+yBpX
	 CevSNS1wcSo1ogdk3CyPIi7WRBcKjD8h2lriSmi24WIFiDmrcgpgvwZuiWIB4MRcN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266553;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wv03ffUKZAyuRP7Ygl/4AJcw3PhtY0aKi5xaDD7RRvY=;
	b=3k+jJCkzkcC7UjLYVI6rfXTEGCv4efiXVYXZnmINAJo51VNT4gBHS+Br/ECnu6/3vQDV
	 BkUVqWuHqb9nRJxLhnBhi6vf7BCnvkM8y/aF45jJZZUqzESwLTJKe+nkWrHWDB5vSDdqd
	 xxn9soC6giyODN5XFFFoYxRB4CkevoTvO7FqbnFmOGn/adgWehLMZI7QRfHHoIj5DVIT4
	 zOxdYz/k2l63mcZOPhgZMS19UkW9KtgpseRt6OC4AgwdHaeymb6qv+4Hf1DlsED7PiRZq
	 jpOmyxkUvUNRitMPEhhrUhQWzWghXv975HRbFkmuCZovxXXBcsT4UWKXqH4Pz/fme7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fpBk3E90;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC4C4606A693;
	Mon, 14 Dec 2026 16:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4C4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fpBk3E90
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01B801758;
	Mon, 14 Dec 2026 08:42:29 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 26A2B3F628;
	Mon, 14 Dec 2026 08:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266551; bh=TpjTeHIlhChGlzoo/Qx8evbN6f/eLmu4HKP3q244Y7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fpBk3E902UUGc733G9tK2pcSSoX3dqEvKDLPD6zVvfGZP7wp4yJbUxIyb+avYrvWj
	 M27CJPE//PPzj0NDqlrvNv8HwKTwhphxFiiwBIIHA/J+0375Q5X9xTqKQMT9sNGUKn
	 8qpB13G0k+pXH753XzVwKolY3vtb5o1IHDTO5DVA=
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
Subject: [PATCH v1 07/14] mm/migrate_device: synchronize pending TLB flushes before filling an empty entry
Date: Mon, 14 Dec 2026 16:41:47 +0000
Message-ID: <20261214164156.176202-8-ryan.roberts@arm.com>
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

Device migration can install a page at an anonymous address even if it
finds the PTE or PMD empty. For example, MADV_DONTNEED may have cleared
the entry and released the PTL while its TLB flush is still pending. A
CPU may therefore still use the old mapping.

The replacement can be a device-private entry. A CPU that walks the page
table will fault on that entry, but a CPU with the old translation
cached can still access the previous page. If the device page later
migrates back to RAM, the kernel can install a present entry for a
different page without flushing the old translation.

These races can violate arm64's BBM requirement (see R_WHZWS, Arm ARM
DDI 0487 M.c, D8.17.1). It is understood that other architectures are
immune.

Call sync_tlb_flush_for_bbm_range() in these paths. If the arch opts in,
flush the extent if the VMA has any pending tlb flushes.

Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/migrate_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index dd03f6a6f667..45964cf680e1 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -935,6 +935,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 	} else {
 		pgtable_trans_huge_deposit(vma->vm_mm, pmdp, pgtable);
 		mm_inc_nr_ptes(vma->vm_mm);
+		sync_tlb_flush_for_bbm_range(vma, addr, HPAGE_PMD_SIZE);
 	}
 	set_pmd_at(vma->vm_mm, addr, pmdp, entry);
 	update_mmu_cache_pmd(vma, addr, pmdp);
@@ -1138,6 +1139,8 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
 	if (flush) {
 		flush_cache_page(vma, addr, pte_pfn(orig_pte));
 		ptep_clear_flush(vma, addr, ptep);
+	} else {
+		sync_tlb_flush_for_bbm_range(vma, addr, PAGE_SIZE);
 	}
 	set_pte_at(mm, addr, ptep, entry);
 	update_mmu_cache(vma, addr, ptep);
-- 
2.43.0

