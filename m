Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796989;
	b=DYgc0nlRflLsltNn9YzOoaTbwFgnrTdoOPeanV0dFyIKsM9Hx45RFateMwLQBLq4NimJ
	 4DZS360OQgXcE8rtSK1aqFX5zo8T17ky+BpajkcQyWHwEqyGttHA5IML6G4BoSNfzWJoj
	 XtekinLyQA0elSo2juDMfj+oD+mYmpsAqIMIX3jUJrmrAvlBNBLRZseoE6HhSWcMhlRs8
	 sylBp8wYjh2NNk6C6B840ZgtOmCpMpgM78b4GgWIt2+xp/AZGPHHCrsPQIabSzcphoH2T
	 I+O4wD+Tchah1H3w5PH6qmXaDNNLqlqgFi1OACYSTLK56GBMUI7zc/125WmzWKi8Uwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796989;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dLYGb8oNqUN+CNgoQdKW85evqeBIBqKOPn1f0EZ6e78=;
	b=XIpiBJz0kBM93496HF50DONng/SG0QpoIR82nbkUdagQbJ4If3BT1udbOesr8W9/iU3a
	 oCTTWjxQsefBUs659hCeHAmtcgXyNQ4hBDHHjNAwbIbDLe4IFXmTR6v0xsus23m0nf5wl
	 F9bCk3osUN9laAgQQyJe5+2C0fKigreu+N1hPwZtCtfkB7ZF9SuoPp8WGBHw4e4PoMJyY
	 KkmVFWN0mu/ReD5P09IMeq05F133wSl/c6t3agNPw66DBCiHAPhQXNvLFyk6DolNCSKe9
	 snYBan27p40P9fyW+qm1puYvf8HjvsiMcQV8Z+5p887Q0/CiS/voc6/XlmhdbnWsJmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ftQZSrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D73606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ftQZSrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746501F000D9;
	Sun, 20 Dec 2026 20:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796988;
	bh=dLYGb8oNqUN+CNgoQdKW85evqeBIBqKOPn1f0EZ6e78=;
	h=Subject:To:Cc:From:Date;
	b=1ftQZSrQy1S6Ocd1W7FF0LAgJdj6EazI5Kcmp0KY1xR6tLLo00pGXlO53zlk1w9Xy
	 cRfPlFTBrjnMUzGzw56A7pgUOswdrk1xcGxJASYMtY1rx0Xrfxz9aFMxxHJsupkHYh
	 GiQAwN5JXDzvUxTJ4JFDpjmWvaXSZ/xmx4T3H3zY=
Subject: FAILED: patch "[PATCH] KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation" failed to apply to 6.12-stable tree
To: dan@pereq.eu,maz@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:57:26 +0100
Message-ID: <2026122026-surface-diaphragm-1db2@gregkh>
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
git cherry-pick -x 838cc55b3c647bec9f604ab72e770d44db26bf18
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122026-surface-diaphragm-1db2@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 838cc55b3c647bec9f604ab72e770d44db26bf18 Mon Sep 17 00:00:00 2001
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 2 Dec 2026 13:08:58 +0300
Subject: [PATCH] KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation

There is a missing kvm_arm_vmid_update() before the __load_stage2()
in __kvm_at_s1e01_fast().  The bug affects nested virtualization on
arm64.

In KVM a "stage 2" refers to the VM's page table mappings. The
__kvm_at_s1e01_fast() function emulates the AT instruction, which
translates a virtual address the way the MMU would and returns the
result.

Each stage 2 has a VMID, which the hardware uses to tag TLB and
walk-cache entries, so that one VM never uses another's entries.  There
are only 2^8 or 2^16 VMIDs, which is quite limited, so vmid.c hands
them out by generation.  When they run out, a rollover starts a new
generation and flushes the TLBs: the VMIDs active on a CPU at that
moment are kept, and every other VMID can be given to another VM.

The kvm_arm_vmid_update() function checks the VMID's generation, takes
a new VMID if it is from an old generation, and marks it as active on
this CPU.  Without this, the shadow MMU's VMID could be an old one that
now belongs to another VM, or a rollover on another CPU could hand it
to another VM while we are using it.  Either way the AT fills TLB entries
tagged with another VM's VMID.

To fix this, call kvm_arm_vmid_update() to update the VMID before loading
the shadow stage 2.  That marks it as active on the CPU.  Then at the end
of the function, undo that.  Restore the original VMID as active while
checking for and handling rollover.

Fixes: 477e89cabb14 ("KVM: arm64: nv: Add basic emulation of AT S1E{0,1}{R,W}")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261202-nv-tcr2-v4_send-v4-3-6baf9cfdae8e@pereq.eu
Signed-off-by: Marc Zyngier <maz@kernel.org>

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index f28791bc35ac..6d5f45ed29a5 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1484,6 +1484,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1523,6 +1524,8 @@ skip_mmu_switch:
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
 	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
 	} else {
 		if (tcr2_cs)

