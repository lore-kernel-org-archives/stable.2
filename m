Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866289;
	b=xTRuCPXRpgfyTkCRKcu4PpAXHeP2LT8O37JWY7VKrDk1WnE2v6yicNuSNQjKUjZeF50z
	 DjMKmYnF+K0M4SscwMwJtYtcVU3xwTqGaqecp9juyCTXCJiY//LeH7+/BRSP6tQBmfr3S
	 X4bO4u7nMEirLSzegtStT0NnKeFIs3cepahL7gbkiburWmxchpzp7R2S6LVwwgWns1e2y
	 cmO26TaDI3NxTs7gImoMpaMMzwq3zV0k/i33h59jRVhqjyUkBolaC98Fju7yjyVvzXSdo
	 x3NndueGh5JXzLmalxo/q2XEe4ZFbmukqqDviiXvnaucQqXG5GutFmAvV71/oIhCJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=a+mJ3Ok8XRkqGoeuJfjVvrS/VQXzbvdoO3+TpULy+a4=;
	b=ZJ2irhThGdjPqwe2vx57an0FsCjF2RcUriRiS44BOw7Jv+jqwSjqrZ/y+3cjO3FI/W9p
	 2S9/SRgtTXqCQMVJLixG8OCR5rp+cX3bMxwtoBpDF0CNO9vZAWVe41x9pfG78+BshDGhL
	 w4YMC1ZTQr+Q7HHtUyxt/l1NVwzVyjpu6gyL0lST1tK30M9Ivr/Ra7penPi8+YVyEy7Mu
	 inE6XkHXXeJ/4PhZ7TYYepy0rMIOWOt/+7KDN53v1FDDhcIuUYAoGhFS9Vhh1Mr767IUX
	 Jukl8+Iqd3RU3VmjR5+ovdpqguf3AytZkuiEywJazg8fxIdQgdmFkJ5OLU3e0PM2adw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBK7jH6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A64606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBK7jH6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBED61F000D9;
	Mon, 21 Dec 2026 15:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866289;
	bh=a+mJ3Ok8XRkqGoeuJfjVvrS/VQXzbvdoO3+TpULy+a4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBK7jH6vagLR6vUoS6KjsBDdoDrvZI7kL1poaZLpAAVM2R0HXCTfuFJ4lYnZDbMme
	 rA4z3c2soSejPvmJdPC4V/n2zmIQEOfyeX6q4wP/GyHiKAfiyiwTt3s90/0zTRI30w
	 ZzBsAgrLYHdb368ZYjeXeLSXDaHZDz/23jsVYrg1hdMAIyYWIy/yEUNCegOqrohiFN
	 oRqqVArIP4gYRaRXMuF/cOdZZAmfLDclNUBnawQ5bGuNLXQuueSf02+eektmaIwDiB
	 vPGkjFVAffV2jwop6XUnq+5gNKeH/CykyEDX74bRb5KyKE/UfMLDRlEnUxPDRqEnDK
	 Gxi/0RMOqwjow==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] KVM: arm64: Fix THP block mapping when the PMD level is folded
Date: Mon, 21 Dec 2026 10:18:07 -0500
Message-ID: <20261221151724.3319927-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122024-relative-thorn-7ac6@gregkh>
References: <2026122024-relative-thorn-7ac6@gregkh>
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
[ sashal: Omitted the GFN alignment change because the guest address is already aligned with PMD_MASK. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e8029ac82da74..498c476bd155a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1396,7 +1396,7 @@ transparent_hugepage_adjust(struct kvm *kvm, struct kvm_memory_slot *memslot,
 			return PAGE_SIZE;
 
 		*ipap &= PMD_MASK;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;
-- 
2.53.0

