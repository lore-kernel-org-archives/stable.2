Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206155;
	b=paIAVrWGYBFuR5FOX0pIs+UOoiThleIJQYq5rvXyPq5HZt/+VLEYjCwoMTLbeOQ4V6nB
	 Kg+qjfkV8n5bBvzMapaeCp1SrzF1WgWjs3aNmpiCluw4dP8iEijSaRUqNCkm9I9fbAQro
	 W5cu2+1txZZ602iyKmAtetV1pL8xmj/70BHuyswJWsD6UM4kSFX+pXrXTORWC/+gc8BDr
	 q5bH1VluOLSb3V3BhPdl0lO9R/zmXwD2dipIK3/zJ8DqYjDuzTUoJN7AhxovJAKoHlib3
	 YCUBCwI3R8pew+BbocTOJwtFDE7z7j1FRK4kKV42oekIQDKviLEG1O5sfJw03Zj9XdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
	b=JuerolHzrqSmL7JUviY+x4eT3lM5XyEpqfKb9r8JOj4Rth37N0w10DnqlQ6jeE/3igcs
	 DEDZtSVzU6/Um0AGmAd+AimK75f+/ZqUl/R1vgrqbMbzTlSf2lk4IsGCKnpp9SFpgkTcU
	 8NkXkKva8lDpJDHVbo2/tSYjBHyJuDHbWHAKlyF24ICLYRmXCZh5Kx/rvkeGgrYalk27Q
	 8EHLOhqclhyskFCVBe15e6mfjYSvWXhW8oP1eFyoqwhFmwRr0FDOjx7BVfHXGPBp7SMl/
	 LhBxjyF/KYNI/MA75mjTIwCOXGpF8r0Xd9ZHhAw61sFyeR5t2RvKDQKlJRApZMveu/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gBML3RSO;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A54606A69D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A54606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=gBML3RSO
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8177198f8f.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206154; x=1796810954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
        b=gBML3RSOG5Lb+aqwg4euvjlRoYa3Mw87q8UTroiNX/8EndgKG84u2PZTpU/OMjMpx/
         ulGjWHFmyEbXZkObacLTZdsU2ZD8gnR3vyv+xL4hyB2ULC+Q54t/CZy6ZvtfnCwvdNsP
         ljG15r+fYcLGSM6MQRxLMzZk7xrUB1KEsIuhX6bSL27a7yGNiIDgRmFOQrSwaIC3QgH/
         wTY6xu7f5tjSYLZAqp+zPuK05AoEUPtqcS2VQB+mf4djrT/7x18T4dls3z1qMMA82IUt
         Gx93WOaiYnLi9v/4NctPoGoON6YvQPQvSFKJaM7OyVaqdS6ail07hfKgXPcw4W2XxTTN
         /joQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206154; x=1796810954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJH1nUsnbixxIHEWvpIRBGng9yzgxFYLz8dPDZYEZSU=;
        b=abC85hH+QEK4wZMlQbBeZKStnHdmPGSszvSvQWWFfWYe1ndsIAG+8Gv904fcPQU6lI
         CzcdOWnwyn2+/1e1PtiCubBBKss45lSjnjc1G9qO3Y0xoOwub15m7RyNea2VNs7UgYvU
         OwvC6glW17dAIpmFH+J9AuyBiu1Bp7GTdul6zkOFHfUyfsnNfS7Eqo3RB+x8gvBma2FI
         qn0buA7qvHKzdZRf85+EJTr/9aBopIY1nPF65SR786+LTKSIFHUJ4AgkpaTeBXhARW6B
         jBj9P0og25iBLBlVmdDlefVVZRFK1nOem9fSZTflEVIgUEhuhOJ+UyDKNWlRcvfNpJgA
         +hKA==
X-Forwarded-Encrypted: i=1; AL+hErEUFrSiD+88l3xUrnAh2eW2ubJQLOuLNEpKHQac5+C4kGwniCuCArob1fSFDMlaiTzejSNmBBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iAK1P0QO8lIK94Fj0F9aHNGP28Va4VI5NF8dBzpZ7v+6f5Vku
	+rjz/qFqEtlpd6XPjbY6yVr0XRLLI6Vw5mWsdxl/lZ3OHE+TH85LIeT0EB27SWlJD4A=
X-Gm-Gg: AZFdTZchvOqYmq9yd4Kd/5AKa16L1FOETw93dQPJNbcp52fvvfC2ocb+flhDG6qKWhp
	YQ9WRImZLpmA9EkqSINXGuoxsjLqQaU5rvpujJVaeEpT2b/m26NFae6PmFbW9RZ0nQepFnVBveW
	ZTIla1cKIqDfNCz7+s4Ey0gAiJx3MNBarYy/uwLoeJsRZ6P/NBQWtPTxga6fns3QctU73yGQ7rL
	Xf+fm2i5o9sWj6LX/Ml5qgAljFyAhO6mfW2j/YfrNalFOc8hFV0Og7hw+U6iWx6C5sFRwcO/bxI
	hj2DqOvoJrhJlDb/ms8Nv5+KfW1lEDP2zl37zhMIOuNOnikpO7cWMdetpZ+FTjKmSCuwdPqvTcq
	gIKEJKcUxZgmELg2D5Z+Ug2RUALbDUHb1s0W6wV2s5zr3pnQO9gPCVXgVMZgOSzPxp92am8wjys
	P4SFg9PtUu1MQrUUAh+hBM4kN23k5wse+HZa5r+KvTvwycVFrHk7HYtxyZw5eWFs1O7YoCUXOAV
	GHehh1Gt2s+aOxRgYt1Atrbw2kCvZQHJiQ5hnJbZj1Pv0pXNKdJFHE5jdRyjJCYHowIzsttqddG
	TNIBgKTLokBk9q1e2DrUMk7gIefHplQ7HUqoPCOe
X-Received: by 2002:a05:6000:111:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4abb4c7aab0mr60776134f8f.45.1796206153525;
        Wed, 02 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm70811945f8f.25.2026.12.02.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:13 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:58 +0300
Subject: [PATCH v4 3/5] KVM: arm64: nv: Update the shadow MMU's VMID for AT
 emulation
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-3-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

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
---
v2: Unchanged
v3: Unchanged
---
 arch/arm64/kvm/at.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 893bf88f2f75..4a1767704d22 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1476,6 +1476,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1530,8 +1531,11 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
-	if (mmu_cs)
+	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
+	}
 
 	return par;
 }

-- 
2.53.0

