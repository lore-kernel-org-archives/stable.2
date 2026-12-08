Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749953;
	b=tkDvGdUb7kAZr/VnuUN2l+W1WCoo/Ny1SUoVg2I6HcdRqzFNOSJphKuclf8HCOXGjeSO
	 QYrDHA8A1hD0F1zGXfE4UWfDGGqUfxyf+S1YT8tN6RAjZhArqE3hfL5UyIduKKV8r6+Ci
	 4UJY7AKIkKWvaKEomIWFBK0M0cwt3AO35McT3piSG6SUwcqiRqcMUVVZ7hWmCli8Jf7aN
	 FL1O2MYALS7GR44s5oqTejzzCtb6CVmSod9Fzw92fzzrN3gRZoMDth/N5J7jIw3m4n7bx
	 ibADUenLqeNNJ3OguQxsRb63+iPN64IvAtOVobziAV1hY52cB8uCIGH/EQC2sAOtzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NR8He2lo8z9to2aPciao1/vetzmUYEjablGxAOfSfv8=;
	b=vKQCBcF1UMSul+BofrSSnDTkoIXluCRGhwEOtmq83+zxU5RGuZvhp0F2OhYWOt5CirUR
	 4ViHblR0qxFPmo5GTgcDoXcNlzgCHw21Z3mRW38avSmjdlfFcq8YFkPSMyYR8LZYTNMtM
	 Yrz0cC8MVjM9Nc3cCNb9GNecpNobpLQSXVJuVwZeD0taBEkysZnAvrgt/cCEKvrGutA//
	 KbUw6GzIKBW/3aQ/9XojJJYJXDW75ub58xDHeGtXSRWX2KqIAcBs5562PsXempYKFqHyK
	 MpvajuXYsqHGy+JSqO3ITf19CrmkswBTAtQgznVTUnVsyNw4OTc9dt3zn/aeZlGfz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZEMlo/ks";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38E9606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEMlo/ks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D8C1F0092B;
	Tue,  8 Dec 2026 17:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749952;
	bh=NR8He2lo8z9to2aPciao1/vetzmUYEjablGxAOfSfv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZEMlo/ksdTjmBfi+tRqn3e27zFW0mhIwbZFRTPYqoyYGHXsPy5yjBoe3znidNJjvp
	 tk28yXheZcF4axjV3tpuY4xlYbiZ1Xuig3CVefuDGbYNuYzBWix7Z7muZ1ecAV6457
	 /Pi9tD9jR2/KP4+SWqGLunddHvz4c768UrlYePT0GKrCKzbP9YBnvpQkmY1kJcAdPU
	 nnbUYe3RJUnrJWLF52AyJQsItYIWvB75gpBgd7ejZ2rsK7qyA/MwrxKkOXFkiyoc5j
	 6m108POpMCaJi3OCJXmhTqawvSVl9t3Jfylmi9i2XpbQRHS8WpG7rn5bRdyPfuUAyY
	 HC7aODRszty7g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm: flush stale TLB entries before installing a CoW'ed folio
Date: Tue,  8 Dec 2026 12:12:30 -0500
Message-ID: <20261208171208.3046744-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120704-worry-crispy-22a6@gregkh>
References: <2026120704-worry-crispy-22a6@gregkh>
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
[ sashal: Moved the private-write flush check from set_pte_range() to the single-PTE helper do_set_pte(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index e1d63349fae30..9655ab40058f7 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4423,6 +4423,12 @@ void do_set_pte(struct vm_fault *vmf, struct page *page, unsigned long addr)
 		entry = pte_mkuffd_wp(pte_wrprotect(entry));
 	/* copy-on-write page */
 	if (write && !(vma->vm_flags & VM_SHARED)) {
+		/*
+		 * Concurrent zapping might have dropped the PTL but not flushed
+		 * the TLB yet. Flush before installing a new folio.
+		 */
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_page(vma, addr);
 		inc_mm_counter_fast(vma->vm_mm, MM_ANONPAGES);
 		page_add_new_anon_rmap(page, vma, addr);
 		lru_cache_add_inactive_or_unevictable(page, vma);
-- 
2.53.0

