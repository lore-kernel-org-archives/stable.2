Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868299;
	b=E0lKlQABNzWG0VJF/eR/7hPnQgpTuaHNa/Q0V7oa4aH+aAxn851zxNPTM497HslNv8tm
	 WBtfQMvqqTIEHfu47d+bGDiTe+qHbluSM7TNIdb5FLeWwmx3HbCrgGyFoEN03JjxrydGp
	 ikInYa21FpN/JyO59WzSy4LezEIRs8lYSD4ZdhaalxjOxb+7ODPZXFZJ9GjQ8pg39O4S/
	 FK0VtLTwWx6COQ4DqOHh7Xcqr3Q+ltPfQNUFjRhzi1GLskaClJHyl8Ipc2ZcB3JsMShz8
	 6LrEf7pcnU4+GrL4Ea4kfhWVdEIwzIPx/mdwEVPuaq96OC++mpKEsaNoe5HJcZ0uoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QuNuvyJxsN4pmtOBLYqXvKd+hYRJRJ2GMDMx6vBq3P4=;
	b=KZDTvKGGCIHxys5JDP4ygqXvoQ37yCWVOYnybWebV/vuy+H1HaoAg/x+VZ1YfANpHTO3
	 KufZk/7R7YLzWRkYKZJiu+A8KS55P/Tsp2hTXYVch1KQmOIRtcM4aNqoHoT7NIc2mAoQm
	 L2lqNMlYnriJ4OCRF16I6sTAxs2IGrUIygG+MWjQJes0kHcX+QEFwXX/J5wkF0cT9A431
	 urLkNn9B0O4OVJ6yyIOexNED78U27mTZgE8albLVxtPxsqr8cDjbO8hRuqBeUBS9fhBtr
	 U+oZgJ04d6zMEyEFo3tJUYfFnFySk4wX5c6Ih4Z3+U231Ix7caT2BVl7IVoiQvpykVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dyj1FWOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91223606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dyj1FWOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61DD1F000D9;
	Mon, 21 Dec 2026 15:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868299;
	bh=QuNuvyJxsN4pmtOBLYqXvKd+hYRJRJ2GMDMx6vBq3P4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dyj1FWOf5bXbrqteWjX/HCPTMAHen5YMu7hkGhkbvpd6SgIxFZ0H9GEk0MxPtUzPf
	 s4kk18j1qsc5Mh5IbJ2zKYcRs8d4ucbbylN0YAzLawDZbvBQXcp4e7JAzHKhLNDntq
	 bjJJaBY+iYqiERtnTz1s0Ae/FdKnC0zWZfGlFK9ftbWGhnl/6V5mv/hxMBbsO30TO3
	 Kq3EWUz7oY/FGS8Xu5+F+jJU46YBd1WeSgpEP200l6BoYJ+ufCal6dOr3CVyKktLLp
	 wMVEQboDzsVccRnh5A6W15JmjqKV/rGVWv4fh58VWxetzhYHay9XCAiQGUz8DWq0zP
	 CUzURJ6hDuGxQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] KVM: arm64: Fix THP block mapping when the PMD level is folded
Date: Mon, 21 Dec 2026 10:51:37 -0500
Message-ID: <20261221155100.3817711-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122026-provolone-briskness-6150@gregkh>
References: <2026122026-provolone-briskness-6150@gregkh>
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
[ sashal: Omitted the guest frame adjustment because the guest address is already aligned using PMD_MASK. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 47f76a78ba1f4..379256ce3e54a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1318,7 +1318,7 @@ transparent_hugepage_adjust(struct kvm *kvm, struct kvm_memory_slot *memslot,
 		 */
 		*ipap &= PMD_MASK;
 		kvm_release_pfn_clean(pfn);
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		get_page(pfn_to_page(pfn));
 		*pfnp = pfn;
 
-- 
2.53.0

