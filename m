Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028506;
	b=CDCBqEUKZVP72k1YB0VT39wxMhpBjarDYiaXg2H8UWNZxJkdDminIv5bB4rlQe5AGyuj
	 7wyZtzylMHq8zcLwntsY+lBawx9a4vBoo0DPJoKsm6AtedECICJJh/+ERm745Zo17iLxm
	 toBNS3jCSr9dOVmhap/CjRgvAKGxK95K576P+ncdgvjBuxttoJIv2nMQ9hWgaXWTOMOa2
	 kU+alBGqJ1gIDjdP2JXaydKNAdVE6ur+sVOEy8Y45AqmbIVksotHPQuN2V53oLGRCyYxM
	 4rM6NfyLNgTtv9Sf+Y2dJPIZG0VpiovSsGmBafKqYSMQ0JAivazvSOOTLpIcteu6H4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
	b=UXGKEFnEMND8zkpmE8n20agU9nMV1G+WYOrKihMh6jnnfP9f43XNXB2IqgTRwX6+nDEK
	 TEuDwGnj1Kp0lq/8zUQl+sbQEc2em2gqTB7VBjj9MaAurf9XYtJMcuLbYARyQ/+OsWp30
	 IodlNu1X7GIyjwSUctqXYc2cniiviP4JnSsoUCWfLNHuDFRVXl4v9BaxlXCF4lhXBAX1R
	 2ci/rWGSc6FT3Bu2v3X+urIva0VEBo/kS7HTMa9/Sq1u5PB0/ilXBp55mxvfSP/tuXMMw
	 2qm3HAANbAXvJP8hy/BG5cydryx1qLIeTyAZI2/TmaYfZuqq7seb0Ro5hnibh8u9mhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="g8ZA2md/";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF964606A681
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF964606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=g8ZA2md/
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so6409745f8f.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028504; x=1796633304; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=g8ZA2md/lx2Hp6y2FNkqvcBmT+kyXYjd/2fSGqgGupuzj5OBv5Uy219n3fADgcPu8Q
         xbN3PTGW7FgSz80sqkdYmpnxgTdWX2DCzwZBjdxC5rN/FNMuMOCYDgJt+Yzhbg+3GsK0
         M5QguSBYSGXiPhDWnwmVo7RGuvgQch5weZs/1/H3y8xJ8DFJbJuyN4H4OGCjafscRIgp
         RFI0xp08w61CgsNg39E1+J+II+uOXcsFNHm01nBUnDrznjZslQSNlWsp3Z1j1QaR9nxv
         B2DSX5kKto+akrZRazHEtW0Ndn4Qw0Y4BNZQ2hA8OljaZvtF5iLxdQYbvAbYvGHRYLy7
         OK8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028504; x=1796633304;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=au4cTEZ9XKJJeizw3eA0KgON7drUVuM5+kK0VA/8BvI=;
        b=0Wh58Lu/smfZU3vS+/ouFvK5VmoFjnDlW1BBzD46rbjKnrtH2J5y28iW7xEHojqko3
         N4BocGLL5Z1hUSgOc9NQPS4j7xRxpSflG8lZfPDpplr0zoF1Cgaq9/Boe9IbP9UxXqCM
         F5F5JR7BOPHC/E85SIyA83nBEwR/s4pGXZnd3kMkOvCJIWi+yqaX0J0TUOn8WMDu0h6L
         vWpx5OfB/wiczjxBZKd8dcnJLUhTivmrsTutipp8/zucCZM22tjg4VL4RFO/IHeDfiET
         XZKWZpUF+RC7HmHVfAzNCpdDjkBRxFe6MiXlxNBtj1YI5jiOEgjtNBqq1U/gdp9MhGO3
         J49A==
X-Forwarded-Encrypted: i=1; AL+hErE4DxxDETOLWacKYrjtnH+GgY21Uf9MrBA3jXpXS6s0SH2Zhs/YipfuUEXWAyp8doTpzLCo3dk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ywbf5wXbb/6x+o5s/BcB8P+eUn9xPehs1obdspOrc3QOi0o+n
	jKhcojgEYGDDQYp0gAaE01u/rN9FAZudFrMFVP4vsQY0GIvpnfNejrp6kXUih1Wg8rI=
X-Gm-Gg: AZFdTZfzH9X5X00ZSVEyxV4nuG+MKfIUzx2AMfHaRqmwLK+GY7EsTdOGWvaXqDi7tYc
	m9wJ/BwJE+PSnPi70JPJ6OGIZPiD/g6vw53M/NpYwsC4iKXyE0srdJ3nRAueRSlfDMYGFhOrpUr
	EOoYhwAcpdfrmuBHiq0J1C9b69h2NXEIZj7AItnYRUOvX8KvxjWDhviMPiIsmJdRSJeaq0T9VE+
	jeORri7jhUlvlEYJ579ZKSDhNtM5EVZGyyiClEBtsJFZhPLulHnUbC8457lRRAFd860xXuSi0mf
	e1nVADcgYK083ntAhYF7p5Q8PvpfDyiSylVxgRkso+3dk14ZVAVvJiBcPmUqV0YtF9WwIQpxeaS
	LrdcoweagqzcNus/YWwsOQfQzwb1B8P1ujBUqQ1LQzOGd+9RnYZfaISs/fIdjeJbuc0zYwxDXFo
	o7hmxGijSD77c7xtc5Tb3wLr2V3HU+XAYBy0HV/+wwf4OIs9sdbi/py4S7FUOA7CuJbstWpskqW
	2X9T0wKI0hG+zo6fVbeCX45XVKRj/dS0UjY6TUUAFdr9FuFJQbG4rIWSst3MDhNq9X9mBNkS2wb
	R+MJKvApJobdEUUS7uMV
X-Received: by 2002:a5d:64c9:0:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4abb0e469cfmr61609724f8f.28.1796028503750;
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm61761810f8f.30.2026.11.30.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v3 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Mon, 30 Nov 2026 11:48:12 +0300
Message-Id: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBREryJ/3YAmKrRXKUWS71hTSpR8FUG8e
 5N22+Ub3ryDBNFD6FYcFLF58VNIYC4F8WjDE8r3iUmXuq0qU6p+Wt0bHXbGvCS524yyVz1wg7p
 pXU3pOUcMfv9W748fy+pe4CWnsuGsQLloA495+hfNCp3nB+o0QXuiAAAA
X-Change-ID: 20261130-double_exception_v3-a92fc5e456b4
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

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
To: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
To: Joey Gouly <joey.gouly@arm.com>
To: Steffen Eiden <seiden@linux.ibm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
To: Zenghui Yu <yuzenghui@huawei.com>
To: Catalin Marinas <catalin.marinas@arm.com>
To: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
To: Rusty Russell <rusty@rustcorp.com.au>
To: Marcelo Tosatti <mtosatti@redhat.com>
To: James Morse <james.morse@arm.com>
To: Sebastian Ott <sebott@redhat.com>
To: Eric Auger <eric.auger@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>
To: Sean Christopherson <seanjc@google.com>
To: Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>
Cc: Clément Blaudeau <clement@cryspen.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: kvmarm@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: kvm@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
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

 arch/arm64/include/asm/kvm_emulate.h           |   9 ++
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 210 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261130-double_exception_v3-a92fc5e456b4

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

