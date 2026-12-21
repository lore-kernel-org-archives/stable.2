Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868440;
	b=EoTe2cAF5FC7/PJRUmBa9wRH/7CzQu7QMDDDtW5804kgYcYURV7mhLPkceKA3akj0z9Q
	 1wTIBnR5w2w9+Q0vLToj2HYe40owQ3PQ0K9xNJ0PApGk+yDmQU7n54egx8jyxOB8Bce3t
	 KvS+7Lt7gUmHkRyVfGswW9zDlhfrTLjF6M07K+cwOLRPbDE7gDYxCO2UJj2F3GoNrUJff
	 uxO6kg8ndZptW6IZKEQdRldnDIgfsvngSzZ/E7JJO01muAP2D6Gb8D8YurLBHvIMEzXUV
	 YtK4vnExhPA1prbsMg9BZDR0xkOYA/6GNOhsK0yYN7eSi9IRxJtMP3rK8qdkJCyr3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TubCT89H5iY2R7nfRSDfZ+rHlsgSIItnLY1tGmdg+qs=;
	b=prXaJrExz/ueSDnFlriAJdTd94pi0Gk4tZilq+Ok1lqfLXNoh7+azeYiSR7GxWAv3fsQ
	 Wu7P6q739p8Y/8IXgAap9l+imt6DYHHa3ZN67tNK4xm68B1jSXQXc/Z03aMJrwC/F8qgy
	 IdS7P9APinuXKUwnaEjSin1pjdPKbzluOIzhhwBy9ZLRwRJr3+/JiDx+9hxycdZXtT/6I
	 SKFnBtpGrrbYT1AP/ny6+VOVBwgobHWAhNEch4vWUixf0Dq17JqqCvKtp0C53yCOGbwux
	 zoiKvZSYUI0fxSJjQJ3T1xJb+coa5OIpPES5oEb7sdPzp05AV1U09crFTjsNugf0rkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBt9+XVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007C0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBt9+XVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C83C1F000DB;
	Mon, 21 Dec 2026 15:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868439;
	bh=TubCT89H5iY2R7nfRSDfZ+rHlsgSIItnLY1tGmdg+qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OBt9+XVXOUAamAjhkI8GA1Qqxx9mTTtmkobw1xNxNao2e6Ky9t75N6Crs6F1ZIWPn
	 cwitW2O0/1BQcaB3XpVNI97T+DKNTn1YjKaflomfZarTO4+laXrMVngjdTAnvWPHlL
	 gfz+ds5Vhd0xYTR6Q9XqKS8AFaiiHumbSgbswKAPCr4jHXGWdi1olmmHg09i+k60Td
	 4wAJ4/LhsIixJaIDsNj+YbMpyQtEwg20nyNj/DhPZTQTsMazxB3lxyeRQAAeO33pt0
	 cZ3iZAhSZtvsKB0RiNXKNXTzrejZuHlN+tQP2DzUe52QwlE1Jxw7BfzzHKFwT0elNl
	 JaEj5L1Qa9fUg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
Date: Mon, 21 Dec 2026 10:53:57 -0500
Message-ID: <20261221155250.3867693-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221155250.3867693-1-sashal@kernel.org>
References: <2026122025-extenuate-legend-09ac@gregkh>
 <20261221155250.3867693-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/at.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index ca5e4371d0d7d..fce041962456a 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1349,6 +1349,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1388,6 +1389,8 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
 	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
 	} else {
 		if (tcr2_cs)
-- 
2.53.0

