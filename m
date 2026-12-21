Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869374;
	b=Y3rGCcmdjCS6CI0pbrzajrkXuVbXLZ9mstN/6gpIjvnjG8ujX+h1L5QNEx4sI9JBy8xH
	 OUmNdksA4F6ztDAaJ8HgrwGiId7xFtmDGAvfTb7pTxE6tErNb+ouHPeJep2szOhIR9kTQ
	 GxIqc/sWWiime8qP1rNA0MTASjNt9uO9jHj+81lmjmdl7+68ikkMJNxjttD08uUGychd4
	 xCJw3SrnUmpbOr++GH/G/mKCVkPYOPfx11dLqKuMkMFzrYg2BuSOzzLYXSF94Jh6M7t4G
	 5XjSWijYmcuhzY2YTKxnItBWy3t0GozKD1/ztG731Uw7Pc61aCIhBDl6mjJgwX2+wuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lse1LhzQS4apEzvpogcyQHrD6xj4dpGilOMQCGD3tUs=;
	b=ipbRpHvJr2xzuzxytAT1J1vsEgzuEUDRkB9a4Qpa0tGxx6Vjh+a5Gkg5D8uki38tIEC7
	 /dUsMfH/bAYZmqBTeNbLs8dDrkxc25K0t7f9uDojNB04Qmkz59TzzyN98azSHi3gFnJts
	 tv4L2OJxHFlfenuHmq8tPo0SKwi0lTpgslOIq6eEPRJ6Qt/pSVDTO83vuOy55wX8xIh5n
	 UbAsMddscyE2cn+vAGP7xJCP3bJ9SjHFdkMH31Vmg0qAHyfFv95fEbaAqxnV5Mr/UuYHB
	 mX4dKtSE++tRxPKjnei9TpgNmWGy6c6JlHh/bkVvtd+NqBHB7l54QbBbccJlDJW7kWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnPDUiCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68860606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnPDUiCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19AB1F000D9;
	Mon, 21 Dec 2026 16:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869374;
	bh=lse1LhzQS4apEzvpogcyQHrD6xj4dpGilOMQCGD3tUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QnPDUiCyn9b2YMNUzMKEKgGlzVYvunNJgQ5T00ie9XGGqL0klZrA+aRPTk99yVqar
	 2a58BjipD1hhX3YGcQheoiupFa3p2KmMGWILfvlW2eja/SEnip3jybtuLGUoPO0Esw
	 PMQPp+OFsZanGoH/UPusRTAMXmQFdGAWjf1xaw/zod+PqM+zNo3KfnNA+87PmpICyX
	 AtSvCtyRg4qx7T1Mlb4ct2mgL3ZcLTcBRiyd1PeEoa+Gix+kR+M/5yedb6Sv/VNwQ/
	 RhNtGiTECPe4BXk4JE4xG1Oc0ZCi6h5gavNX1cF/HkLvYX7/A8rNaG3TUkM8FpR0SF
	 N5XK5XszbzK9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] KVM: arm64: Fix THP block mapping when the PMD level is folded
Date: Mon, 21 Dec 2026 11:09:32 -0500
Message-ID: <20261221160845.4156525-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122026-safely-defensive-69d0@gregkh>
References: <2026122026-safely-defensive-69d0@gregkh>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

[ Upstream commit fb92b5981ae3c0c2ecea37c234c73d821cfff005 ]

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
[ sashal: Omitted the gfn change because the existing code already aligns *ipap with PMD_MASK. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 2ccc623796429..12a498d6307bc 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1066,7 +1066,7 @@ transparent_hugepage_adjust(struct kvm *kvm, struct kvm_memory_slot *memslot,
 		 */
 		*ipap &= PMD_MASK;
 		kvm_release_pfn_clean(pfn);
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		get_page(pfn_to_page(pfn));
 		*pfnp = pfn;
 
-- 
2.53.0

