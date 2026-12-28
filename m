Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482284;
	b=oo2C86Dg32WHGuzMd0HKxtRiNIHsuWmdlMBKLsuk1WS1OsY/9YHhbUK7XYmq8NG1Fu0x
	 w1sxawOXbAynA1iexzgXL95lAEjRLHFzUPH2R13/G8iR6x89WaiPmQUhm20NZZBkPWYIT
	 IQPB3a6qvtwNx4I/ifxNcLJqjmAXkZb2ttmRdqIa0w4Y6dBMTJvBlN0ht6yZFwMWai4R7
	 9LoLXmNxxRVZKQmcPzNRWdS7I3VmnTthQVi7dD5VPNnrWRdZ+xBNF49P67qam+EEZFW1X
	 3uwm84xFnhtmGFIUAfdLEiD9my/dg/PXVTmHqS+THuBvfDXkegovi+I445fEPAF70Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Feedback-ID:X-Infomaniak-Routing;
	bh=8b2t86bErxymC4iq35LXae5dGfWX/Qq0x56dcVYDfvQ=;
	b=NoicX0LwrUcfiKbkiOLLMpgE7ABIQ/VlxlE46qQ3Oe7hjhzF377PX+z6wQmYNDYX8Xqd
	 fCgTzeUUdpXxfkws8RoRDXIyWHZMTjhfmk3DVERw7umcrzFZRwDo8/zYSSXhCT1gIb5BZ
	 0m0WyDofo/hHX5yeqZOaRHfbKs4j2msYEwiv/r/sw0KdigqWmSQlGFn9ArgyTkGAEc/z3
	 4DRFqHParpbJCjYAD2aFr+b4TRtepYkLlVXYdrDlfyI/JFx5Vxn1jpsOZ9q/GWpGu5kxh
	 fpoX9vlHvvZY4ojtTexHzF9IX5SJKwDSe4J32B6dGT/G+3S4r1WqahB95E3pX7xlzUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ikmail.com;
	spf=pass smtp.mailfrom=ikmail.com;
	dkim=pass header.d=ikmail.com header.i=@ikmail.com header.a=rsa-sha256 header.s=20210927 header.b=jwuOCNTn;
	arc=none smtp.remote-ip=45.157.188.12
Received: from smtp-bc0c.mail.infomaniak.ch (smtp-bc0c.mail.infomaniak.ch [45.157.188.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C5D606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ikmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ikmail.com header.i=@ikmail.com header.a=rsa-sha256 header.s=20210927 header.b=jwuOCNTn
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jyl9b4LsFznwt
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:24:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ikmail.com;
	s=20210927; t=1798482275;
	bh=8b2t86bErxymC4iq35LXae5dGfWX/Qq0x56dcVYDfvQ=;
	h=From:To:Cc:Subject:Date:From;
	b=jwuOCNTnPyvbA09L+lBnDh0ckxZrOTEcsVq2yFZ3285izt+raWS/XmUEnExz4co4B
	 721SSDpVxFVKERCV9XICQXo7K4sGBvtfhFXu/SBQ5W+izDiTsHT5jvRl5hmIeSGjBh
	 W4tu6gGrfCdmKVhGJ+JtUymoBkv2mKzXCAdWAMIA=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jyl9Z2b9lz7bb;
	Mon, 28 Dec 2026 19:24:34 +0100 (CET)
From: Pavel Kozlov <pavel.kozlov@ikmail.com>
To: linux-snps-arc@lists.infradead.org,
	Vineet Gupta <vgupta@kernel.org>
Cc: Alexey Brodkin <alexey.brodkin@globalfoundries.com>,
	Pavel Kozlov <pavel.kozlov@globalfoundries.com>,
	stable@vger.kernel.org
Subject: [PATCH] ARC: mm: don't update the MMU cache for non-present PTEs
Date: Mon, 28 Dec 2026 18:24:23 +0000
Message-ID: <20261228182423.10163-1-pavel.kozlov@ikmail.com>
X-Mailer: git-send-email 2.98.0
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
Feedback-ID: :4b6e05cbfef72b9:ham:282f2d3165bf29b
X-Infomaniak-Routing: alpha

From: Pavel Kozlov <pavel.kozlov@globalfoundries.com>

The guard page mechanism (MADV_GUARD_INSTALL/MADV_GUARD_REMOVE, added in
Linux v6.13) is broken on ARC. It corrupts the PTEs of the guarded range
and the kernel can crash later when that memory is released.

update_mmu_cache_range() calls create_tlb(), which does

    pte_val(*ptep) |= (_PAGE_PRESENT | _PAGE_ACCESSED);

on the PTE it is given. That is only valid for present PTEs, but guard
pages break this assumption, generic code calls update_mmu_cache() on
non-present PTEs in two places:

   - walk_pte_range_inner() in mm/pagewalk.c, right after it installed a
     guard marker (MADV_GUARD_INSTALL);
   - guard_remove_pte_entry() in mm/madvise.c, right after it cleared a
     guard marker (MADV_GUARD_REMOVE).

On ARC this sets _PAGE_PRESENT in the marker, turning it into a present
PTE with a bogus pfn. A cleared PTE becomes a present PTE with pfn 0.

glibc (starting from 2.42) calls MADV_GUARD_INSTALL for every new
thread stack with a non-zero guard size, so every such thread leaves
a corrupted PTE in its address space. The kernel only notices this late,
when the range is zapped and those PTEs are treated as present, for
example by MADV_DONTNEED on thread exit, munmap or process exit. This
can end with a kernel crash in unmap_page_range(). The bogus pfn maps
to a struct page with garbage contents, which is then dereferenced. For
example, ntpd creates and cancels a helper thread and oopses the kernel:

  Oops
  Path: /usr/sbin/ntpd
  CPU: 2 UID: 0 PID: 178 Comm: ntpd Not tainted 6.18.0 #2 PREEMPT
  Invalid Read @ 0x4082ffee by insn @ unmap_page_range+0x1e6/0x94c
  ...
    unmap_page_range+0x1e6/0x94c
    madvise_vma_behavior+0x774/0xa6c
    madvise_do_behavior+0x10e/0x224
    do_madvise+0xa0/0xdc
    EV_Trap+0xcc/0xd0

On Linux v7.4 the system hangs with no console output instead. A minimal
program that creates one thread and joins may crash the kernel
(reproduced with glibc 2.44).

Return early from update_mmu_cache_range() if the PTE is not present.
There is no TLB entry or cache state to update for it. PTEs which are
present are handled exactly as before.

Tested on an HSDK 4xD board with Linux v6.13, v6.18, v7.3 and v7.4.

Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: Pavel Kozlov <pavel.kozlov@globalfoundries.com>
---
 arch/arc/mm/tlb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arc/mm/tlb.c b/arch/arc/mm/tlb.c
index ed6915ba76ec..d3cd0c0664b3 100644
--- a/arch/arc/mm/tlb.c
+++ b/arch/arc/mm/tlb.c
@@ -476,6 +476,13 @@ void update_mmu_cache_range(struct vm_fault *vmf, struct vm_area_struct *vma,
 	phys_addr_t paddr = pte_val(*ptep) & PAGE_MASK_PHYS;
 	struct page *page = pfn_to_page(pte_pfn(*ptep));
 
+	/*
+	 * Nothing to preload or flush for a non-present PTE,
+	 * create_tlb() would wrongly set _PAGE_PRESENT in it.
+	 */
+	if (!pte_present(*ptep))
+		return;
+
 	create_tlb(vma, vaddr, ptep);
 
 	if (page == ZERO_PAGE(0))
-- 
2.47.3

