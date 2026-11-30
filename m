Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028518;
	b=0UPiT5GT9WKz7s7QTyJxsPG+kkPZrfh78SuarDRX3HbE9sP6vwqjexoNVgoGB1746ZeO
	 WRmzoXTptR8wZz1U6PtiyW8ts7S3AquajvnTfHfj6J5ZFPbqxEAqLxLusJZ5DA98kMOTn
	 LbImoqjL0K5RG8O10hhEUd1tvOC+/Cb2wRtuV5D4G5eUAe1iDMYZtOjgTME98FEVx5EZA
	 d9B4yZ0oQ28DRxljj9AULgLfUBNADN/szoxE/KcfQ8BbSDrHg4ejVmXDJoj/qDPj0g8Ua
	 QPQeD1wL4G1y0sXvbSV8uTVUKs97V5wbDrTI6FGGVJwwAFAz2aGz94YpLfZ+8ofsWcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
	b=WgaWtYZFFOhh9j/MXK+o9/SnNYtI5pXKcFpjEj8MWnEDKLcpbKeCaEfSxTQWSUdNLmnc
	 tJtVKBDqxmLQ+4iH+sOVi3qJh550k3GnvS6hFUibaGjLGtyVBs0lxeW9VMvi47zMlE1Uf
	 /4l+I6M0Fd8B8jhVGvJD07FaFg6IjlbdTI+lcIT+zbhsaJaSOAYqOTZtkP1AU18+pd4Lw
	 9ycr2mZX2ogJtzfxNum0V3W7S6sg/2ZNwZEsZNfhVOyOofXgxWCetPIM+KyOsG43Oibx1
	 dYHyMt24HueHlQfMcXCiTXt5T+sMAgkEQbeFhBKfRSXz9zTdsHCVjcesM/+7SHZGamg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxsLTe79;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E3B606A32F
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E3B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UxsLTe79
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso97480375e9.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028515; x=1796633315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=UxsLTe79QAi4QyY5u2eSr/+K/kRh1UR30dLRAYouxRq/BEcV8cUex8loAVcYsz6V13
         hsL9ZKOUUKbPrJhfLD+G8BrRJz0nWk9E5LzHQ/bJtnSCsOfl35ivKNEnbcSs5/6OIKI/
         ZmLNpyfU8qO7oaPXxBdasuqIRgz+wLQNREeHMdFTHB2v1twR8RJUVXebsXs4Y8NJukI4
         OOkZHC+c7TpYP4Ra7S8zUFaRU6Oh7WOOtQjcnPVg+GV0pB68uQqlM05LYMthxIgDTF45
         9tYB+BeFXIMllL1wVSjINHrz60Jwo9N2VXzDpRgY6SmA+h06N8ODQBwpdMocolyjtsLg
         NdKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028515; x=1796633315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oTw5eAML/PwDlr2LqrD/N8nTDqXGUoqFZ7/eCSUrPw0=;
        b=q2U+h5t26YQ5peSTdhKZxpU2yi+R6M9MA6xJTeG0oEI5rEpTpQTXaHDNLcqZNMymuf
         JchKNz3jpBayU/2zfnlzYKMINwjYpkBx5xq2y4Wiv3gXGJfgC518SVHb7mSlE/392DPe
         Q3GcBYpFkwlxqtBQcarKskvFY1tVLVxsk2x2AkhqJSuP9pUhXt22sRSS6jGr9mklYsB+
         vzg0qdEPdveD3ZttAUdooqkhCfh3zeQxB0OxrNgGS0r8Sp1+2u7tiCufBsK71yUld6Uq
         Yg1jBVI0/2hyQLj64w8FkODgCZu9Ut2JtBuBrNcOQ8p0+DzrNuVGu8YCQ1kQ0HQ+lgGJ
         DR0w==
X-Forwarded-Encrypted: i=1; AL+hErFBgkjkmujrv2OgXnH7+EeiTBJO7swNPcbnQr3Mn5kryomt/NJuIVkMtxwpWaIsLJ0xgXKZYA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K5a6eCYnVYVWwRfiwfAfqTIe7m06Bfh9SrarfvGib6An2ayQI
	yKMv32lTIhYkJOXYsPxaLx9Xei0q1pS+wM/kfg77zdzO9XCj2cEp5iqWgqKf1Vt1fTc=
X-Gm-Gg: AZFdTZc+LZB7LeeSDxD1/4djXrGiZFC0tg5ixfGqviM77AQNsiE/b9d68nPqqMSQ/UH
	0CwfAj2HfW3T0Cj9KMi+LA0DPlDZppEd9D91qocvx7X6q58B0FWNE+rVBsTpDntQKFAkEZ6+Y4W
	LJJKEs/2Y1b6qfVa35/Pur4sKxmFyBOGvnX+pxlKKztTBIWySPjwk59bit+d+2T81RtiRi2Yg+X
	v2Dh8AEjXlr6H4UOmmvvcSpjUEN/JcZ+aBwnMDyyjPkkrqyDLr1hrYThEvYeXkvf459aGjnVj5t
	zPxoXlFYScnPy+YUNISYwsYiTT4dIkcdTGNB0MEiNE/MB3JJpxSHCqffaL783XDwlxD+jc7Zh1j
	c1UgmT7lYgJLapPbZN3VhDPbmucenZXJd32Vx6QkTWzcNT+eQWPosnfrcLTje8xJJCaHySMWLhV
	v1NF/I1/3iFDCaFhUbDyjAEFIH4wpfVMsdQH1ehrfJ4cZYHQaKQ5yYjbT2T8ku0fa4kWJRmPutw
	iCigna1KpPWRe1+dGkoMN+UPDcXyOxS0nhRqE5TZTkkrkjFKFmj5gEnbqNk9edaqjOvVYg2T5WF
	c04OW7nFA3NRRgb6jgQ=
X-Received: by 2002:a05:600d:4:b0:4bb:8898:a591 with SMTP id 5b1f17b1804b1-4bb8898a596mr598027515e9.15.1796028515134;
        Mon, 30 Nov 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm746281595e9.9.2026.11.30.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:16 +0300
Subject: [PATCH v3 4/9] KVM: arm64: Discard a pending SError when resetting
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
Message-Id: <20261130-double_exception_v3-v3-4-864856664b26@pereq.eu>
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

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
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

