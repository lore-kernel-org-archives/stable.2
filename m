Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374119;
	b=tpzOOaBHvpqv97B9CUz+GIO5M+4om5tcnq/4oX/ZwMyAlN0jJH1oW70tX+piXISJA+8x
	 0YhrJhqOaopwzxmRAhbA3r2uLkYp81ByRd+DLeN78Q9oruGa9Nc+DbiO/b4KhR4vmbq74
	 L5oeh61OR7RnFML1n0pPVRF95k5+mdkHfTEDgkBifHrtBCPzjWvrLyjMO8vms5uJ9c6N0
	 x+vFMEGmnNudVlsnlNko4ap0hFrc6RO5WAtkAxxTMhA7hvd0tqVaEJIku5ZutCe+tEbnt
	 Cg4yAH4cWM64IH3L4gZ6oteE4BGMWNf3tnY9LQckjVipmC3Jf4ZSVOZBwLpV4GpWChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
	b=J2vpCvryiQleVW/2MF95wL6i+CjDsuBzZ7eBrmU5gu5imWXp1K7RZjilZUZtMdFpWTkJ
	 ZkzlFSn2fwe8G8jTOAr/mjEHouLDGBH0TPm/7PErR6jlX7X75xBkfWzT68FyK5bfdZASc
	 OsPMXY1No8DnJYzN4Vt2o7GP4pzmlUTLky8RFvFju5g4WFQ+2XhzhoK/GHDFIFTNZBkP9
	 a7skE2bKGefJCQjtBow+pJgzTuO14Hd1Kybsw7Ce1h08g14+bv/LiC/SY6PohL5HtBiuT
	 NJqMvLZOC2qrLaajWAbIsNiZatIJmBSuj5FOc9SyAFXqep5MpyMhwpBPDuo6kaxogQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=e7z9xjli;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16705606A6A4
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16705606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=e7z9xjli
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492690dd5daso521754f8f.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374115; x=1796978915; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
        b=e7z9xjli4ozC9DdZVKxmqABirI8mQZyWnOAW+dcOnZHyKfTxe5VZGKwXj+GqLiTw3x
         HfO2xqF/RQW1bELDjzg6EJaD2YBMM/mUM6CPLc/BeddCaYZik0qyRHYpAAex015nj/Wi
         Zy/wbJtW93drhxCcntfbcf+WfW56fhqYQPlvcdifh2Z42ql3JVnwG2s7xoJ8BTwRDAxp
         +0IEBTBAw3ykGSI9sV0w4dvXPgCWxpBZzs98kH4oeqcJv3HXvou3rEr07IQA8Y3T7Gnu
         A7rwOFlSRKsVJHc3bm14sdqItvWEL6x3czaxV0HdXY9mfaOX/m/1O154a/EixUHluCLr
         jnDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374115; x=1796978915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
        b=FpWBQMNqrChqti6zgYreknt9Qx5jLR3sfIhHEMGM7UFhEnFQuujbKW33/DJR628I/S
         JShTOO5YH7zCv+he2yKl0A7VVXk91mQQtFPmZ5jxXJLRa7l+ETbUN0Gqs90/1xg7m1Nz
         WErbZJCF3pzu/6s0ubxF0iANnPjkz9NoCKf7EPGGVGDe7fc1LdHOYO6sZOgbxxa9b9x1
         mFbV4c9Cp26eFxs35XTIjAk/9MVsXNfNuHeclPoI0UCOr9Rxs5CgDyjzQ9Ko5nK+PKpj
         3c+JEGm5FtsBVnRPCMlhJH+Wc0yKYGFC8K9KhThjK9r08mmA6+HSZjGJ0aBO19opV/iG
         lSZw==
X-Forwarded-Encrypted: i=1; AL+hErH5dArjErUWNvlA50T5G5GDgsq9OoBpKGiKbAQUtbX6NtAdAAS7khtkSdcVpgGoDM18KdCwQac=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bnr0Vl0WkmiqanVfoniYLLDh2fgp+rI9lQq2H+eaMQoXzU0PU
	+LsA0Q4/pe1EXAy/hgJVyWbfwaBfm0KZYaVIp5EGWjYv2O5wv2TB3OgTRGsQ2gPNk/g=
X-Gm-Gg: AZFdTZdu4pV9C0C+41ksdXeqNnHbI7s7gr/v5f5M6sHqeWynk3rbdiVulyw9rYjCCzw
	W54Y9I5QJzDzykx1sudmrJVXKnqDivxthtW441sFyn8VZe0HejQdp100u1wmEuaYRap+q8iOK+0
	LRj+HH7TKpS4aAo8KWM7eAS+ZW2F8/04MpHC10Y8X9sgPd4PBWKjBxsU74nPCgHyGYOkEYh2SrT
	hvJnA+WeN/dyiM0ONpyQEVf/aOxh4nUJfhMkNilGkIyySR0HzRo4nFDUJreQ3WES0b39LaphPEp
	4vD+kfobJVLVxB3jmtLAiQJi61n87Bq0MCMX5hLbH9ggVgByqbxl///8JUC/PIuxrv/Kfdhpos2
	3AffegRr3vcWfAtYeYM8VN72jZdhgIFOniNYqE4yzpONYbtZyv0L1d6+qndkBCJrKZbfMRMLkep
	SP8EtgBhWKksw1LLPnBrCkAPeRQlEIrATIzc6rHIV9jDrelZPGVSUa/i1LuTuJHptab+m5G/NPz
	u33+z/UTF+Tbpc4tsdW8GaXZRZTuoNKLmb+GdMSHrn8jnhRRTNR8mfdaQ0HSkuZnjnnEkJZf2Wv
	nfKCM8CadjP/p/1ZC5o=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr2323035f8f.45.1796374115185;
        Fri, 04 Dec 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4292008f8f.44.2026.12.04.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:11 +0300
Subject: [PATCH v4 7/9] KVM: arm64: nv: Don't deliver a pending SError to
 the wrong guest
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
Message-Id: <20261204-double_exception_v4-v4-7-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

With nested virtualization, when we inject an SError that the guest
has masked, we set the VSE bit in ->hcr_el2 and the CPU delivers it once
the guest unmasks SErrors.  The problem is that the bit stays set when
we switch between L1 and L2, so an SError meant for L2 can be delivered
to L1, and the other way around.

When we switch, clear the VSE bit and set NESTED_SERROR_PENDING instead.

This matches what kvm_nested_sync_hwstate() does after every guest exit.
Then kvm_nested_flush_hwstate() injects the SError again and decides
where it should go in the new context.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/emulate-nested.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index ee71dfc4b861..d1446081fbbf 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2792,6 +2792,18 @@ static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 	return spsr;
 }
 
+/*
+ * HCR_EL2.VSE was set for the context we are leaving.  Store the SError
+ * instead, so that kvm_nested_flush_hwstate() routes it in the new context.
+ */
+static void kvm_nested_stash_serror(struct kvm_vcpu *vcpu)
+{
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE) {
+		*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
+	}
+}
+
 void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr, elr, esr;
@@ -2823,6 +2835,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_disable();
 	vcpu_set_flag(vcpu, IN_NESTED_ERET);
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	if (!esr_iss_is_eretax(esr))
 		elr = __vcpu_sys_reg(vcpu, ELR_EL2);
@@ -2909,6 +2922,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	__kvm_adjust_pc(vcpu);
 
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	kvm_inject_el2_exception(vcpu, esr_el2, type);
 

-- 
2.53.0

