Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266538;
	b=JHs5KGPHRjvpeWdUfmDdr6wL0N6Odn48aHLTIO7Z3r1FyqkFSWvakWu4I+2Ak/r4Crm2
	 H12PGU6b+lXMQQtdWo75RdaPYh43n6FMdpVOYtuhOZD3/hGBiNk7Lc4HcSc/L+qlRTwQf
	 FGaYsoRltArgC4gK+A1e7dJJ98GI9wzO9iI28ncULCuyGXDgau7uSwHvErXebOddmmDhb
	 gblBqO+3TQN4YrSniUoJvFaQ/2rMNZpurIS7jxU1Sx5y+RQHQ0t/mYOsnmWUD1ZZEhU/Y
	 AU83z/NI/VFNu1ZwuAhuq/LU3aMGIpU2IIP9ST5avEXfOZ0GvK7ERtqS8vQl7d4Jjfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266538;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bNwcsx9c2Nv92WhZDq2RR8lZpSxeAn5QegKi3rGWhOk=;
	b=46c1w6B1tqSzzUt0eyNNRaO+e01YS21ArijzfE7x5TAs5i0JeF4X9LDYxJLLCVHeBE81
	 ZAHtcIhXQT6lBxGyPIrT96FpyPC4pVxdq1ahbpEa4XGinMt/0HrUCO6elE8rHzlIHtLKi
	 x36/CNkcSYOwsLiv7YNvLOX5vtYcpLqb7Nq+eLiaO4/BX45oKneVCEg4IQBqof+ePSz+H
	 HsaR2soYJCrUl5G0bKSvpXydk/Z4+mY627vrKkA24v5kunAgArnmN3CGvJvo4KToGUI34
	 8bKeO98AwwKeytH+9DC8dbwAReS8cCNOWSwWtf0ICA2PwjH6FA8krmIEbfbKbDioIYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QZwI3a2O;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35402606A6A7;
	Mon, 14 Dec 2026 16:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35402606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QZwI3a2O
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C8D7B176B;
	Mon, 14 Dec 2026 08:42:14 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EDDD23F628;
	Mon, 14 Dec 2026 08:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266537; bh=VWoax2HIkCLA+mrMKea8fbTWZ7nKrVEzKD/QveOKHA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QZwI3a2OyPX2rH+ddJ56yrH9/v6KzLAkwVKY8odH+KBZ98zPTfpiKMEDXYNC0x4SF
	 4SIsrWPENcdJG4G+cVUgP9S0cVlzBFLuGgMg6ReBO3YltxqefR36L4KIERLCH5g710
	 +kPWfsFKn/VqMjnwWpFcqflfKFWziz/9ePKkiKW0=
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
Subject: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch before filling private shmem PTEs
Date: Mon, 14 Dec 2026 16:41:42 +0000
Message-ID: <20261214164156.176202-3-ryan.roberts@arm.com>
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

Reclaim can clear a read-only PTE mapping that maps a shmem folio and
release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
zero page. Neither operation needs the old shmem folio's lock, so either
can complete before reclaim flushes the old translation.

On x86 and arm64, a thread can therefore read the old shmem data even
after the ioctl has returned and another thread sees the new contents.
On arm64, installing the replacement PTE before the old translation has
been invalidated can also violate break-before-make requirements.

CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
=======================  =======================  ======================
                                                  Cache VA -> A (RO).
Clear the PTE for A.
Batch the TLB flush.
Drop the PTL.
                         UFFDIO_COPY takes PTL.
                         Find the PTE empty.
                         Install VA -> B.
                         Drop PTL and return.
                                                  Load VA through the
                                                  cached mapping to A.
Flush the reclaim batch.

Call flush_tlb_batched_pending() under the destination PTL before
installing the anonymous copy or the zero page in a file-backed VMA.
Taking the same PTL that reclaim released makes its pending batch
visible, so the old translation is invalidated before the replacement
PTE is published.

Fixes: 5b51072e97d5 ("userfaultfd: shmem: allocate anonymous memory for MAP_PRIVATE shmem")
Cc: <stable@vger.kernel.org>
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 mm/userfaultfd.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 24002aeb19c3..cad4af2e46eb 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -321,6 +321,18 @@ static bool mfill_file_over_size(struct vm_area_struct *dst_vma,
 	return offset >= max_off;
 }
 
+static void mfill_sync_tlb(struct vm_area_struct *vma, bool page_in_cache)
+{
+	/*
+	 * Reclaim can unmap a shmem folio and defer its TLB flush. A private
+	 * UFFDIO_COPY or UFFDIO_ZEROPAGE bypasses that folio's lock. Flush
+	 * before mapping the anonymous copy or the zero page so CPUs cannot
+	 * still read the old folio through a cached translation.
+	 */
+	if (!page_in_cache && vma->vm_file)
+		flush_tlb_batched_pending(vma->vm_mm);
+}
+
 /*
  * Install PTEs, to map dst_addr (within dst_vma) to page.
  *
@@ -395,12 +407,12 @@ static int mfill_atomic_install_pte(pmd_t *dst_pmd,
 	 */
 	inc_mm_counter(dst_mm, mm_counter(folio));
 
+	mfill_sync_tlb(dst_vma, page_in_cache);
 	set_pte_at(dst_mm, dst_addr, dst_pte, _dst_pte);
 
 	if (page_in_cache)
 		folio_unlock(folio);
 
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
 out_unlock:
@@ -649,8 +661,9 @@ static int mfill_atomic_pte_zeropage(struct mfill_state *state)
 		ret = -EFAULT;
 		goto out_unlock;
 	}
+
+	mfill_sync_tlb(dst_vma, false);
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
-	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
 	ret = 0;
 out_unlock:
-- 
2.43.0

