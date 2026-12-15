Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370175;
	b=GiMgNfRvhl5rzdYLDxxvdxOaEfnTw7H3kljevSzlRPT28Yr+6doNzQ7XWgtZmAZCxlJg
	 WevzrOpRIbFlFiEsFkJN5npidh58quaiDYAtQdNx39d5fHmF8cYhTo1ztu7Zt4ZLIuSQG
	 jgc+EVY2FhPJPlRWwbUmsNCH2PoeIoCXMlkTtRmg2dkKDz9cU37sd0Pe+Nt9jVb24VOtM
	 140I2kVgJIQj2sBn4jASAsPZnKTexvG+osX3w3ROegv+n2anwKYpCSZsnHO+8s8C91L8V
	 s6m6q7+/YVvMowccgULyA1yEUKOwqTO6kJ7XIOYKj6b3CeGPBAmywsGmQav4x/wBQ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D/1Yb9teTU5GFmLsxkCAFD3sl+2jk32gZ5ZjBguPZrI=;
	b=acxVGSROXmEIj4+RN9lICnhgSq/znm4XJt3h+rv+N+uHzMqvh47c/dA/zoojH/aeJsOH
	 xbNZGfnmeOatCQ0DABeyuygojqxi6B5a8H1H8w626UzgV8S84X8wwn3H/KEhZYDzJMEV/
	 VSqrAJuXeyyREHuE8LmKuhcgCSgEwIkYo8Wh3UshWvkY3WdxTkKjxgf2I7fK9MemhT0Us
	 dAhbAtjihrsJGz1v6pI/OOazPJaL/nPNznsp+iWIHIetS0+fnIuTHkkbjfxeOIjWDX4EA
	 Td8GIHsla4YBtjQznJh8gO5vt44d7gKyXlGXtFRFcGwFMMY3KoX2vVCbl9WPHT7T00g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfyzV6tH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E787606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfyzV6tH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E171F00936;
	Tue, 15 Dec 2026 21:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370174;
	bh=D/1Yb9teTU5GFmLsxkCAFD3sl+2jk32gZ5ZjBguPZrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dfyzV6tHJ3zdBboy7GoSQpYwf21kTNfVSBwuS4JySXKlW5vQF+d5HRZYdZqR6jBa7
	 4/AIAfI6b/dGvtEjWL96CqYo7zrRmgM9iEXpR5j81XVjTqnSI4cyUoqQXGmCmHF7p3
	 uZ9AK1DtsRHPzRRyKVkL/ilaFCccuRuNbP1z6BJf90QIR8Zl84bV1Za9X3GQ4TmCAa
	 VZn8miyo/t3QfQk2ZZafYS5NKoW9LuNNxLILQTOxI/9jT7wnyi6bqZTSPINqIK85XG
	 7VQuhQEPpZsee57gVzNTHVTyJ1DfYU1G+gnXS8od+mQCgldX4eYefP8Y/Ca0wWndaF
	 HRuubKJrWa/mQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yadong Qi <yadong.qi@linux.alibaba.com>,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] arm64: fixmap: fix missing break-before-make in __set_fixmap()
Date: Tue, 15 Dec 2026 16:29:32 -0500
Message-ID: <20261215212852.2519082-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121559-armless-enjoyable-807c@gregkh>
References: <2026121559-armless-enjoyable-807c@gregkh>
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
[ sashal: Adapted the change to the original __set_fixmap() implementation using the existing PTE helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/mm/mmu.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index fb6a731970028..04316d12f425e 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -1385,12 +1385,18 @@ void __set_fixmap(enum fixed_addresses idx,
 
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

