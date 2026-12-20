Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796976;
	b=GReXU7NlmY1n8Z+5dbIlqKL1tcdZxVfqIOU8E7rAJkqLthIn0ydEWkF6XZNpKN52L93c
	 BLiCwb5vA0NSeOdA0EvxI3fuibDciqStFp9W9axvU0wYK4Rbl5xE1FffNUxes+Q35Riw0
	 UTXm+3YiaqVGxCKbNBR5UIaTjwpLkX706dtRSxiCcl6MyB3LPr01gVrWp38wIaJ1qvUGR
	 23KmmnX2+RbBjsgIDqL/kl1W4p1r81hNl+5HjCgxClfKOpDMlNFujusuTzDgC6gONCUTo
	 +N4ruUpMfDkH+h1gSZP7D7gE01gKQQP5DKOo6q3Ah/gOm6Ns8SXsT8r368wscoQfJzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796976;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LRnpA7n/Cs+z5OBf/m7hcU+mG+OjfFkUhl3GZxRqZ/w=;
	b=sHumO0I+B+8jFmh7sccrBHCuQA8XF2MMMBwZlywdlWNF1humfIgmslYFZY2BChcjpx+Q
	 H068cME63jPyooFpBHFIOe4bz3l8Q5XQsuOQSJvDylsWQ4Bmx2X6Wi7gXtB/uQ/qRU7Wz
	 WT3StC8gnwrRHPCoe0Kj5qsOhJHd3ns6ry/i/xv2m/tniveRlIM9qSiu1hp+vHNKXWkvl
	 wXgjHKv+E2GUN85tUQRCaj3VT1A5T4LvS6/Mg1wwgTIsWqluZdUkPvRNJBt0VoyjDrQ88
	 RHF1f9kyry1TN90jtQ0T6ftt+RaouQWz+vmxqK/I91v0oad+GQ83z2UXr851NmamHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lzWoPtDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD56606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lzWoPtDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D1D1F000D9;
	Sun, 20 Dec 2026 20:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796975;
	bh=LRnpA7n/Cs+z5OBf/m7hcU+mG+OjfFkUhl3GZxRqZ/w=;
	h=Subject:To:Cc:From:Date;
	b=lzWoPtDQf0lqgXqrFmDKM/AIvOfKaFxqQMamaTep1o4q5mkifdmNT96Z8MoAaS6BX
	 bmxlDyTpMM7lDTbhTGet7lmB/crW+I4/KBM51YKazhgQPfPxUXDdF7KKWgTzSjK2aM
	 OCYLu91m+3uyz6abHMRhcdki5umVNnq9Pgj6ltx4=
Subject: FAILED: patch "[PATCH] KVM: arm64: Fix THP block mapping when the PMD level is" failed to apply to 6.18-stable tree
To: fuad.tabba@linux.dev,maz@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:55:24 +0100
Message-ID: <2026122024-relative-thorn-7ac6@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x fb92b5981ae3c0c2ecea37c234c73d821cfff005
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122024-relative-thorn-7ac6@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fb92b5981ae3c0c2ecea37c234c73d821cfff005 Mon Sep 17 00:00:00 2001
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 23 Nov 2026 10:35:04 +0000
Subject: [PATCH] KVM: arm64: Fix THP block mapping when the PMD level is
 folded

When a THP backs guest memory, transparent_hugepage_adjust() rounds the
faulting gfn and pfn down to the THP's first page, and KVM maps the
whole THP with a PMD_SIZE block. However, the rounding uses a mask of
PTRS_PER_PMD - 1, and PTRS_PER_PMD is 1 when the PMD level is folded
(64K pages with a 42-bit VA, or 16K pages with a 36-bit VA). KVM then
maps PMD_SIZE worth of pages starting at the faulting page, and the
guest gets the host memory that follows the THP. With pKVM, the
hypervisor rejects the unaligned block, so the guest doesn't get that
memory.

Before the conversion to the generic page-table API, the unrounded pfn
went into a block descriptor, where the address bits below the block
size aren't part of the output address, so only the THP was mapped.

Round to PMD_SIZE >> PAGE_SHIFT pages instead.

Fixes: 6f745f1bb5bf2 ("KVM: arm64: Convert user_mem_abort() to generic page-table API")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261123103505.1006067-2-fuad.tabba@linux.dev
Signed-off-by: Marc Zyngier <maz@kernel.org>

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..bab44021654a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1573,9 +1573,9 @@ transparent_hugepage_adjust(const struct kvm_s2_fault_desc *s2fd, kvm_pfn_t *pfn
 		if (sz < PMD_SIZE)
 			return PAGE_SIZE;
 
-		gfn &= ~(PTRS_PER_PMD - 1);
+		gfn = ALIGN_DOWN(gfn, PMD_SIZE >> PAGE_SHIFT);
 		*gfnp = gfn;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;

