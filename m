Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374103;
	b=LqOA7Ggda6clFx69yY6fge0zA4d7WHEv5zFdCBIq20KLJ1B02hbGam+03hU3gsQoeam5
	 0ZobQWCBRbf+T1b4MIi0amJw1HfV2j5yglSM1JgcXEzEJZLrnoGFxL/oXHMweM8xJ0N1I
	 aV/ulJu4MtoNFryA/zpK+46vQq/ldq6StJ/33d2+2sVr69GwmZ5ZbzY1F3KY9N266WD+A
	 CLvn0FlRFOURlekzp2/Vk+8v273fLyAumksaUNbKk5+qMYyqbETT4SUHeJPbCmU1Da4AQ
	 FJmyuBJ4YHfMqBP7haOjce2DoruAZOhdNYAnWWkX3oYbjUxPNZs4LfHafpKBXVwfsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
	b=fL22ILvEKo8N1eUbZRp6Obth+dzH/Ifc3a7vMDpGK+L+z/ZK7HBA4FcSsMmu8xlmyBQr
	 ngcTkyuVKNvEj7cn/QRSXXGFKVAua3T3ZdBdBCbCe2laSYHZAAJbsw7Px5eiZ1EZRYQRa
	 BPG1K1JCJlu5C3rWl79PerVT5bfWw0aWa0i7JFIeK3M37+lSDDGIlu+DqxCBSuEc9ldoL
	 70xycdYCl6sYsISNfwxZoRosYRq7XdUn89y48DMXmVNt72EEtzhMfsivRNObYyHsomVAn
	 f0hwDzfZn+UHvXV943P0x9oVnozDDXO194cKmGl4/sVDn8ZgiGivsy/Z26dVFoehwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F345F606A68E
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F345F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e3b22e971so323491f8f.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374101; x=1796978901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=MBjua2TbZ0HpLFIHMfUQOVMFqu6yoSZ37C6RiAz0kzd0THwID9rXJs9mcsnsJuq/1E
         +olh4/F7KHE57667NqaEZK2Yadsyfe87AFP1py7e/uuIpzJyHXV9+4LTOYoArLWoHapS
         /YSyyInWJZ2prYgmu0OJkGyUPscQWxdMo0xgNsWabfbZFMoSR20h+qWSBj9qMF+rUyx2
         DwNwgRPztW5ilSGMhYxzGm+r2V9p8SXITiz46L0dDLpcKk1UJdpU9oRT+5JOJtSMGCrB
         MczhZ5nfdR77leUy8odkwKbUzI7vxdizaI3qjbFYjgxp9026G+PElT8YeiZCF6lIg4GR
         GkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374101; x=1796978901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=hcLWR9gCxlHi2Or4hAvHLDQPSocN4B7yru7Ef4PdK6lH35emL/9AKeP6AG75nnCbn8
         vPYekxU0mxvPsxgST6D1VYCA3zwx7OOHWh9X9X9IuNceRvDqoYLbEK2ZVbhg/HM5tc5Q
         19IBIzJbGNcQelx31xE0PwN1Vp3aQ+5XQd7+cycjIQeFKvzTnTKgK2mdbJe4kDcmySEW
         7au7yO2MS52prLY6K71qqhAiNpF6T5jGmNfYvDEUWS5ofolUh5wAzDVOQPU5CbBFvv7/
         CDnz1MH2P+EPpeYJ1T9yHl/otR0Qz/4yX5/iyU0ZA50hI6vTMOSEjtIHE6BXQQFZUI5M
         wexg==
X-Forwarded-Encrypted: i=1; AL+hErHNBdMrPK3vBh6zf6vTrB25PtI+pBBQVl9OuKBwlz3YK4ELfwDlDinGrusTlveITlTmmfAX3Lo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m6QO5eDzD1BJxGqNOCgtZy0I4gft13YbjzpsQJLqCxXAeXxY2
	3yMLxJAJCHNkZAOaJDv08n8QfNC2thIro/8NHJx6PlNb1HOw7VcradT+5L+Qnud/LWk=
X-Gm-Gg: AZFdTZfkrSkUN3BQnWzx09hBx7QpZqvGi+vE9+H/G1RelIGFAVDJ9MWmdkbvhcLvnEn
	pc9iyqvZy95WvH259yIkbielyScakHVzz0vpxGfKLX+Gzeb6LV/GkQYyqED55u0JE24xc1yhzHG
	5NpR7IB4Yvu9hO7XXnHT8oZs4yA4MIczMuX/6RIEmJzP7gSnIiJoyPo0BpVVCtA7OJEVjizhR7m
	VW0cmx3Y5XSslJwPEmfOsVz+eTtHs0B7fjpBQYUFA/firk6Xyj8iqMiZ3+tinW6B8rn0U4xVjgX
	2Q9HX7iT+mcEKnZEhtSsG4ACF2k8vQmybTzYGcCGkjwuCWaQR3sYt1cd/k1oKDzP5N1v+bllVaJ
	dpbGA+6BIkCQNsqzzzyPYUj2UeyfyLtOx30gDmyrM/bW8Y1+TxvEQVAAQZw+U4qyJjC7PWeTQK+
	/+5BGhJ5atQ/meTs6PFOnRGO09WTpN9AFli3mY5r5cVpOhasd2XaJU45l5nmL3yghHoTjY4CgOv
	sISQebtq8Lf/ql2a/Q7MijaUIST0v2jo2K6You5SzNoYkVoj077tU8RJgKPlN7SM44K1BHAVMd2
	DrZN0Z9rOvojYdWjxTI=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2827944f8f.14.1796374100816;
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3923941f8f.32.2026.12.04.00.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:06 +0300
Subject: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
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
Message-Id: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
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

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

