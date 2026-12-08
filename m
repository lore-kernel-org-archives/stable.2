Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749624;
	b=zC+Of3AGrgSiEO+zlac85LJ40t0J3u0dv9DysX7CV6m1+7YziGhuIJsgXwTro1q6/Aqg
	 o9EdfeObfZYxSCQ6mP3GqEUgsNwE/yosSGiwokQkpJbWrK8VtdO5fIGP5uKX/bTd9PhBb
	 tCSeOgEHuhL6dNxm6n0fEJ+PyG7j4JhAHf3HuWsXOxvJGPLtqSovQYbLd3nC5nqi6ZtpJ
	 Qer+37V69sFcZptylktgSHKGViGT+uZRRRNrJJeL6bPALcfP/7gUsLUqQznNGP1yTsWnH
	 VG4VlGx2SSDUl0FCmeuTdblwNUSzkn7kL9VrT52x95A6VA3FK9FrCWZLFGY14aqMj+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3OZpgFhlp3UXcLiQMql+jeSHUUizuAMBsnzPyAgDP2w=;
	b=NiJoYi/R72lrnyau0cwpdvI89SNZviHJeLXKl/DAxMx3bVlY7dKiAJbJq3u6zXkyaBk/
	 zIWpzf6zkvVHhowPt+QTVEMlcRPvpg2F2xvQTUfzxd3z4SFhzVH8DfhYIbTYhPckIYemg
	 zj3mwrV1yRwKMtEO1MSAFxWfuDhxnjdNkUnx3JcqZtgU/CxnctMcMN3XJXDAcSSXI/e3P
	 lHlS2YZM+PrMWLlJb4bcyIrRkMYPtHWoNMDfN5QWLbVumXvEXhJA4vOjQfikUBEFC8fQL
	 YmtiX6I8elscn5vREGS593ipVMBeCaEeb18Z3tItbR1MUXVcxXr+LzSkwhKI1J4h3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9fv30ps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F87606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9fv30ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21BA1F0092B;
	Tue,  8 Dec 2026 17:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749623;
	bh=3OZpgFhlp3UXcLiQMql+jeSHUUizuAMBsnzPyAgDP2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y9fv30ps42ma0vSZGH05cOjibAflhWuSKbDC2AaVSj6y6ZogmTr4SZ7qsrH4uAt2T
	 KaGYZp/2HCHYB3PrKpV9AZ6lI7tisUN18h6gKOw7Lq01lSbLdv66ajJKOEW0TljXHp
	 MYxfjJm68iat+41h5cSBBqBtQHsPnWarfBmm8LeSUB+tKCSKTUvrWI3c9C1Ybt7N0J
	 jVsuOhLWoeTirE1cp5qZJ68dbgqmou0q3Wp8B0W/whFJJTSfjxrNz+Pk+gdKob3FN9
	 RbOjkNcoAZJ0z6li8hcXu+fn7LuGmyf0EEtssF7Oy/DopcCC4Z+0w/UW0oUm7Bz52E
	 wCPcK/d1cYpNA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm: flush stale TLB entries before installing a CoW'ed folio
Date: Tue,  8 Dec 2026 12:07:01 -0500
Message-ID: <20261208170620.3011743-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120703-remote-eggshell-9283@gregkh>
References: <2026120703-remote-eggshell-9283@gregkh>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit a643a82e27eeb681cff6f8c1270eb565579d6157 ]

Zapping PTEs in zap_pte_range() defers the TLB flush until after dropping
the PTL for clean page-cache folios.

A concurrent write fault in a MAP_PRIVATE mapping can then CoW the
page-cache folio and install a new anon folio without a prior TLB
flush:

	CPU0				CPU1
	LOAD(ADDR)
	 -> #PF
	    installs R/O PTE -> A
					fuse_open()
					 -> invalidate_inode_pages2()
					    -> zap_pte_range()
					       clears R/O PTE
					       // delayed flush
	// Other CPUs (incl CPU0) still cache ADDR -> A
	STORE(ADDR)
	 -> #PF
	    do_cow_fault()
	    copies A to B, installs R/W PTE -> B
	    // no TLB flush: PTE was none

CPUs with stale TLB entries will still read from the old folio while writes
go to the new folio, until the TLB is flushed.

We really must process pending TLB flushes if we are not faulting the
same folio back in.

Fix it by flushing the TLB before installing an anon (CoW'ed) folio in
set_pte_range() if a TLB flush is pending. Zapping itself stays as fast
as before.

Other faults are not affected: unmap_mapping_*() users only remove
folios from the page-cache after their own TLB flush, so until then, a
refault maps the same folio again. The exception is a concurrent
invalidation that removes the already-unmapped folio from the
page-cache before the zapper flushed the TLB; that is an unlikely corner
case that we'll not handle for now.

Note that we don't care about MADV_DONTNEED followed by a new read
fault, as MADV_DONTNEED only guarantees its semantics once the operation
completed. CoW faults will flush the TLB either way.

For example, imagine that MADV_DONTNEED zaps a page-cache folio and
doesn't flush the TLB (but still holds a reference). If the page-cache
replaces the folio, a new read fault might map the new folio without
flushing the TLB. That's okay, as MADV_DONTNEED did not complete yet.
Same applies to MADV_DONTNEED of CoW'ed folios when re-faulting the
page-cache folio.

Memory reclaim, which removes folios from the page-cache before performing
its own batched TLB flush, will be handled separately.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Cenk Yılmaz <cenk@deepfinresearch.com>
Debugged-by: Cenk Yılmaz <cenk@deepfinresearch.com>
Cc: stable@vger.kernel.org
Tested-by: Cenk Yılmaz <cenk@deepfinresearch.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261118-file_folio_flush-v1-1-e9e739ed14e0@kernel.org
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Adjusted the context in set_pte_range() to place the upstream lines between the single-page assertion and the three-argument folio_add_new_anon_rmap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 35a9457042bad..376f163f9d09a 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4420,6 +4420,12 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	if (write && !(vma->vm_flags & VM_SHARED)) {
 		add_mm_counter(vma->vm_mm, MM_ANONPAGES, nr);
 		VM_BUG_ON_FOLIO(nr != 1, folio);
+		/*
+		 * Concurrent zapping might have dropped the PTL but not flushed
+		 * the TLB yet. Flush before installing a new folio.
+		 */
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_page(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr);
 		folio_add_lru_vma(folio, vma);
 	} else {
-- 
2.53.0

