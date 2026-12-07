Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649674;
	b=BvW9B5qfj0lEIANv0U4vxEM2g2ZNw0UkCFqvST+CNu1RnDQBzUP4xgTG2HGMwnefMCwn
	 huTwTZQjYae/0XTI0IP1bnQmptrBZxtyj9J/bLMcZJV4GG7wZz5yZ/YxGrbsoDXofE+PG
	 QrwY5jrZI2u0gxiEVuHMl8e9xKsqMmDQuoP2Ji/ktcLpUbl37Z1G/AvF8DAGFDmjPsk/l
	 AzEsffsusTKPgiLa9DDUlOL7e80ouMWya3p/O2cYzCMnnt0Z7RPM7xI0USzvtf8WxbfrV
	 UROg4Kk56CbR1cp5bahK5tpdAAuMI/GT7WdE3HrEQg94rVFUfTVWcIXBMpbqgDqVP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649674;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DPsxXApe8llErVPzGnnUn5R+ioNJGRvwH0GtG9pV6rE=;
	b=JpmLnLRjeNbA07qVN05fyk9ddUYDTkfodQOakq6ThEMmjG7fYAXJiH0uThjcyq27O6S1
	 6aI5dLjrLK8Unk8Qxilpm0kIReUsa0bYD7jG9y2e40MnBvq+tbR5VAKpUNUqwQlm829GX
	 t3IjsG6PJ82HqM3nN4PA8t6M6Tp16WV9AmnkQSuKdzn3Y4PcQbrGJxNewdXqoPzGHYt9D
	 z3PEtxJoDh3WHIQjIagJzwZPEVQMvHnqpd+pQ8FWbYuRbcOf28cDxOuTnx9s2j6yqnia9
	 aX/khFkwaYHa4y1bzSpRVcZxFpGJckFZMMAenxjSc2VOsZil75x/YtbRcbczSjKN96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hCmqmOkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87185606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hCmqmOkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1FD41F00936;
	Mon,  7 Dec 2026 13:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649674;
	bh=DPsxXApe8llErVPzGnnUn5R+ioNJGRvwH0GtG9pV6rE=;
	h=Subject:To:Cc:From:Date;
	b=hCmqmOkFnHU7RnnhWhwBsHnCkH/PlgeptnxhjdBre/5/wtTKOctqi1WAtRkNREPbw
	 uKKACJjZme2M1J3RppKPLkZmIQlp7iJi7ON9xJaroIROLhg8qnfho581Ays7i4hag/
	 Oopap4K338kltmKyRHdFmUGZnWEgnA68vHkbGk44=
Subject: FAILED: patch "[PATCH] mm: flush stale TLB entries before installing a CoW'ed folio" failed to apply to 6.1-stable tree
To: david@kernel.org,azpijr@gmail.com,cenk@deepfinresearch.com,vbabka@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:21:04 +0900
Message-ID: <2026120704-worry-crispy-22a6@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x a643a82e27eeb681cff6f8c1270eb565579d6157
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120704-worry-crispy-22a6@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a643a82e27eeb681cff6f8c1270eb565579d6157 Mon Sep 17 00:00:00 2001
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 18 Nov 2026 10:20:36 +0100
Subject: [PATCH] mm: flush stale TLB entries before installing a CoW'ed folio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/mm/memory.c b/mm/memory.c
index c966b3fe48b1..05d350efc84b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5854,6 +5854,12 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	/* copy-on-write page */
 	if (write && !(vma->vm_flags & VM_SHARED)) {
 		VM_BUG_ON_FOLIO(nr != 1, folio);
+		/*
+		 * Concurrent zapping might have dropped the PTL but not flushed
+		 * the TLB yet. Flush before installing a new folio.
+		 */
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_page(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {

