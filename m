Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374109;
	b=het/ki8sAigsaK8fvS9C+oekL9byRlJSHzR0IC0QvPSJsrePIYV2nzharFWBKwdqQ+yI
	 EU45gspP7Btts5YPkne+DcjJx6vcfxgkIPqER/HsrSZ2NUoKrWgliVk1x/Ed7tBeIPUlX
	 UlZrjAOqW6KoogmPP92qKfJdG8Q6PTMyT1ee9cZhBq8ViXA9bOx21tCuJzyVfBC/PGjsE
	 P74lRaH6SgOGocH5CAOCpI/SqOtr2IYPoQd5EHhE7czr89tZ9VKVPD4XZLHgqtiibgrYI
	 323AxqqB0WFQBKNY/gx3DKGwUq8ufvHyHm7v3o4C6zzBVLgqSqHaOu5s8OkHK94EKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
	b=rBsqBv+YaR4KwB1ExwI2Zg8zuY/7A3mJSLRpmPiofPsmc/ZKOtoOy7SP5Uf0uIpjc5Px
	 UA8NgbMsXEEqTSEC4PbrvJy78dbBWspaLXVE/KUkW1IPB7sVGRafAhCM5BPgBmSyRDcjd
	 rHgNOZyRPdsxv35PNPFkUI9B+SbZghl1asi40upjujWT5DuBE4ht8kDWE3F4pqGeAPBix
	 3NV2XLLENHBhhi7SL4pnl0UnqLejmyIyL7XE1Nz4hwoetA/sNyXDPsdMnk2+UZwsABI0D
	 lmWftn4lMtvr8IZxRZFj2wmSMsGwB5jwkhKonrddUSf5IexxlBt2GTY/4GkVoi3iL6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="MnS/+5p6";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001B0606A69B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001B0606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MnS/+5p6
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so595467f8f.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374106; x=1796978906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=MnS/+5p6eVHgTLvOsuYSS29DEVKeXqLo1uqCM4Hc1UZUwgqum0uUAfmJgWhczbUSaL
         +tYQx7060VpIEn6VHoPlhkgi+rFLsEuUelAyn9jfYwXDJXYcZgjTrmkGVGOBmr1XPRC4
         As0Eq9+8uw3RGpRM5gsFgjPrb8c/OYXh7OLue4+UQGNA+2cpfpkHn3DaOx1lt6ovZaQB
         yqQ3GPho7QRi7AuKzYkOZKLOGt6Qg9cOKj5L7yKe2yMz5CClR9d+1qz3JYfzk0FIPNou
         WB3yske5EY/guYy6OczxxUJjvVzEcBLSs1VCVVYFIgnqSYPQEyV/Yxt8mD6ZTuGrgDvN
         ckcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374106; x=1796978906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=09rYwrNmih0OPdjHsjjSBjF9CxA7F/Cvv2wuewIDjcn6kAUYAsB18ho1bwS6IbkWhE
         hbVNxPtRvAS+witl/YDLSYLjJ7SbI3pVeB4MSfb8emaFC3D/CGXXkHfjApbS2Iiu+96+
         Hv5FXKYlaIdE3QzTCjb1kfCfCArZDdwG9RdWLOIqhjWn4LYEiM37JSkfU0tx9KrzzB8E
         X4YfnPSmkD/xQO6Mwul6x2onimSUefsGhFqjgYnSj0g4h8NH/Cza01Q4+lBVxUGCViAk
         CeuuFG3Whbu4+IZl8U1+7Vca2Yn9BMSQMBMEBtGib55/pO+VQxvyvTE+HH/bxYCIzCiQ
         Ssaw==
X-Forwarded-Encrypted: i=1; AL+hErFd9Gk+h0KycFKUV0xbD8gDsSTUlgOrU/JmVMJlkXA2AofABy5qS671pxaUidUWR+OwjJBk57I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lDcH9w/LghQshd6LLsNX8YzTHoSeS4stoT7YMK9iYbCkJW5tj
	9KiTrGeZ0Pz2lNfIaNB8kizPkKLPXb2yLzIm+SO05bde2v9zxxgNNUhs1ar7B4nGH8Q=
X-Gm-Gg: AZFdTZdPOYfE1Llzf2SgqBodr61v7nhzrzyRNb24ObSzLoqsBIH0qH1YKGhK7INcLG5
	9gQMKIXhcdP4/KujOJWhdnu5nQGqkO6lca5yuEuicz0myOxDlxwDMnXg9yjO2jEcCYchc5fzzN6
	u838EaLXx2xdF6Dl9yvLnum/3CEgqsv0cSoLtnQ4G0zjiOpqinStua4ZgeLvUSI5IfwegKwsGIm
	XhH6A7dzaGR+Dv5j63ggXr/9uiFZTfBNM1k/F9Z3QIhg/rPhfyzupExPEt9X6Xx4m6IXCxgUJa3
	3MAR1mB/EDvsT5CBFnHGFKXWdBc7i91P0+Wt3ijPGfUIb1WrtxDcOo7MdYIdFMrCP8ApyJM9dKQ
	4YgBkb1M/n4WJRrcZ5cMP9AozVwISKxD9QbnspvARbUl1qRsjXMeZNUFjvB3NbaMhdAz+w+SvDT
	4X0uvZvBNPpDHhkafivuzGuxJgqOIzqfISlcLLnGDiI5KYwbXL0A4zc4pQole32uHY6rOjIaDZc
	q7B6Aaggp7CD6WpMPUB7liCTro9N6msg1VO2fDVr0r+Sx2OJTaTTk/KDCWKtnQNwSjPmWO2qL+L
	mJKaoUWJA65DeKp/NWA=
X-Received: by 2002:a05:6000:4312:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4d1eb4f8c10mr2570871f8f.37.1796374106526;
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm3826655f8f.34.2026.12.04.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:08 +0300
Subject: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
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
Message-Id: <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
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
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0

