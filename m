Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028523;
	b=vvs76fTWtoUwMvD+0wUi2EaKlnlqs9QefjCPA8Tw5Dc9S3Z7nA3YECn/QXJzxNoQRGVC
	 IJBnjVi4h3uGkfjwZ6Oq8akAqxiX2kx3bfDL5icDcYr11Sqfs8yJeQyyopVFbD5qMYmgw
	 DkL8pAlwGerYco3ad9wv8j0GoRpNsQMJZ/8zEgwtn1Z4MVh6Jzhd8fl0/clsPb3V3m7Y0
	 jDbVs9yq+TduuvSNi2Ha/An/7kyDvyJzf5/0B6sgioNXA36WyxwN+Ec5I+DSKPfRMNoGY
	 qFLnZj2LJZvNOBF68eylA9wiNFlZQmR0bFI3AXM/tiNF0to8odmOg71isnXNHAinkfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
	b=xfp+SeYOiklK+qGL57qnOgu1XCvbsSkez7whRo5K2yRhO5lKisnEUv1cq1+GPIQuqRS9
	 J9AwUHbb8KIzTm1m7rtntBT5NnsHtCknCMzmosgshIfyRfcmZ/yphdx3vHXrl/m8Kl2uB
	 yuo8KtLC3lIFieF4zJ4q0wBVev4IDl74XyYaVzJUyR0vrJ7N1CHACzSIwxmiz3zZFqqXU
	 xCnGH8MPsYlOEt0YoqKKGflX86UoUKXu9li2qhTEOCFJaanuqR0rNVDopZtqPH/XSd/YJ
	 7diH0oLNge+2pUZlozBQVxiAnRWIAD7SS2Cy4xfWM6QiGS/xBJjDHpb3W2UdodsigoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83DF606A69A
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83DF606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8567422f8f.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028518; x=1796633318; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=atnFxtezWmgHF5mEGEAcOlYF2FwDjqaGUG8KKy2aoME/pwgngKXZpVzCu7sokKlhRT
         Sh8P5p081826CZbEmx4aD2v45C29PLpAr8FSbklo7BXWiOYh36uB5kT9+be/AlsOKOuV
         NBOI0QcLvi2JwFfUFLiqn4q+FTBuOaBFbqtOEz37w2epFLV9/HMpRjt7TsE8UpQH/Lra
         yNLFa1XnHk/PzVy8LoDYMTtUYhN2jt54+gx84+XS/HRid+BP9fIq6N45QaxWEt7+A6ZD
         NPLiyewqXZggwUUfF8MXsPmTuNDsGSY5EzpheqZUqEWDuwlCgqsGKTw9isNGYpQl6i6f
         qqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=HJImayQgL0pOHNCR1mdIW2nXO5/nt4Av2DqW0b7lq5ZtNHSnBllHurqwNdagIYIqBB
         BVXOVUhR2MylQqjEARTxXwEkBezXzDG11N1y8sC6VGrrhBka8wr2ZYpLfqXqx3byfopc
         QLy6mrmyKzLVotFyh1OuVSupuqRY1l2yA+EQJ//2FzP/Np55QhHyA7XgGfuCgO7WOlks
         79zPZoCBXGB57hPLVN3bci+mX2Bvb+d/eB98wnbwS3icEsJxJFlqlMCmoZ4GM94tLpbp
         60NSSTW3zRJEZZTxeOt8aIG0e14zecaNxqAWQRkfJ1bMkG2HIb3jkzVtVmzx3ZXTLnbD
         caKw==
X-Forwarded-Encrypted: i=1; AL+hErHGvXe3oo/gWwYVsgbZejfBCcZQqVznORJSy8dXcBF52r8UKL0YH5McBGjtnPdf9Bn7sqMxwPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z89Ai9+Mjx0ZC4om+BPZx7++a2a9I1txmRuIBxtO0YKhKLJyADQ
	hw1D32Zmy5POJ++8YQhankaBoXdB1h5H/Av0HXVAGjDMyJrj+/LIpnVvSz/x/yeFRP0=
X-Gm-Gg: AZFdTZeFFe3QvI6GPRwfXwryfBBLSglMayv3zW+b/LqZ2fgGnzd1MPsSdJvjn+X0DIH
	Wmaav9aL33lkAA/nAaL03/ETLS70PJuCniff8ujjlVH/My3EvPCZ5sFiQY0FXO6UlRI3Qp0LsC+
	LAnXm2PNRoIZDu7kPrASO+W0+rKWpEz8VXyTUealVS8z5n8cHUIo4T0SGvyu50fbAFPJBt7kiWH
	QcrK9BgbbJuCPcjrD3/TfFAF9BH8MyVCA7fYx3S6skFaziXx7llTjIeGOSI461v4l2L60UkorAS
	hinulUHcD4T33aWjuluOFlWTziZhbEFyWLY3vp9hv2T9zQHTAB6QOdnMlDlHaclnnfkI4/gf0qa
	wlHzVUXlmC9f6HRmCvE7h2gZcMGqKlM8TFOW8cgVeVKSMZldhY13kWtonM1AiG7Hvku7bCQ2DYo
	uikB71+t8tcFj4lKja2oSqlyr7NNtBJYGjY2rTvw1TYO5wiYp9Q6UGrkPTmvTYAYfaYlksUpau0
	lm110d+e42/xdgHNyiwRrA4zh2eoz/1GrrHY56ACCY/fWWucGVUvUUIHFV5SZ4TsfmKWHRBlUeU
	uCnZjiylJtIt8CNoMoE0
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr20426362f8f.39.1796028518034;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm57666215f8f.23.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:17 +0300
Subject: [PATCH v3 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261130-double_exception_v3-v3-5-864856664b26@pereq.eu>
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

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

