Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028515;
	b=cAUblrPyInPROjgZaxYF5R9erTMJsLzK+QQuv7QcN7tP5UZ2l+0NYDrTy76reYTsbw1a
	 ilCK3Gvr7Xe/dmybaodz6miepngymSdBklt03NI+k3NYg+5NxiobNYSQIix3+B0wSaXyW
	 DovGSXmNZvFaRyFMidQz788RbKv/Lj+x6lb8OWn3S2VKAMyTWLjBquFu56FzBNsLDWrAo
	 EatRPIztHx+qygPx7LpNfF7Olpy1r9vLHGSHcu0enS78LvNbOejzrjxijtd8twCQ1ZO/y
	 QFkPD23nu/j/ySHt8ZpxXxURpC9z/oYapERLbnFUva/gdxids4uEZbmm01dhG4+uWIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
	b=MvCa7zzF4o3mpBpXGDDrcDdj9WxYBIFlzac2dEXFAKABeob2QPadyaQ2uz03ibgYm5TL
	 AjAdShsFdgaMHv5pqoIp3RcGGqCxP2FwpqDTze6j8/3FLWnj1bRWoM/70Emi87mzoWzdx
	 dr95VRJ+EWXIW399EYUjCVfvVOrKIp1b5golOLCP8IXCRkPwg36Ahf4K7jpS/X7z2kiYX
	 lwGU2t9Zp6yTqR6rpuCKmBv2LbWUp7cXL4zFkKH9JFxq1I8JLFwAXeH6xbn54c6H/iSo6
	 mAn7S9w8TImWW7FZPFa7tPwuqdcIU40iuRu988pNT435Ibn/CEumB+8ez8ClHJpMiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SYsY+2SG;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E9A606A685
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E9A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SYsY+2SG
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4646176f8f.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028512; x=1796633312; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=SYsY+2SGO+PCX4Sbca/o6bCkc3pMD7DaGyc34za3W1iIC6orRpeuaZQwV3fZODWtYl
         l3L+pcAiKg/ehBlPcHEnMQuGCgEr77TxBh4HJrO2o2znoH1poVrz6qI8+S+JnPmoF+nK
         cOG6IFFOAtgeA7sFr7A+sHmt5igq+1ct8iizuFZptsZPYuh9xmTNByLlV5r80gHuery4
         1taZRoCkt/LiOy9iRMRgJAht7tjAk+Lqri/eav/EVF76NNostBCM5KouhRIZCsg2R1Rb
         AiqjHSzKt5WygegPxHqrkRXn9nMxXEotC+MkmRWSEXX2EBv8MpmmhXCgqJ6FGnFTLye1
         K5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028512; x=1796633312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=g1F9eekSHeGbW9KEzY4iSCfsxxdmWWJhAbj5OekxKVrlXzqjqNLBC4zbdw86rookbm
         xFyzbwfF25U788TWXUE/ruY5uUGSt80i6NpOz7iOiBzaiKiyhihFWr+3PVeHUsDMugms
         Xatra4xeWbN1kbWtQqZ/wNrPIn1sSJjsPu80lVCm2eegeJlaS0vKb4pSFUBct4YHZWwC
         l7vArPoZ67Jqy4T9pv/NufffIRXbifuRuNwKpSpqA1m1C5rww5tyfrKibvxb+JZHQUfc
         Wb6wbUwe6l50uiGDkRTKXBqFv1CL+a7ky8thCX3hI/zqFoOcV3Sv264WsIr3gDfkJXLC
         Ap9w==
X-Forwarded-Encrypted: i=1; AL+hErGnQ7oopFEr2oM8t88E8taToFaWfVSRwcYWsHQHUr9SriEAok9DNfg0TNfoqCPvEnm2y4Qf4+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FsxLcOnpel5QU6PBIWmUZVel+t/sQg8ldW3g0yH0Okm4p2NsE
	6u30JEGw8J5LbsfCm+OdUguf/3YtTIjlN9ztAGnht6OzNyR5vt93/MCmXD2gSr1S3Gc=
X-Gm-Gg: AZFdTZfOnhMiN5Yc1m9mMxYOt+QiolBY6U7pGVQ8Ur89rXmDoB8jdbvUGMGAoZsO4V+
	gPoiSFrNNA88USz/FSCZbrpm3FH2FnR7jsgWDvRRDSOjocD/h/HpQGHCn3SkeCkvrZgDSqPQ9rL
	OTvcUYob0sjZ8ESa4zn8NLPhkGVX1A8snvu5XvzPZZm4Jvq3p1lsGIwZEcqp/WLEB9zC4lszjRF
	9asq8pEaGW8N29nXuI+MWcL3+bstQaJyz7oTQ5rDSXGfnXGa1XX2OGOXP0PCI7wjNKBKyGIVnvg
	X7rKWcugklJudJsdrZUM9YS7TQI6ZWCSdOG2Mef7X9SgMbnMjsc9nx3L51m4gBH2tV/KhGBmsTC
	h02tRmPKexDFAksMymvMPF03KD8gF0BLK2OBLgQPnndCAA6B9yuPAh0meWZFzJoecw9CkfsEzTQ
	NtyEc5O8JvJWSEyilcv7iuyOaX4G3ls4psHT03e2oeeDLpsUv2+oxMXHEexnOk5wasvB521Rjsb
	FDHN2lRn+hnwuswjrA6DVQIoJHsfbwv6D6Ex0ieeYcXu3jdqxwavJKzh7mUDxMKPUjI+Xix6SIc
	G6qEjztSUYbcw20hdkk=
X-Received: by 2002:a05:6000:2f87:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4abb5144ebdmr62647432f8f.30.1796028512349;
        Mon, 30 Nov 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm52857691f8f.15.2026.11.30.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:15 +0300
Subject: [PATCH v3 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
 resetting a vcpu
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
Message-Id: <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
changed the reset to only clear the general purpose registers, SP, PC
and PSTATE, and later commits moved these three registers to the system
register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
Fully zero the vcpu state on reset") fixed the FP registers and the
32-bit SPSRs the same commit missed, but not these three.

The impact is that the guest that boots next can read the previous
kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
also returns the old values to userspace, and a rebooted VM doesn't
start in the same state as a new one.

Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
when a protected vcpu is turned on with PSCI CPU_ON.

Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..a40f434b64f0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,9 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	/* NULL on s390 */
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +793,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
 	*vcpu_pc(vcpu) = 0;
 	*vcpu_sp_el0(vcpu) = 0;
+	*vcpu_sp_el1(vcpu) = 0;
+	if (elr_el1)
+		*elr_el1 = 0;
+	if (spsr_el1)
+		*spsr_el1 = 0;
 	kvm_reset_fpsimd(vcpu);
 	vcpu->arch.ctxt.spsr_abt = 0;
 	vcpu->arch.ctxt.spsr_und = 0;

-- 
2.53.0

