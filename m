Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649585;
	b=KGvjavzupm9konxBq79nX1D+/V7m2uTKB3RThZ17CqUr62qwCunUbwwhNoO7GQpXtjjK
	 4DOm1D4urjZC4Bk7nhvUbjxOCsacMnZRRxrOy9Ns3b+/nQlEpGqRQI5pzaJE9ybMPKmAv
	 Y+e2jNau3pjUn5kozbvVGzDjeO0hCdjZxeV52c1cS0xInV0SDIQUa3Sj15+bM/XqjJ2Zr
	 R0q0ixk6UJUwVMyPxpFH11yXekPDPEDDGu71BgaRnic+GEP0i68T3nVVSG9rClHegNynf
	 iKTlT6Ecn5gIjATIE4KbmLMUn9x5WtZI4AFFRZsxCYjL+TcoLeITOX+nnqdviicfDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649585;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4pTgN/21A8p9uo38V0o6L7itXTz5rjvSRg+B2IdZOtQ=;
	b=3jO9iCJeZhlXXE2Knsevzi/bcZqoJcRGHwX4ELsZrmqCsBs8k1YBdQS+EV/5T+mMUbok
	 gXh6MNXzm5LBO+cssN1Kdw/RQlhtr/V+dvlbTFshav5jFo6E7/w7pgtBXIEjULHA40mWg
	 s2IJvgtJSz/6A8gn3eWiqoncF+NC3ExIRjw8rOOY19j+4PE5mfHZFbKmEcFI45P/hX1GQ
	 XtIyeA42wnZ/gutAdE2rAOmgrWmF/3E7dL8Flq/lYK4wzfe1rnbp/JRG82SeDNedZA8dd
	 vXSDOhpUQt/1rnGtumjDyRYP+R4rp1w5zszN9dmejtHnt8Xh/c25xd29RpVdYdF6dyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JgLPEpX0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B264606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JgLPEpX0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45E521F00936;
	Mon,  7 Dec 2026 13:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649584;
	bh=4pTgN/21A8p9uo38V0o6L7itXTz5rjvSRg+B2IdZOtQ=;
	h=Subject:To:Cc:From:Date;
	b=JgLPEpX0NDOubjEhd0e0pdSHF09RZ/ixHnVVONWYZvPX+xxhaAFplwU20h6E28qmm
	 HMump1qJ244cBZXPGZOZHowE0R0fiqE4t+L9FaQQ+hf2aMl1E7jLpWxe5j1Y52R7lM
	 4n6mHLiLx2N9E7mo9+wxxZ4Rm/OuuhwyMAF7ebZs=
Subject: FAILED: patch "[PATCH] mm/memory: mark unshare copies dirty to fix MADV_FREE data" failed to apply to 6.12-stable tree
To: danjwade95@gmail.com,david@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:19:36 +0900
Message-ID: <2026120736-untagged-applause-3129@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e81dfb6df941a84ec004b1eff0a5492ca919d537
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120736-untagged-applause-3129@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e81dfb6df941a84ec004b1eff0a5492ca919d537 Mon Sep 17 00:00:00 2001
From: Daniel Wade <danjwade95@gmail.com>
Date: Tue, 17 Nov 2026 20:36:22 +1030
Subject: [PATCH] mm/memory: mark unshare copies dirty to fix MADV_FREE data
 loss

wp_page_copy() only calls pte_mkdirty() for write faults, so the copy it
makes for FAULT_FLAG_UNSHARE comes out clean. Nothing marks the folio
dirty either and there is no swap entry.

Unshare faults come from R/O GUP pins, like process_vm_readv() on a page
shared with a child. If the process forks after the pin is gone,
MADV_FREE in one of them marks the folio lazyfree and reclaim frees it.
The other process then reads zeroes.

Mark the copy's PTE dirty. pte_mkdirty() also sets soft-dirty on x86, so
take soft-dirty from the old PTE in both directions.

Side effect: smaps and numa_maps count an unshare copy as Private_Dirty
or Shared_Dirty rather than _Clean.

Fixes: c89357e27f20 ("mm: support GUP-triggered unsharing of anonymous pages")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261117100622.807-1-danjwade95@gmail.com
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

diff --git a/mm/memory.c b/mm/memory.c
index cd954afb146f..aa6e59323197 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4149,8 +4149,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = folio_mk_pte(new_folio, vma->vm_page_prot);
 		entry = pte_sw_mkyoung(entry);
 		if (unlikely(unshare)) {
+			entry = pte_mkdirty(entry);
 			if (pte_soft_dirty(vmf->orig_pte))
 				entry = pte_mksoft_dirty(entry);
+			else
+				entry = pte_clear_soft_dirty(entry);
 			if (pte_uffd(vmf->orig_pte)) {
 				entry = pte_mkuffd(entry);
 				if (userfaultfd_rwp(vma))

