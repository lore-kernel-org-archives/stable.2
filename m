Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141402;
	b=oUvNKwZ8eZ7S9CswkomyHdxreR01qmal+lXJsboSPduOFBJ3hNEwXeTPDPmK0e1I1hem
	 d/wtbzEWZgKuFlMIjZkcUuns6naahIebDFB8mheYjSH4ckIAqtuDwX7/ZGTTXcYHMg+wG
	 79Z+D52gyxY6TJ7mOEftqsuiETIlRIxQ1f1LEUb+/m55dzXvXT+xP7oO4p7OW+K7bls1U
	 IrbtqACxb9qb3fGp+shtz9DnTvfnqsnIxxcNVnlZ9svPtRyrwXIqzTOarEkDdeG6fyIF5
	 PRuOeoR0rhnE3zBiYBO2GJ4fhtXTaHE7M4Y7FUr27gJKvTXs8xbZmtIsVy6W1BHMfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141402;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:Subject;
	bh=35S1kyXw5YfNoRH2wyjdiLPT8nOVblHUDBJk7ihqB5I=;
	b=jgEdTRU1Jl/ZBDJPIUKZhb8oiHHFmlIMdsHLaMK59DnICctAhqD4jN67sKuGU5QoLfKy
	 j1BXnhhbwQfv2qpde8Gpo6Xxbg8pF1mIpsM8h06WbRQiHpuMcYFzVui0CRdj8PJjZgk1+
	 /2YkZyXRgNFmaha9SwpvTXw5SGPY+/GCeBU3OEaCxtK0qD0/IoHpUILf0fil9YEW5sLQJ
	 ZFRtPc71YMudMH20BSic7rbUD5TdiOrzTpi16kidoA9iTP6PgcG4u/AcUZ8d+fYN7/jsc
	 wusc8FXnvDcry40iuGJoNwG/GBMfAHNl/CASuO1GCsracICHYCZzc8kF2lnrv1rRnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVQHsuBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C24606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 05:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bVQHsuBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C698D1F00936;
	Sun, 13 Dec 2026 05:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797141401;
	bh=35S1kyXw5YfNoRH2wyjdiLPT8nOVblHUDBJk7ihqB5I=;
	h=Date:To:Cc:From:Subject;
	b=bVQHsuBkG8vO6YQsGbqmrrYQN2Lpcct7fVcrdgokyUnrXVwa8OEKaIdYfh4xe17IE
	 4b1xXmODZ3xgMz1eWH4K33cd+gBVnlqb1m+8vo4eMa9c/Gx79Lg4RAqefFjLCu1JTV
	 cBco1OUM95PqU4+2IPHMJI6lNr1NFjQs36yOv8GI=
Date: Sat, 12 Dec 2026 21:56:41 -0800
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org, Andrew Morton <akpm@linux-foundation.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Donet Tom <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 Muchun Song <muchun.song@linux.dev>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
Subject: [PATCH] powerpc/mm/radix: map only the requested vmemmap range with base pages
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

On powerpc64le (radix, 64K pages), a 1G-aligned device DAX namespace
failed to probe after a neighbouring fsdax namespace had its PMD_SIZE
vmemmap allocation fail, and kept failing after the fsdax namespace was
destroyed:

  WARNING: mm/sparse-vmemmap.c:268 at vmemmap_populate_basepages+0x42c/0x680, CPU#7: ndctl/470

If the PMD_SIZE allocation for a vmemmap block fails,
radix__vmemmap_populate() falls back to base pages, starting from the
PMD-aligned address rather than start.  That maps vmemmap pages outside
the requested range.  A later hotplug overlapping that PMD finds PTEs
already present and hits the WARN.  The device DAX namespace then fails to
probe.  Skip addresses below start in the base page loop.

The rounding came with f5164797284d, before "mm: Generalize HVO vmemmap
population", which makes the left-over entries fatal.

Fixes: f5164797284d ("book3s64/radix : Optimize vmemmap start alignment")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Donet Tom <donettom@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: <stable@vger.kernel.org>

 arch/powerpc/mm/book3s64/radix_pgtable.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1069,6 +1069,7 @@ int __meminit radix__vmemmap_populate(un
 	pmd_t *pmd;
 	pte_t *pte;
 	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long base_start = ALIGN_DOWN(start, PAGE_SIZE);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 		return vmemmap_populate_hugepages(start, end, node, NULL);
@@ -1149,6 +1150,14 @@ int __meminit radix__vmemmap_populate(un
 		}
 base_mapping:
 		/*
+		 * Base pages below the requested range would map the
+		 * vmemmap of other sections and would never be freed.
+		 */
+		if (addr < base_start) {
+			next = base_start;
+			continue;
+		}
+		/*
 		 * Not able allocate higher order memory to back memmap
 		 * or we found a pointer to pte page. Allocate base page
 		 * size vmemmap
_
