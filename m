Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028515;
	b=jcuk5P+inUV26rt0YKBYPtBKqWwRr025IsuxzD/EErOHvFJrMEvXJYSEqfGPLKjP9UcL
	 7qyXeGv3W7pvKetd9vvXmP3Ml1lOwTpw2JAN01aR+hUKxOydctDeGlZgIUNuAX+C5ntnm
	 veFAA7aiNKQpBd67ajysxH5VGdD+7kd/BSi0eq30bc6P+XOoGD/Yuo268hdhvMN3M1FQG
	 sAwBuvL4DyN2UVJy6piuvlKIsuHL2/6O+3q31ab6ayCxZIxs76r3Gp2qJEl2EiqcwHy9t
	 juGOqYBmEsjSj0949eWn9rJ1oPNBuHCnZYI9qDmu9v4Whidn18D1gwJfzC5ftqVj1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
	b=LlDV4Q2X8QIxm7pzFmKRer8jchtwBqUTsCNYYXDzEp1Vc8ZZgcO7XTihS8QGzaQaz57h
	 M1/+rVA1V+4sQjjslxDhFvr2dYhXd4aibKvc03wYpG+PayprMuk9wr83GO6vLnCQ26My9
	 IaHmM8O+ghtYxwm2zP2xYwOt967HUW5ZJjeNzz9nktCbumwuejbx4RJTGj8YBYl97j1Ph
	 XTXLDxt5G7tcNoz0wWBl/CZTEcMDW6W4mWMKdih/2t9s9KX2mlu5JD9B1krkJ00cXJzOj
	 y3frHx0c+l58SglLiGqSpjdXhjd1299j3vRiCDzYZZj0/hvuOqNbUrrmBXTrubtOgTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D424606A68F
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D424606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso101440275e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028509; x=1796633309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=GtMxqxEEvZ7EhQxHIq/NB0xF+NaE/xr9nKnsFVeDsDB7j8EqyeNLyI3Qg87QyjP1wl
         fySt7FME8JfeUu1CJwfCVT20CW+JfwqQmESKsCiS2n0aW6PrkFldf01M94u9ZXLFVPZl
         QEhYNBg0o3BImD0OhBU+o5TTjwNErz1ZMxAERes0lz5oUO0+f8xBmh4ouZy1tWaAw3BC
         oO2tFsfAfDsE4glHjvoj0+1vHtiY2WCEU+5jNCnS1q2uXSYJ86qeayAOx5XIq8oIkvxb
         1UEjZxV3nwIkT4Jo269DKl9PeKIVI4LzjX68NnMche5iJ4KeKjnEWJ/r/jc3rM7LbUui
         bbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028509; x=1796633309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=PBj1YpY1/eINzkUEK/TEYczD/3S4I8dB9nG+EmR268dTU+XK/GNOqHz2uL2pdulqKx
         YwT2CuLL8WUYXtPSyMYcjJIlP5UCN9rS7yHkfQQ9BdCubC1vWqoi/HmGKJ+LRlri1Uk2
         G59CJrAsIKqohIAfK3F3wO4/zUByGyYZRPAhdMSSSiXTOjDnhIWr6OQxLNrdZ35Ies+v
         HQGX0xfhgxI4tVt9wi3RybZykmFgTJ4/I07c5cy2f25xa0rUGiaZexeNHobJrrx3GsmL
         EwFXtnxMe/yTMGmgRE/oGydzWPVY4oRbRpNUgxOmy50/r9pTjOUoDKe81XzfaPTZyHJE
         bS6A==
X-Forwarded-Encrypted: i=1; AL+hErGZspoXnx5p79qM337CdWVlk7kV/Ovqj6xxm9nGVTcOznWX3+6hZ3bRmVXCS19g+WaoaxsgVjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FA66bSQLrplJBSxQLBGHRo83jW6uVLXvueBqNlLA3m4AeCRmQ
	YggYqxPDDuvczsuycZZwQR85d1rVAddRdogPwLhYmG2K8kr03cU0L5CNdiX7EsIx6Fw=
X-Gm-Gg: AZFdTZdpW0U+dSCNsBADqDYgwBPSTTs9rDCekTyKHW4P0wwqEP/r1rokbfJM56UUpZC
	aLrljNDXx8yZ82MD1uoldU91aViMUt1oLL9VzTnG6gDyKpFRUIGDktbg/x2sOgW/Lhr2PDHgPVz
	aT9rFUZcJaYm6C7CqTiFAvecjQOXiGVbSIr0XwVgcQJI8NMRzldy3RNrPBdoMXodIQLjgFEbrfS
	J10j/Pwuj1oHrwR4JbWykfMHfjcylQ/+13zIPEHBI5GfHxrLgsChXHd+8isFbMr0ebPjnpFE47J
	I7PGNaMjr93CrXhpzvNWP8OsUVU+j8Jp71yfZup8S/Pa4ZsL5BrlLQHs6VuVdD5XG8gJ6n3Gibc
	wxJbwuXn04sUhtW7RpDwkMuyoDny166/TDmbeLn54BwIGPzn4gWVLvpp7u5P1S54KsUqcXEQAYX
	ldg4nMC1rjpWwVFru6AAFx5QQIznbYDAyi4VF918TN6+MrVgjL8oRgOVeQfb3VuvTfrL1vyd5vg
	Hb+lBes4PmZ4FKerYkwAjNbVWsZou6BuP0YVZVoBemoMEQ2/FF6J4gVQzcQLMmvNnIhZxwUD9cV
	YiX3fWOjvHul9NKGIN0=
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr677721945e9.25.1796028509513;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm518663165e9.1.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:14 +0300
Subject: [PATCH v3 2/9] KVM: arm64: Drop an incomplete MMIO access when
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
Message-Id: <20261130-double_exception_v3-v3-2-864856664b26@pereq.eu>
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

