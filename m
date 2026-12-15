Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342242;
	b=V3UxTeXW932vqhD08MrwXVbnb8FbE52WmHzGofvtpjhayf79ikP8xOboaiARCrlj2zvW
	 7vlrB+r5ZW+iw6ZgmicsyzBmSF2yVW5hM0qxiRmwCoHJUtvLYbQtULuz8pMI1IgHw7Xsy
	 9E+MubT4Ch8wy5ReDqQvQQ6qyZ1AHZZq7grKeKaZvNRZm9RxSSx5Ke709Do0yR88neUOu
	 8E3J7yT4JB6xtzk51vy1KYIWzoZkJM1b12Ozis38MQJ1ZAI/2AaekPFZinPpAqjsmdJ2S
	 P3LDuuuWyRtyijwXKkGhUCs4n0C36bnurm+Ip9WEkgmixvN9bbGRa+3R7LxVeSgydpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342242;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bPHVS/sJBLZOLNeCetPJSfXPNtKPp00hJhnwoHt6UIo=;
	b=nePlTlYHoGWw3jtsUmlnUrL6ATZEiJQ9wTYld+ZMQB63wwQfAm6MKHqv4pCm2ZkdrRhQ
	 z8ngfx7flOlB1nAIJefIs8T7NErj5bQaz075AiUM9hXXOO5e8jie4RON1LQojg8DyO/Ia
	 Xlw14P8X2FGjltwm/4lvML1Pp9B4V6f5cygfEks9AuY9jSqGrhJQzp4Nr1prix3JWrkD8
	 X7NLXWQqmL/PnqheQ7+JEyC53V+hpKgH7JdkmfQ6pQqmA82WUhafbAnFJEZD6vJ/qnuds
	 zNzfj7uueP6DzPD4IBVmVs4eu6soRdC/rogYABVRP1SqPK8FR/cera1/AyJHruK98NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Hbc/+ZLl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63336606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hbc/+ZLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B838F1F01564;
	Tue, 15 Dec 2026 13:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797342242;
	bh=bPHVS/sJBLZOLNeCetPJSfXPNtKPp00hJhnwoHt6UIo=;
	h=Subject:To:Cc:From:Date;
	b=Hbc/+ZLlk2m1LNtee8fQbxeWJdntNvuCrB9o51bx8zR5aQ2pxIyQgeNasMaUdqc6W
	 rtQ+qzxrE4wX2zPqXLGXhHA9YH/ARUmWaMfTLDckV1cHrvVwTVfnOSyPEg9ERvf77l
	 PlNqopWtcimBg8Im7QGkuRd3Ds6fKKJS8801+CD8=
Subject: FAILED: patch "[PATCH] arm64: fixmap: fix missing break-before-make in" failed to apply to 6.6-stable tree
To: yadong.qi@linux.alibaba.com,catalin.marinas@arm.com,ying.huang@linux.alibaba.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:37:58 +0100
Message-ID: <2026121558-trespass-morale-faf2@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 18817028301de963a3a25f6d7d652d1d3b79f570
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121558-trespass-morale-faf2@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 18817028301de963a3a25f6d7d652d1d3b79f570 Mon Sep 17 00:00:00 2001
From: Yadong Qi <yadong.qi@linux.alibaba.com>
Date: Thu, 26 Nov 2026 10:22:27 +0800
Subject: [PATCH] arm64: fixmap: fix missing break-before-make in
 __set_fixmap()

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

diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index 951004ad700c..c8a0d008cf2a 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -126,13 +126,20 @@ void __set_fixmap(enum fixed_addresses idx,
 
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
 		/* The slot must be usable on return, even in lazy MMU mode. */
 		__set_pte_nosync(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
 		emit_pte_barriers();
-	} else {
-		__pte_clear(&init_mm, addr, ptep);
-		flush_tlb_kernel_range(addr, addr+PAGE_SIZE);
 	}
 }
 

