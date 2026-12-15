Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369881;
	b=04u0GsP7jp9ELe3dUxDbuWjqVFdoUKVfVHSaS26n5mvXMjeJ4sMyvS6YxkinDfMPDzUA
	 cPe+vC0s4mrtcyLHft6EkDqVcA7gdCHFyrKlwrAHt/+bJkR1xaitdWKM4Rq/UdJ3oSJgk
	 RWNafmzh7CKLF2h29xyYPAjVps0qOqGnwNgD9QZDg6VgQrKCheRZbx93pcb8d4Pta1u4F
	 xKHup5V3ke2qSLs5an3wBk2fXZ8nfHboVzRDAja4QKOWkmkS1Ew+e3miUWWKBw50xqh2P
	 /wZVUd3K0TrxQC3YMMoiqv+kpciv7E9tnhBZBj08G+k75tjQWtVRXj3Jd1SnQYAIRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W3D9bfNBKyd6LbTiyNn4RZb9c5yGgOP6JT2PF+omwts=;
	b=racOPovNBV+wx+k8xmTi4ThYK/1HLYHN6KuQA30R3BKpalnuGntEOSe2+lddpTVtcND+
	 /6q8z+FjkO0sKx+7iFFPfpb+oAnJoX6aFl4hA6Pbd7kFr68hpiXv+7XyQhfIMORmVOZPm
	 Ix30apDyOoPe3NinDKOuG0YPexH1p1WYT9LPjXX+rMG+SVAj7RQVNWzN7k7RAfFNZKRDy
	 bfulqLZrWvCRdziKVYrlwMpBfp61f/v0m/pB8KuaNKGY0/GQ9jvpH+NzM+9ulkEr5l4q9
	 GRnbVPSpt3U2eGEA8TiTlL8fIRiIgULTR7WC9L14PcxxcSB0w5mNxDtnHTBGUkuc1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHjWRUzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D39606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHjWRUzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A26A1F00936;
	Tue, 15 Dec 2026 21:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369880;
	bh=W3D9bfNBKyd6LbTiyNn4RZb9c5yGgOP6JT2PF+omwts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KHjWRUzm9KzXo79NZpN/4eD7hFVFWyZkiGmj7Px5oRtSwq+7qL5zK7yiaBiWJ0q9S
	 lTYug8PUljkVREjKzKKixkfa73zSKYAPbpQh8Om/mBWv/7l5/EQme4svwmUJMLdqh6
	 Ce17rlTMk4/h9LsMl+UZ560AyrXuExbyPypbaW3LuW0HPftmQ25MypOiOHph3k/nER
	 nQPRh9p+gc46bH3NWz342S9H6NFj2YLEoAvvjbpCdNk47154YXISkuH2kBEtyUd+w9
	 uYlGlibdNJQlmBgHgnpy+cCIh9inkEUEZxGruw+XMau6/MXib1FDwTyA2auisl78J6
	 nfWyyrS4iKeAg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yadong Qi <yadong.qi@linux.alibaba.com>,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] arm64: fixmap: fix missing break-before-make in __set_fixmap()
Date: Tue, 15 Dec 2026 16:24:39 -0500
Message-ID: <20261215212408.2375821-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121558-trespass-morale-faf2@gregkh>
References: <2026121558-trespass-morale-faf2@gregkh>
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

From: Yadong Qi <yadong.qi@linux.alibaba.com>

[ Upstream commit 18817028301de963a3a25f6d7d652d1d3b79f570 ]

__set_fixmap() installs a new PTE with __set_pte() but never invalidates
the TLB; only the clear path calls flush_tlb_kernel_range(). The
dsb(ishst)/isb that __set_pte() emits makes the new PTE visible to the
table walker but does not invalidate stale TLB entries. Overwriting a
still-valid slot therefore leaves the old translation cached and
violates break-before-make: accesses may keep hitting the old output
address, and changing the attributes of a cached entry can trigger TLB
conflict aborts or CONSTRAINED UNPREDICTABLE behaviour.

Two in-tree callers overwrite a valid FIX_EARLYCON_MEM_BASE slot:

 - earlycon: earlycon_map() maps the UART before match->setup() runs.
   If setup fails, con->write is unset, or the DT reg-io-width is
   unsupported, the slot stays valid but no console is registered. The
   console_is_registered() guard only blocks successful registrations,
   so a later attempt (e.g. a failed DT earlycon followed by earlycon=
   on the command line) remaps the slot to a different UART.

 - samsung_tty: apple_s5l_early_console_setup() overrides the
   just-installed entry from PROT_DEVICE_nGnRE (FIXMAP_PAGE_IO) to
   PROT_DEVICE_nGnRnE on the normal successful boot path.

Both are valid-to-valid changes (different output address or memory
type), which arm64 requires to be break-before-make.

Fix this in __set_fixmap() by invalidating any existing valid mapping
up front: clear the old PTE and flush the TLB, then install the new PTE
only when setting. The old translation is gone before the new one is
created, so the two can never coexist in the TLB. A first-time mapping
(old entry invalid) skips the invalidation and pays no extra cost, and
clearing a slot is handled by the same step.

A clear (!flags) always clears and flushes, even when the PTE is already
invalid. An invalid PTE does not imply an invalid TLB: another CPU may
have cleared the PTE but not yet completed its TLB flush, leaving a stale
entry cached locally. Take KVM arm64 VNCR unmap path as example: in
this_cpu_reset_vncr_fixmap(), a CPU that loses the atomic_xchg_relaxed()
ownership race in unmap_l1_vncr() still calls clear_fixmap() on its own
slot. Gating that flush on pte_valid() would let vcpu_put() return while
the winner's TLB flush is still in flight, so a vCPU from another VM
could remap the slot with the old translation still cached. The
unconditional flush preserves clear_fixmap()'s TLB shootdown guarantee.

This belongs in the callee, as on x86: __set_fixmap() there calls
set_pte_vaddr(), which flushes the TLB unconditionally after writing the
PTE. x86 can flush after the write because it has no break-before-make
requirement; arm64 must invalidate and flush before installing the new
valid entry to avoid TLB conflict aborts.

Fixes: bf4b558eba92 ("arm64: add early_ioremap support")
Cc: stable@vger.kernel.org
Reported-by: Huang Ying <ying.huang@linux.alibaba.com>
Signed-off-by: Yadong Qi <yadong.qi@linux.alibaba.com>
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
[ sashal: Replaced newer page-table helpers with ptep_get(), pte_clear() and set_pte(), which already provides the required barriers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/mm/fixmap.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index c0a3301203bdf..06e82846528c3 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -120,12 +120,18 @@ void __set_fixmap(enum fixed_addresses idx,
 
 	ptep = fixmap_pte(addr);
 
-	if (pgprot_val(flags)) {
-		set_pte(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
-	} else {
+	/*
+	 * Break-before-make if the slot holds a valid mapping. Always
+	 * flush on clear since another CPU may have cleared the pte
+	 * without completing its TLBI yet.
+	 */
+	if (pte_valid(ptep_get(ptep)) || !pgprot_val(flags)) {
 		pte_clear(&init_mm, addr, ptep);
-		flush_tlb_kernel_range(addr, addr+PAGE_SIZE);
+		flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
 	}
+
+	if (pgprot_val(flags))
+		set_pte(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
 }
 
 void *__init fixmap_remap_fdt(phys_addr_t dt_phys, int *size, pgprot_t prot)
-- 
2.53.0

