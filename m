Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415334;
	b=0CvKA9XzVi+q0sCdhHaiztMa1DZ0d5LtMxQxKTKsUWAWQaJ7SEvzU8UaGzQ5e+A/yUiU
	 Qpj4C7gC/LBUEUGbo749EVMjNugmtoyizX6Rlwu3LmrwPh0knbYN6YOBxl20sUrp57JhL
	 e0OrlUx5wkqvEwdSxUQeo5g4Fmm14gK6LCRmNs0NBugQhUzgM05XXJTRF8AIwBVmHS0pg
	 Ed/8KKRmBcNjxyWxd1tlkvA73MZH1TOg4bYJ/HWmKN3MdS90gAYGkfZhqrqSRSKy4CBlp
	 4VoTLB+oZcQg5hy8282NneXFuKlQH0oFQRE8Nx4CvyJGm5kpeovbymkjBvZeVCNibEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
	b=DiV6cQza896VeQzS031c9ur9sAENxklEFm1JlHNlBj2OutMhRFkLbtexSpM0Z7WMq8Mf
	 EO9xp0SRSOafKl4be9EnZORio78dVs31ois7a9q7yXiUS0VZb2LWGpcIyUlt6/MevdS6v
	 fX2kdzwfuk0ufUmNaLgZ2oQh9rtAiTkepgGIpLo18HOS+sIuX50jXuHapCvYPTc1wCRsm
	 dA4VBLKR2kBxF8r7M1I1SCqmQ90FwOYz8eCV1Vapd5zNM+qpcPAiwiTym2brTBEt8uRJI
	 /99J6/hF9eLmc3zZqLLDeeThpnL0aC+VibSM/G5+YyZNjF2dtDX3mXBrjVqn9jjXH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MEyorj0l;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55F1606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MEyorj0l
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso325269866b.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415332; x=1798020132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
        b=MEyorj0lKpf+xxipaFxUfVJjrFtdU1bcfwNqtKodhDZ8Zg1Bm7LiR2nKaZrRLTMNWp
         tB6nmOXzMaUXUps9ixxc0lBxhwr9EdbjL7xt3HKgnq1lQycjIFgknB4bNy9h7XmTxWpj
         igCqDWgiibf23PbLXWopWA2ixHEcY98jBa3E9yhpJPK1fOhg6uYM05FdPZ4pInOrWnEX
         VYOjuQOiRlhSABpto4P3ZwpUk1iPoP5lDWwaqbcRyCRTn2PNFWDnt4jQdERASec2UbL7
         qIBkMjtxyGkdRqTopZq4ulVm1fiG6RiGyI49JL57IdNMIrz7aIrl8P4L1FgkBuMq0fOn
         AL9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415332; x=1798020132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
        b=zw4DpZgZYFLVqEB1KenJ4wKHzXOkp5txBzZM+9Fea7lGwMVJbmojGZDDpTOV1RcRtn
         S4AYOAyBrdkFMeW2ffvC64SuQYVaabCbS4xu7C+Na0IfgaqdaXzALajGSGLgHMnCY1cV
         xi2+z8Bj4aDGbfhEbAt7lHK6S7r8WBXOwh/XndGTTokPreO4Dvl8YuqFbNdqFxA7I1TN
         dT8LNJWZZLjX4+jnnc5vz9/mRCFtSFrW8Jfn+eC/O2pyM3Om0WhiY9sYGYTCicnuczSk
         YuC4XrmTtS1fuIi5+jmGJeocOcp7y5iXRdSFPbG9o5dqnAyqq7QlTewOlFX2d+babje+
         qMBw==
X-Forwarded-Encrypted: i=1; AL+hErHrtfhWko+Y8t7JiBJMca+0+WuvxoptXpuNM8AvslD1g8vYPivdTnHGqDJnvlcuKLgg5oTY97k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFinLiXyCH+gFnlAAu1hzcM5ABOdlsyCZWbpJmHGNJjhssQj1iM
	T7jL0ZQ2fecmbuboD+GHJrCDfdfsR8QgEPazSitg3K1hXYfIycK0G7LE1Vp04V2pCuM=
X-Gm-Gg: AZFdTZfDdcuILP3DbUGweEKiYnewjRaMuGJKKt4zJpCZbWVNYHHCUF1spbP4qaI2QCa
	2j4fM3lBB4iKAIyhdjnrL74Ues/9Eo0ZZNGLywAPgNWzejombWo/+fVoR7mwO81oTruhxzPB5oJ
	pv/chu6mak22wL7RnEVGlfe5qL2LvL2JP4d8jtQRdMrk//GI603BR86MnC42UFJmZfMOucDQolA
	NjJZfvHHLFmOm1RSeIHMZkL+B8bvAvry4c7SYJkq5MDScmBzMO2l+hBYaqRIiuWGn67y92BZVHw
	dk6k6O1GnnH5s4NKud0drwTayxSCsYh8LuEOZ5/NZzFQjBOXJbZSPjeh4TLtKiFfcdKNfjntVQx
	i2R6c8jEuHhPjs4qO7Vrd2VLFfpkndp0YOW3kL/e9bZmzBKiEMlktECydz77NzHMfb6vlTP25Q3
	/Ud3CkjZZ4VzOY0LVNfUL0a5ZUTZLCFcx6BQ0Okq2Ie2mirFNZpQZXwuOm9eu/GHT5hSKRaFmIJ
	pPMqFWVO48UWPbtxNY+yHgZdVwW+taCfN7LfgNiZkh3utDg5sOhZa+TJ6AGBiltl7JlmAb3IJ+I
	xdoXzfQZiK1yNKgY6UOTRXctaGxEZGsO8yGVqnfDFX8=
X-Received: by 2002:a17:907:d16:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c5675031fb8mr134823766b.16.1797415327260;
        Wed, 16 Dec 2026 02:02:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm5347895f8f.44.2026.12.16.02.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:06 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:28 +0300
Subject: [PATCH v2 2/4] KVM: arm64: vgic-v2: Check VGIC model in
 __vgic_v2_perform_cpuif_access()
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
Message-Id: <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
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

The v3 version of this function, __vgic_v3_perform_cpuif_access(), tests
the vgic_model so this v2 function should test it as well.  After my
previous commit this test should never fail, however, it doesn't hurt to
check.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: The patch is the same, but now the bug is fixed in patch 1 so the
    commit message is much shorter.  This patch doesn't fix a run time
    bug any more, it's just hardening.
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index f0605836821e..fe931c6b8817 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -42,6 +42,9 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 	void __iomem *addr;
 	int rd;
 
+	if (vgic->vgic_model != KVM_DEV_TYPE_ARM_VGIC_V2)
+		return 0;
+
 	/* Build the full address */
 	fault_ipa  = kvm_vcpu_get_fault_ipa(vcpu);
 	fault_ipa |= FAR_TO_FIPA_OFFSET(kvm_vcpu_get_hfar(vcpu));

-- 
2.53.0

