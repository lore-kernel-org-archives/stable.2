Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374097;
	b=qfgaN3oIM/P+C+WGw2hclcEsUc4Pt3KjUIxBohdP/jg5LbxzTn+XyQ8G+ClFV5i4KQ6x
	 nMvPPqvJOZBlP9v7wezpVbrSKwtqWY/dVbDNknKXCxdGqBzfnpiy4bUO9cS7Wvkz6fEiz
	 jx9LnkBhkZ4KHiITxQkomlZx5JlGxAZo1AH4dxpP18ttdiW7C9ZESrmFXKhn1GEZzXsWd
	 uPALMUvV9vRsz4zMhlKk5muk4IaSWX0uyHYGUIc0YuDhY35Ke9/PlcMBuW5hcMP8r/uNA
	 sTiA4bnLPGewMJ9tGaSkxDfwtO1QUYm8Y66GNzKg5H8gkHS7QDLWcUV46u3m+K9wqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
	b=hdnjqwGbmvZ7N7MK+z9i5kktTZHgZpmkCURb0wtwbmJD4AzTYR1Tt4ILrDgFAkaef10u
	 WO9URGsDs+zj5SlcZqu/5OcwTRl53g2kISPUD12Y2Q6vYZVkzENZKA756m+PuF98hUS+j
	 eCsmgHRsACudxUhOKxU7PQ9f9FDXiwUoD6bj/k+onMkA7OpFdKg6YFljoWqFYeiDPpsdW
	 HOz9kClxvhMXqU/vSQ/ecVu8kp4RGhEiCLv5sm+Vf0b3RjjqLOQHXRJ0VdUvdaief0OVz
	 bXo43+7ktAfYvonVllcytZytwZPGzgEI174vtWlsI+SjTXGwFxY7Gd40k1GYGEFC6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BBYCZKXH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99955606A686
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99955606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BBYCZKXH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491846221ffso563757f8f.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374095; x=1796978895; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=BBYCZKXHGuQSmV7N5cY7UJmWoeoV0MI7K9Cd0juweEbFOwiA1nF9QDmr8GWoyqlaj1
         stR1FAVSYKc6dzv0xFFHCme4Z36OGFME1PXjbhiBWQ1SqvDHVxWN+lAWi9/PpyyVXroD
         1t8KIsh/5ZbCQSeejv9mWljLV/eDgOh13RfsadeRyo4pV1fUOVCPvCFEAZCm+984x6cN
         pyaE74fqvDIkIDuabBmd7fCqnFvKVE5b8JQbVTfUHwqr0McLbMwcdwAuRGlDOhpzCeQo
         gYklJ2/c0nnNvYEiXg6DDMIlirHULFxmDEK4ePNJRRwPdlkKrSpW8sQtloHDaW4meeqs
         MNDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374095; x=1796978895;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=GS/uZBukfuJtfsBdKO2ow9AEcVXpQgRV3a6LedV9q8ocx2wdVj4M2guxjgJI20OWBr
         X1v90aqZkvYu6djYXut21YN0Zh0jxN770ot5Sabtiv2cTPb9gU+BRWBKvQ9AlaUcuR0X
         I3tkftGErv7W7IcnXtXCaSIWPxHth7zGznTwLf5loOTr9STCrbzaFTfWWWLHfb6WTq1z
         PU64j8j3uCwSc4pX2g/tvzgs0JCr9WvsY1DamI1DU7nUpQZynU5BhRuySZMFrKKjVPuf
         X0/SSIlMCj5lvP98NX1gj+yaPfNhRLmdV8NRPMcq4y8AlL90UFtGUtrTahErzVyRKKx0
         SUTw==
X-Forwarded-Encrypted: i=1; AL+hErH6H8mFy+efJgOQx/3/IAHqis9sNzPpZmtC+TbmfJzfe+79+w7PfjnXrrBlqNvTFje2DBI+aTc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b4nnGX3ntBIKANj9RXE6xi+p0aT2VnF+pHtt9s1wW8LT9R8NS
	eg2NGfx3NoqGBK/T0N6RQfyV5NhalEZI93bYcFV++QzsbvNcLe9xovkUw1pJ35Jnrf0=
X-Gm-Gg: AZFdTZe48BEXIKa+kf3VV2xcLC0K7aU9G5b5Vo2mQc+3sFG4UmiXBBlEaA3h9OoKxPH
	GHe5zb1ySsFx+/ZiEYumifUdJxtDhb/1QMeYEGrOLVuyzN83mP44pNxRRRZK2ymNW/6WKnIkCVl
	su82/tDsjVqbUvDRWfFl+8l7eQ3QpO8cc2HaoQfQqk4eo20yMb3ZacyYftW/wacu/PYx4uy739d
	rENMPHnln4gi9PuaCEwRxMlbOB41QDPlvYOCco/Xmw3T8wzch5qGKL4mNDZ8PtWRe9Zug/DGbmq
	EmfSZqAhu+A9mkyCjWSqFohH6gDQoRwMzYxfgg5H+BbQzPKOB1KyhlATRdIsPs06KoeFYrZqlZu
	GIZYM/odkUHIng2wSwDo1D/wgzrfk/mTdHqywHoGZ74Gosa570mDbWda+TQwkf6kxeZABgr4xO6
	VPk6xN/oCnE6vbnOwUd5GwSoW5w5lZfVL3wcSBwTbbVdCFYQ2PInX51idAv1uR1/ztQzZHZtwX2
	/KRycx9oZphQQn+x2jdolw29OUaDhlQmTJGCpoDf8FHoCY8ikAc7sWCF1S8U+en9mjnZHPdl2L8
	L8cWww9NOmMjypTEyMY=
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4d1dcb0ce87mr2644412f8f.0.1796374094905;
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm4003744f8f.0.2026.12.04.00.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Fri, 04 Dec 2026 11:48:04 +0300
Message-Id: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBQFryJ/3UCSStVepRRJ4rOmlCj5KoJ49
 ybt1uU85s1OjOjBdC92ilg9+zEkKC8FucGEF4TvEpOW+qa0vIpuXOwHLTaHaU5yu5bC1nUDWfW
 qUYrSc4ro/farPp5/5sW+4eacyoY1DGGjCW7I02k0KXQcX8vrhkSiAAAA
X-Change-ID: 20261203-double_exception_v4-b889e07f1911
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

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

Changes in v4:
  Remove a pointless comment from patch 3.
  Add Steffen's R-b tag to patches, 3 and 4.
  Fix a Sashiko bug in the selftest.

Changes in v3:
  PATCH 1: KVM: arm64: nv: Use a vcpu request to reprogram the PMU
  This is a new patch.  Sashiko found a sleeping in atomic bug.  Move
  kvm_pmu_nested_transition() to a vCPU request to fix this as Oliver
  Upton suggested.

  PATCH 3: KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
  Do this in kvm_reset_vcpu_core() which is the shared helper with s390
  as Suzuki Poulose suggested.

  PATCH 6: KVM: arm64: nv: Replace a pending SError when injecting a new one
  Improve the commit message as Oliver requested

Changes in v2:
  Added 7 new bug fixes and a selftest.
- Link to v2: https://lore.kernel.org/all/20261125-double_exception-v2-0-224689d8a764@pereq.eu/

Included in v1:
  [PATCH v2 7/8] KVM: arm64: nv: Re-inject a stored SError after the exit is handled
- Link to v1: https://patch.msgid.link/20261123-double_exception-v1-1-cd82b59a232d@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (9):
      KVM: arm64: nv: Use a vcpu request to reprogram the PMU
      KVM: arm64: Drop an incomplete MMIO access when resetting a vcpu
      KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
      KVM: arm64: Discard a pending SError when resetting a vcpu
      KVM: arm64: nv: Discard nested SError in kvm_reset_vcpu()
      KVM: arm64: nv: Replace a pending SError when injecting a new one
      KVM: arm64: nv: Don't deliver a pending SError to the wrong guest
      KVM: arm64: nv: Re-inject a stored SError after the exit is handled
      KVM: arm64: selftests: Test that a vcpu reset clears the vcpu's state

 arch/arm64/include/asm/kvm_emulate.h           |   8 +
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 211 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261203-double_exception_v4-b889e07f1911

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

