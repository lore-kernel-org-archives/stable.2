Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796978;
	b=cfyamvrD6M/dNj6nyGMn0uvGgeUw3p4RDfIq5gLyNvdJsdMY7WssKZaif+/wlJqRD1bw
	 FaUV9N185xOBmyEFPGPwXZuP23jT7+SDbKUCgD5EldOP8XXKsE7YB7Je9YrDyWjsO2Xpz
	 8UY4tjTSN3dazCFQXwnFe7CwWGnq3YjDoPvUYbZwIhPOBh32S7V+QZoRCcchUVSf4ZM9y
	 XusZYIXMfrtukVndADS8RUQSp3+IWg4IK9hu7Q/Cy0yrOuoAIwxHJWjhaxzn5RQrVUBSI
	 yeOaf2uYaD0j2pL5emvRnR8xbHQK9qy9TlUxBj/n1wxtsh2fQYgOZ99i6khScGmWupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796978;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BMiEpba/E+C8Xpq72TOwJfiY+oXdmcbNOtZytWwHlEM=;
	b=5LNsTbPT/m35ONg07LZhfclA7Mh5VGoZkYYpJsoXIwRZANClLiLnfqYKE3G9ZzIpf206
	 d3//wQQAK3gOiFx380F7X6neQtnM22MxBKoCCPr1DP2srzv5ge8pA6MCarxRL9GWbbdky
	 NU9zMpuoPOx8I0hKHwZOaokdg12OsCLV6T/3Lz4fn0t/OSXO2lWJ91WQ9NAWI+7Cz9wD6
	 Nlxfi37W+/5rTm44RatgF/WU7LnWISxgBza20wpcIgHZ1K1lLwnZuUcaso4PbjWol5weA
	 5aNsJVwAiCFBWM7RUTFQp0nr1LgDLGWCiRBpyFhbL0Ld+sUurnYDnF9cRuzTzjhp7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uHe+IGuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB18606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uHe+IGuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3961F000D9;
	Sun, 20 Dec 2026 20:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796978;
	bh=BMiEpba/E+C8Xpq72TOwJfiY+oXdmcbNOtZytWwHlEM=;
	h=Subject:To:Cc:From:Date;
	b=uHe+IGufIRAjUCe8ETFefE20E8SPwqhRwcnnlDaa6aJr20tXrdJzLMICVznmtPaLy
	 Zt8BxyuvPY7IA3PfNjI+QSETP1wnbR91yMqm4O8EyFRyHuWqO1nbD37Gzwcau9UOak
	 JwHRvXfMpNBDUBJHOZWlCjKOh2l8VL8If6E5SZEM=
Subject: FAILED: patch "[PATCH] KVM: arm64: Fix THP block mapping when the PMD level is" failed to apply to 6.12-stable tree
To: fuad.tabba@linux.dev,maz@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:55:25 +0100
Message-ID: <2026122025-carving-epidural-2c27@gregkh>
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
git cherry-pick -x fb92b5981ae3c0c2ecea37c234c73d821cfff005
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122025-carving-epidural-2c27@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

