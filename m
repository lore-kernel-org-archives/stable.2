Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796981;
	b=C/ri7abRK7Tb0E9RzJQpSfTpnAOh5gCswfJcYXtUnGqs+2wvbd89gAGJ9r07hUlbVsiG
	 NWOZfKnfUQ50WIdGPvs2B+3bycjFMX+2kl2PEZxm7Re9Hp6PJgWOtzR1GvTvkgC5PaRy9
	 fEnaoi6BZ8ZehHi58UHwtLJjOWz2pO9Wbe0c3d27YPkocObCsjHr46YUIrNi/W9i9MYT1
	 TYVTyF2eQvd24BtvLRup8Fja1ihlrgr9qfOwdp8p68LLuRaRz54HFsYLEB7Ynlz4Eu26D
	 wgSw/ONoM2V8beW4AsLFD+hhss1iC+SlCexJQfMvvjn6DcikIh6YstYlVB3mWbW97dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796981;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NOy1Wp7fBDB9ynD8DlnzeNTt3pF5xu0Gn6C2LmNehHc=;
	b=GIg32UAikEmtvtgm6qPSzaPRHlqf7dF3wkqnfvJGMiJ5nkQK7vkTI5iJa5Sg1CRBBqjZ
	 4iN/5h86/Nc9o9iVeDZYsyqV4aSwqM2qXf1IJvguEGvQdvUlhr/odneoDOjaxoJuooRjO
	 6Z1pYahg/Tr7Be0xRzw8zOstc9SlrpXDApAU+mZPTa9qW8HJBgMk5c2Otd4KvbBdowQqm
	 au2RulEKQROqXiDGPef5wkll/znbgRcOQwzZWzslL9zTXn6ZuBWbdLNoWKNMdqQoLe8I0
	 qxSIjAi7BubtOSDh0V+fHuw4v+1SlcA46NPrElrmTchWDnq3jHPdRKFCHf8wI3nWuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tPwd+L1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03680606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tPwd+L1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877721F000D9;
	Sun, 20 Dec 2026 20:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796980;
	bh=NOy1Wp7fBDB9ynD8DlnzeNTt3pF5xu0Gn6C2LmNehHc=;
	h=Subject:To:Cc:From:Date;
	b=tPwd+L1GcOHeDkA5tKKSMMpvBt+T4FzPyA/eETKymo2TJQelFsmUIlWAwwxZMKFuT
	 j39yyOgKVaVVE7udJo9H7SerRxrC5l/hpuqDoc123Sckhuf8xDGlC7RLor5IISXcBE
	 +QPyAsiUBEpmy39AysRPqmLGDWGglWQrkGjbt3f4=
Subject: FAILED: patch "[PATCH] KVM: arm64: Fix THP block mapping when the PMD level is" failed to apply to 6.1-stable tree
To: fuad.tabba@linux.dev,maz@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:55:26 +0100
Message-ID: <2026122026-safely-defensive-69d0@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x fb92b5981ae3c0c2ecea37c234c73d821cfff005
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122026-safely-defensive-69d0@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

