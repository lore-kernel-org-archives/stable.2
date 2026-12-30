Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660628;
	b=QWknWbnLywnDjQZjba+ivY4Br+YqxT2btwm0h3174370uquEMsHYb4pfZ1abbkf8IOyb
	 ZbsaN7Z7fYJ8nPR99ShRttpvo17YQMccBjYGp7q1ETkS/iT3HBh+fAh+HsKnupT8PBSeB
	 m21rf/xEhkhnmsnPE6+eTCfq4XQiajZ94tJSrMlBmVngbZlE6StIGB3dWwAgbMIhTDBET
	 hK1tukRQZy+yZql8yaEXJ2UMDavGWtAvhzWMxwgPAkKpvxNCSUHSzYqWFf8q/yarDm/0B
	 O2/HTQFSRklM1q1ymPZQPF/3YQfQtey1+ow6pwErU0yJFegSTmgbRYODXGc+hCC9Wsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660628;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=VqMAYOopwE4QW4ZI7QDBHja/3hk4Rf5UcMz/7j/XZTk=;
	b=JrScVhxECUUvNBFqDFWDsKNPzYl9+v8+uDNLEoqwj0hznN/vClVP+4WRdXT3L3ovdfCy
	 LtE+W4nuZPT8040VEEd3ayEvz2CLUJNnSu/5XKeHqIwbvRRSytk6puSK6SoFafCSZbB9w
	 VrvbmeHvtaelc8R3J4DwHJsf9vLp3thsxLfR3wuNLbYEsopwUWvYtfT3y6iynBILTgw90
	 ESnmHqwHf9CGrZFZwZHwXVj8js9P7gWlfyO9W0GMQwjHSgNCzIY91EBeD2xLw+UBb6BVt
	 h5ApBP0tpgPHVlS3cMWEFvSVJzrENFP+MRVlPCb6o+MrK5Amt/rt3tziIBMiatLh5HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Fm7q7kql;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E36B606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 19:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E36B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Fm7q7kql
Received: from abreu (ip-095-090-243-043.vkd79.pools.vodafone-ip.de [95.90.243.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 57BF44C1511A21;
	Wed, 30 Dec 2026 20:56:14 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH] mm/khugepaged: Allocate deposit table after checking for exiting mm
Date: Wed, 30 Dec 2026 20:56:00 +0100
Message-ID: <20261230195600.30336-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798660575; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=VqMAYOopwE4QW4ZI7QDBHja/3hk4Rf5UcMz/7j/XZTk=; 
	b=Fm7q7kqlvfr5c4Fvlj5TfznAxTY8PE/UXnYGL6NiXko8H1EY9iHmjAyouH6gbPaRDeKijq3LxcqL
	YYJYwbvOV0k1FuQW1PLDVZ4WnRpt50Gb28hLD6qbeFzog1GtcIeJDpgTk3RsqzyNeEkChKXJSl3PQZ
	Ep65xB5WfEtwScZbwlue8j5DdwT2P/QNz2GvdPQ3esKj9OIu2b/K3N5HzrRG2s45M9Rc5whvrabIJa
	2YWbpzrQyX4hS5AbnMIEqLSBGtdSGg8MkzMIkXaTw/uGGzaZ8Rt0aTXnKhdhFYLch0bT6lXWx1aads
	b1c4NmQpRnm8lZAj01xLNP6TYjRlEEZQ==

On an IBM S822LC (8335-GCA, POWER8, hash MMU, 64 KB pages) an exiting
process hit the reference count check for page table fragments:

    [309062.005052] kernel BUG at arch/powerpc/mm/pgtable-frag.c:122!
    [309062.005237] Oops: Exception in kernel mode, sig: 5 [#1]
    [309062.005255] LE PAGE_SIZE=64K MMU=Hash  SMP NR_CPUS=2048 NUMA PowerNV
    […]
    [309062.005876] NIP [c00000000009643c] pte_fragment_free+0x50/0x108
    [309062.005899] LR [c00000000073ee60] zap_huge_pmd+0x35c/0x3c0
    [309062.005915] Call Trace:
    […]
    [309062.005966] [c0000092defe3980] [c000000000668af4] __zap_vma_range+0x540/0x7a8
    [309062.006052] [c0000092defe3a50] [c0000000006692f0] unmap_vmas+0x98/0x1b0
    [309062.006138] [c0000092defe3ae0] [c00000000067d8ac] exit_mmap+0x104/0x568
    [309062.006156] [c0000092defe3c60] [c000000000181634] __mmput+0x5c/0x170

Since commit eb823057e092 ("mm/khugepaged: deposit a newly allocated
page table on collapse"), collapse_huge_page() allocates the page table
to deposit before it takes the mmap_lock and calls
hugepage_vma_revalidate(). khugepaged only holds a reference on
mm_count, so the mm can already be exiting at that point.

powerpc splits a page into several PTE tables, and caches the unused
fragments in mm->context.pte_frag. arch_exit_mmap() drops the
references of these fragments, but leaves the pointer in place, as
nothing is supposed to allocate page tables for the mm any more. If
khugepaged does, it gets a fragment without a reference. Freeing it,
once the revalidation has failed, drops one reference too many. So the
page is freed while its other fragments are still in use, or a later
free finds a count of zero as above.

Allocate the page table under the mmap_lock after the revalidation. If
mm_users is not zero there, __khugepaged_exit() waits for the mmap_lock
before exit_mmap() is called, so the fragment cache is still valid.
MADV_COLLAPSE is not affected, as the caller holds a reference on
mm_users.

Tested with a pseries guest (hash MMU, 64 KB pages, DEBUG_VM) emulated
by QEMU under a THP stress test. Without the change, four out of four
guests hit the BUG within 90 seconds, with it, four out of four guests
ran for ten minutes without a problem.

Fixes: eb823057e092 ("mm/khugepaged: deposit a newly allocated page table on collapse")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    The analysis, the change, the test program and the commit message were
    created with an LLM (Claude Opus 5.6 in Claude Code). It was given the BUG
    line from the server, and asked to reproduce the problem and to write the
    patch.
    
    The change was only tested in emulated (TCG) guests with the hash MMU, not
    on real hardware. From reading the code, the radix MMU with 64 KB pages
    uses the same fragment cache, so should be affected too, but that was not
    tested.
    
    The reproducer can be sent to maintainers privately.

 mm/khugepaged.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f83b0065..955f10819ae2b 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1311,14 +1311,6 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
 		goto out_nolock;
 	}
 
-	if (is_pmd_order(order)) {
-		pgtable = alloc_deposit_pte_table(mm);
-		if (!pgtable) {
-			result = SCAN_ALLOC_HUGE_PAGE_FAIL;
-			goto out_nolock;
-		}
-	}
-
 	mmap_read_lock(mm);
 	result = hugepage_vma_revalidate(mm, pmd_addr, /*expect_anon=*/ true,
 					 &vma, cc, order);
@@ -1333,6 +1325,22 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
 		goto out_nolock;
 	}
 
+	/*
+	 * khugepaged only holds a reference on mm_count, so the page table must
+	 * not be allocated before hugepage_vma_revalidate() has checked that the
+	 * mm is not exiting. From then on, the mmap_lock keeps exit_mmap() away,
+	 * and with it arch_exit_mmap(), which on powerpc releases the page table
+	 * fragments cached in the mm.
+	 */
+	if (is_pmd_order(order)) {
+		pgtable = alloc_deposit_pte_table(mm);
+		if (!pgtable) {
+			mmap_read_unlock(mm);
+			result = SCAN_ALLOC_HUGE_PAGE_FAIL;
+			goto out_nolock;
+		}
+	}
+
 	if (cc->scan_unmapped) {
 		/*
 		 * __collapse_huge_page_swapin() will return with mmap_lock

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.56.1

