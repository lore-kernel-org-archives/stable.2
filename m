Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867234;
	b=Wp4hAUMRFAHAnWuyP5d9uLhw9ebtX3lzpQsbFBy8QxNiN2ujTVKB82U2b0Pz9/PgMVnQ
	 ESwN7hQWoMhWxp54CoVHh41ooPa5m/GOMONIqX48cKSsvXlN5WKi/L96RlOnUGln32RL5
	 wjOoUSDe6RGdoDtPAuHdZzrFFB+ow4UKmmoYulUkAOThFrijqzZ7K16lXeOzJp8nR+Npu
	 y9AXIW6RFENxmH32aZFxZLadUc5ZICLjr5P1cZRKAdMTVbF27O5JRapNM8ISdl6SI5nQH
	 2uBh+cXNL0/8T3adUlQOKnNYvV6Ok4owHyFq7QHIVpCcOZMStuIlz0ISCjTP1b/Swaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hy2zHe30pEjbtKQb9SzyxilOvhpgUprs9oQRpxVjSyk=;
	b=jeG2+LMPKwLo3+l2bK5G7eelksGN/8c8mREmfZNRA7pfQHfvM/5TSO//YyCfWM81Lc/v
	 poik4fR16tXbxkm95fSLv1XEmkx6hlRPmDE2lT7uir9RZzWTSPHg6KTliOvG6ZbZ7xXIA
	 Z2OvT0yvFdJOPiVd1Qg52/hM0grCIfVJffiAisun5yeY37RbvFD4/sKjkhjQAU4jBfxXA
	 5u9yvTD/NUlRP/nwWp/tGoOmoNCamAxmaPQVyj89z//HGKRVCerZ9NK8axFIsOQbqQDUP
	 X7N3NaTsrtI1fZle6UFoA4bqusKVx9J7fkm2LLZaKNQFTnG8Olp0xuYP0ZxErdeyLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaVhE2PW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5115606A68F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kaVhE2PW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014891F000D9;
	Mon, 21 Dec 2026 15:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867234;
	bh=hy2zHe30pEjbtKQb9SzyxilOvhpgUprs9oQRpxVjSyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kaVhE2PW2z9LqmTAmoAqKTmU423Zkl2BFzUtpJB6c8OK7yzSre7FgFpdPXFETAXd+
	 vJQ8k2bT8ytGCQz4p0xsSos/erWrXkRVpwdvHgIACC2zwlbyKP13jYd6zffkV2mU8m
	 r+z5p+l51WJDDXfeU89OOErfHoIjx32WuPBoFICGMuuxkd7WsumHLiH4/0rdHKjLa/
	 FfWOyXAOQjPt8IOfRtnQbYscTAnD225N3ij/MylKHqObbgXJcZIlgy/jdPv61rRakv
	 qkOfj+EqOjJoPmJfbZrxC+B3DCyvmevobH0cm8Ru7Nh1alylca6TY9kFuyHJlWQrm/
	 j/ZcPdtwok6jA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] KVM: arm64: Fix THP block mapping when the PMD level is folded
Date: Mon, 21 Dec 2026 10:33:52 -0500
Message-ID: <20261221153310.3547449-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122025-carving-epidural-2c27@gregkh>
References: <2026122025-carving-epidural-2c27@gregkh>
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
[ sashal: Applied ALIGN_DOWN() only to pfn because *ipap is already aligned with PMD_MASK. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 6655ffbf20656..d91dbc434f60f 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1356,7 +1356,7 @@ transparent_hugepage_adjust(struct kvm *kvm, struct kvm_memory_slot *memslot,
 			return PAGE_SIZE;
 
 		*ipap &= PMD_MASK;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;
-- 
2.53.0

