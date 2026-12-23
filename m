Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021642;
	b=Mu5SEbzoqtybYkxkt1TUCBULxJIjQiJ9Bp4NoAo0Q8e9ccXiK8qIIdGUqwsLDLHpHZg6
	 eh98DmuCfRKHED24tswqvYDFoVFEmwG6GWkTWGEa6mmp7xQdtSR8vAsfca+nzaPp6g4La
	 u4dS7i2mfqazJvhlfcsiaUSjwZF2QrQ69CexIEe+40gUVE+5FcG1ozN/SMSs5+usV/ubh
	 /f3pfLOJPKANjjDOD89iYmr+OH6t1rz6ELyW6Bec9o4+TE4m03MreZRerjYL+3faZd+rt
	 ONmaMXwrPoRBMYO81iJwVPn5T0YrCnOn1MlJOidxpkfUX2bJfo7jgPMtgSlbIAJQWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021642;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ycDhDeLj+asz5oGz3ji0R46WoZi69D3DXZu9yf2JZko=;
	b=FuAVq3Nw0pB1/AnXB+5R8LnD+mo7CTxQPF5/RMlr96HiHzQ53IuJqpQaZX9StFq+OCYS
	 lg2felfPpccOkl0KNm3Eo5fbnapy5RRR4seyiykZLK4P+Qthk2mRdepVXvSw50vLOCeK/
	 3MO4RXAFeosT2+gR4JsTY6R/8pbYi0Ebmu2nVqQkqzfNXMHyiEhdwshEKRXqOBLyvwqji
	 0ZuFc3+PvguCz0JmgNGxwVLkyNh/nioso427Y5enwhqRu7rEdGCvtgA7ADfpNcoKrHje7
	 ZVHmjbYn07aIpeL6Q74wN1mSLo3lVGZPdMWDAG8IdjtlbMW/+l/lFLpDqzi/4kQfKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YTD1MH3r;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46E95606A333;
	Wed, 23 Dec 2026 10:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E95606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YTD1MH3r
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B0190152B;
	Wed, 23 Dec 2026 02:27:11 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 8B0663FA21;
	Wed, 23 Dec 2026 02:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798021634; bh=FD5W1994zsmxDthgFLKfG3T6XGEFa9kaNUmdVLk8PE4=;
	h=From:To:Cc:Subject:Date:From;
	b=YTD1MH3rOi3fDFJh6/RovHWa1a6ccsop7GyFvjd2Wast0bXI9udg5oYqHvsxedbMO
	 JDIc+m5r0oZ0DV0hVXjmuJZpd6cF1kUXlM1ZJLqErgZytXAqQjO2ROX2OVGNuOfjSN
	 1UVVe2TWusO3SSviALs/0HgZM5Fdl1zSqZuRZirw=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: nv: Exclude LRs with a pending EOI from ICH_ELRSR_EL2
Date: Wed, 23 Dec 2026 10:26:53 +0000
Message-Id: <20261223102653.63935-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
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

An L1 hypervisor can use ICH_ELRSR_EL2 to find a free list register.
KVM reports every invalid LR as empty, including software LRs with
EOI set. If L1 reuses such an LR before reading ICH_EISR_EL2, it
loses the EOI indication for the previous interrupt.

Arm IHI 0069G, sections 12.4.3 and 12.4.4, excludes these LRs from
the empty list. Report each invalid LR in either EISR or ELRSR.
Count both sets of invalid LRs when checking for underflow, which
depends only on the number of valid LRs.

Fixes: 96c2f03311de ("KVM: arm64: nv: Plumb handling of GICv3 EL2 accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Jia He <justin.he@arm.com>
---

 arch/arm64/kvm/vgic/vgic-v3-nested.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3-nested.c b/arch/arm64/kvm/vgic/vgic-v3-nested.c
index 82bfc4d4f122..2e1fdbbad83a 100644
--- a/arch/arm64/kvm/vgic/vgic-v3-nested.c
+++ b/arch/arm64/kvm/vgic/vgic-v3-nested.c
@@ -150,7 +150,7 @@ static void vgic_compute_mi_state(struct kvm_vcpu *vcpu, struct mi_state *mi_sta
 
 		if (lr_triggers_eoi(lr))
 			eisr |= BIT(i);
-		if (!(lr & ICH_LR_STATE))
+		else if (!(lr & ICH_LR_STATE))
 			elrsr |= BIT(i);
 		pend |= (lr & ICH_LR_STATE) == ICH_LR_PENDING_BIT;
 	}
@@ -192,7 +192,7 @@ u64 vgic_v3_get_misr(struct kvm_vcpu *vcpu)
 	if (__vcpu_sys_reg(vcpu, ICH_HCR_EL2) & ICH_HCR_EL2_UIE) {
 		int used_lrs = kvm_vgic_global_state.nr_lr;
 
-		used_lrs -= hweight16(mi_state.elrsr);
+		used_lrs -= hweight16(mi_state.elrsr | mi_state.eisr);
 		reg |= (used_lrs <= 1) ? ICH_MISR_EL2_U : 0;
 	}
 

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
