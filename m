Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869466;
	b=NXjY3CfnIGlJreh/2KmY8qdaVRxf30pqwovnRa+wJnBbm7jL8tqaq+vSn48GoB0Z/9FK
	 /PMkQsYeL0eIJal9AgkFE1TsPHKkHbytkHnbBPmzrNugWof2Lr+uh3BBrtXK5NZjFpSTa
	 slaxdlMpPgObONB6cqrb5714WOLgYZMNcoflbkFysCR59t/w1o16wLrar7/ioQn9bUb8C
	 zuo+1mPu1ONr95ejabMlspvzP0bfxfzf6jVhm6E6Uwywiu4wicAFFN+oyIoq4u5tdteI2
	 JJQHfP2bB6vkA54mmyobuAUGSlcAffUi1Q89UfwQQQX3mVz4lx0iE5Oh7nmaJaUsG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BtITARIaFiiAki2VnrTiDVruJgq9sc5ud/cYxT/HWW0=;
	b=HJMUid23oSiKoB0fLfDc/5V5FfAgMj4782KUkZQaqo7Yfwq+hWU3IYJy9XgrIWrLVQL8
	 R0wJeCHGtHvyEI2q/ATync7Cd1NaOaVz+VPs/wR543ctAE4ZKfN9f/5vvqLaATm69RN69
	 QOzkwK9ItNlmkmQ8uYfh4AUNuIWYNVAQul7VFFYdiFe6juf0TdVFxiOvF+wTzhqEWGgMH
	 k/2sWMucgAqOah1kCogipku/WBPst5xsnpctGuL6wYJ4xJPw/+RE+4cJjBOvGUhQBeZLM
	 8fdzBaB/Zf3teVzvSu84bNiDZDN4i4KQeMkFf3j6ckZAP3pRwktW9HZoEJGQjnk9Usw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beF+cjvO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3435B606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beF+cjvO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762801F000DC;
	Mon, 21 Dec 2026 16:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869466;
	bh=BtITARIaFiiAki2VnrTiDVruJgq9sc5ud/cYxT/HWW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=beF+cjvOkyg5fzgOuuFWePjP0/t9zMFwRdyFS7hCTo6F82QCZAaK3uT8D0e5N8po2
	 1QYt5jEPdRsZcf3uGHTOUbzgWorSX3/1NilpXtTB5FwoPL6zGi4dR0R4qQf+p/3GUA
	 owbqlFmYAbJGxwjIrzONrfr0/RZFEYfavwuwnWy6fV2V/A5ChN4SvU9XCPKgiSgX/A
	 qJFxnuNjmaB2s7jPFOyyAw5/Q3uTrv7RDa/pEyBo8h0Cqbr94e8t1H9hhV17DKU4bE
	 ymaQpwpy86tIZqY5cJT/5PnygIs0hpvPfRHBUUz0K1IQgT6yt3W4/Cs38sW6kd0htv
	 ydCegrsT8aeGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
Date: Mon, 21 Dec 2026 11:11:03 -0500
Message-ID: <20261221161006.4175086-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122026-surface-diaphragm-1db2@gregkh>
References: <2026122026-surface-diaphragm-1db2@gregkh>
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

From: Dan Carpenter <dan@pereq.eu>

[ Upstream commit 838cc55b3c647bec9f604ab72e770d44db26bf18 ]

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
[ sashal: Adjusted context to preserve the two-argument __load_stage2() call and existing E2H/TGE restore condition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/at.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 8192bc0bbc87b..6b55f7185abf1 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -915,6 +915,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR_EL1),	SYS_TCR);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, MAIR_EL1),	SYS_MAIR);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu, mmu->arch);
 
 skip_mmu_switch:
@@ -951,8 +952,11 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	if (!fail)
 		par = read_sysreg_par();
 
-	if (!(vcpu_el2_e2h_is_set(vcpu) && vcpu_el2_tge_is_set(vcpu)))
+	if (!(vcpu_el2_e2h_is_set(vcpu) && vcpu_el2_tge_is_set(vcpu))) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
+	}
 
 	return par;
 }
-- 
2.53.0

