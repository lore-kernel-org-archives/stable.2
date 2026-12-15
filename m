Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369411;
	b=bw96DDz406kgXGZZ6lI7WtZnX6frbSEQyXSKf1PyjqK194IOFW13eu7ok8Dv6aUwLDcm
	 /7ZjpvnC+XRHn7encqn+CeN+72eCHzh0BhFmS9Fn9uNOF5oGROCcHRH6fUlgi4kt5dDda
	 FrBmsxwAmUBmbAasCe7ZbKswr64hjcxdODxvhLcuEUW+61GXt4eOJG+c/Q87xKqpSik/M
	 c/kVUSkFMeLgO0oWko+1si64mnk4HppjLV/IdnhyspIBsijwNpvdE7QaZMV8kS3PfiNdq
	 aVt97Bit3xWPLJ9BYR3uvwH3eXQdjZk4CvBB/Sp/5NvHWR77djeF5/oYWw41Xm1iVpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=d4URckstSRxVSBgwDmGm97LaHb19z3BabtthwbjiVz8=;
	b=DXXG9HAFXJuQgJEfo65lXr1AxWmxYnClp/xIQNPoLx0hWxY6/k26GuhauKvEYk1QN/8P
	 I5hr/Ub3X1LQZAhnNa8+1SNk/12BOg8kgtacdAYprZ9XWK/6zJvi3bhUwXXEM7HSGVjPY
	 3GQGPRN3vTpgwxjXUcSzjvYJDZaEHnWArHwLZWuYbPfIYtxKRYmHV53e9wPKrn4bLzHgG
	 s1GTitt+ysBjn8NTegvkpHGrHn+jqtjxE5MqyqRgD8L6ILFke2ciOh6yRlCKaQyuqROcf
	 yWyC54LQKbxJzqbcwQ/joW6akQN157cuAm2zeNNm2q0Vi+LUWzZVokgFkly6FdR0QLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQLXg3Vb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89995606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQLXg3Vb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58301F00936;
	Tue, 15 Dec 2026 21:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369411;
	bh=d4URckstSRxVSBgwDmGm97LaHb19z3BabtthwbjiVz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hQLXg3Vbex7W8wh7czdYix7GvwdN4dOIWl1z5GZn8nk5rSFcGGMP8rjEFCoFOqj/X
	 vWwHGWEqrJXD8vSgRQ9vZjHibYTr2NGTIEcOhEG9TioQs+7uGnNvAxqKMA5Pl8MZhr
	 wpPzCR9WGR8FvJ/jbqdN1hf2D7/pDT8+WnkN9BX/UJItkxmPWZNTdJgyeYjV/dId+b
	 x2cZK5BxMa7LFOXKhZ4zB0/cRwN/Y/lUMj9ebNzkpH2Ow+kwUbecGXArpdg5YjXI1T
	 3f5jhSjF2QPHOe2jOilVVjetHveiyTobUFutup0LMbZRdDCBsU2V6gFuD0K9ZBNnQD
	 1UNpoq6VGbQEQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Yadong Qi <yadong.qi@linux.alibaba.com>,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] arm64: fixmap: fix missing break-before-make in __set_fixmap()
Date: Tue, 15 Dec 2026 16:16:49 -0500
Message-ID: <20261215211606.2294814-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121557-unburned-finishing-ad20@gregkh>
References: <2026121557-unburned-finishing-ad20@gregkh>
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
[ sashal: Retained __set_pte() instead of __set_pte_nosync() followed by emit_pte_barriers(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/mm/fixmap.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index de1e09d986ad2..ab82d32bbb622 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -123,11 +123,18 @@ void __set_fixmap(enum fixed_addresses idx,
 
 	ptep = fixmap_pte(addr);
 
+	/*
+	 * Break-before-make if the slot holds a valid mapping. Always
+	 * flush on clear since another CPU may have cleared the pte
+	 * without completing its TLBI yet.
+	 */
+	if (pte_valid(__ptep_get(ptep)) || !pgprot_val(flags)) {
+		__pte_clear(&init_mm, addr, ptep);
+		flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+	}
+
 	if (pgprot_val(flags)) {
 		__set_pte(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
-	} else {
-		__pte_clear(&init_mm, addr, ptep);
-		flush_tlb_kernel_range(addr, addr+PAGE_SIZE);
 	}
 }
 
-- 
2.53.0

