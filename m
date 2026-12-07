Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649671;
	b=JkqhZ0GMiyOvxNxA4cq943NApLxX/4EQhdlG2Y9zdoeonU2m4Ag8jUqgXO7yExO4ZjVj
	 5VsuSqHYPOdD6GN9klTM+rN4ckJkxH5+5AsFXM0FfW6SlUsBdWHayq0am0/FB26503R5+
	 hQ1qZaohAQReox+55U9uJQ21I3z1ljX80ABRKxAeL71e3G7NxhagWGKKlwQJwzcGrRjgI
	 /n1NtMtG52yM20Tb2iDTId3fap7SF0XQ+UnFFa8MlGBD6QvF8/jY6BbicVU5IIKgSkLRT
	 E1orfpgUPdu+8w+HgMF9ICZFyrM+Y+SzfmqbrQniESxMtQI1qz+dOWPCpByOeDRshEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649671;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AUciuTbWqAfksVmfesQvsjQtcmlep17ucD0QsWJ+vik=;
	b=4+6hwtimKRAh26LAixlt0ZzxgTykv0tzVvHkbfv+GR3n+jlvyEiyxaJhoU9n6pNed2pw
	 aDtEGiMIXr8pEsLHYoJljC6uTvKndkWoCRYp1p73HoA53a+KRorJjIOeXoCjue3Ld/6iH
	 v4zw997iItpqQ7USpOBuwJcZFXDmjQQvbzo3plxSh6Mmvt04lPxHGh9LJ5hieAJAqC/5T
	 UtVzsojipWL7Fpd4YUIuI/CeNlvaR2e7a1EszJO04/2oJpj7ukhYOGXqJuTanoJkrjkJo
	 lWd7my0YiM5iDw3ALZR4csHINSsJoHDXj6CP7lkzRRJsi03mOMSR95DqYqDNt9amw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="aS/Kla14";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB2B606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aS/Kla14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3E61F00936;
	Mon,  7 Dec 2026 13:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649671;
	bh=AUciuTbWqAfksVmfesQvsjQtcmlep17ucD0QsWJ+vik=;
	h=Subject:To:Cc:From:Date;
	b=aS/Kla143SkHjC3WfI9eELpy3mjg9XDoX0TCVjAzFE7DzJEYjnSiWEx7Ubja1NIrS
	 SNGrAk5GsMgNckn8HPDaHW+frRJ1Eytd9sViMaLKccFZhVNN2Pc/u9NYlwTKVSMnJQ
	 JKQwHUd/8Uufk1rSTX7V087jsPIj3mkCevg3u2ZY=
Subject: FAILED: patch "[PATCH] mm: flush stale TLB entries before installing a CoW'ed folio" failed to apply to 6.6-stable tree
To: david@kernel.org,azpijr@gmail.com,cenk@deepfinresearch.com,vbabka@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:21:03 +0900
Message-ID: <2026120703-remote-eggshell-9283@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x a643a82e27eeb681cff6f8c1270eb565579d6157
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120703-remote-eggshell-9283@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

