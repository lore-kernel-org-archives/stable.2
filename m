Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336025;
	b=Ec7FB8QDrS/2ibK/8LjHtmSxjHgIbqAmPLY9PKD7L5nnmGuLlMGqyOaPOHVpwPeHP5Lt
	 Aa2KcroVLV3k3njU7KP62nIW1tkN0+58dzxa0Bqqt0HKg7vFkwdANBg2mRhisgCx0xcIf
	 e9QYnuZEToADecCeYtUqLYiYO+XD6Ujj/1euLbZMew1nyNni3mBuv5+TJXRDM05HdNqOV
	 uxs0rXGAzggEKzKzKm7cQF6wf3CnY5mtC2gJnVmooYgvevw8urNqZfB/wsmUcnh6rBRZE
	 M+ZjGDArvUXmi4GncyY5x1I8eCLoBAkWyzOUCmvggo9ad8RTgccfxs0/IDGnC/Y5m1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
	b=FMwz2FCAF+JLHaFGLk6FV9O1GUfcRFCE78OT5YH0cxb0DC/PO0dbg+ZxA6a+Uuie9fr8
	 X7pqBXWyJFeet9+HYZh2UQk/BLiCS7k3DejYxY1+aaQunM8WIO1CY6poYcREsrgG6oAWA
	 B0d3J1Y6w7kjcc/XxFG//080vbE/B5Pw6Ox/sjVOPStf7uy0DjQqPiTs7gBF13fDM/La3
	 vIvmh5g+4sKq8SbmaUvupKyJO4SEc7dPxhK5rWexxn4BJOK4CGOTEFXlNfpW9H6oYVh1V
	 clQzGjZChjtAu1mDq68V/s/9sTsUtgprq3TWwjs7CZWTbogf+zeM3frMnSmcGDI21yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FBB606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15FBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso6595765e9.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336022; x=1797940822; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=bV3Q5wY2ocAZtLdsywhtBNC2svfXsHW2K6QEB50+NQrdWVZoLQb6+TTs3c09Wn93af
         +dfBq6tuHyc+xSuLq9MaYHkFsR0af+WGEegXRQAOt5ZgJrB82UjxDcucpgiEa5KG/1fy
         D72cZ6ukWhoQlG1RKQ99bWB/YvWz3YLWlwS7YkiavPgR/9B90w83l7N2U7hl3gNDF8U1
         Ei5Si9ZUjDJAjolkzADaXojna8YOoK0nYNhcC6vZyPRCQMssJnDx8rBVsGgGqZvT0pvF
         /cWBxgoi4wp9NkpT5ebgafsOdcJhWNRu2TkaX8yuJH05m9WQrsJeXFd5cVbNS30CZYlH
         WmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336022; x=1797940822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=mc+u+xd7H+SJaKUvIvRczbNaNy92GILVz15HE1It+G8cLBvQ1b4rFb/BSR3+B7Tg+e
         z9Irl+zhmBREgXuQakzY0HfvvSeaoqk83IopIBLwWYvDZ01k1OGq4yi+Mu86SRop2i1N
         Exlf8Jw3wcN2IvNKabWg5L6G4rtt1VslbZIapsfaLYTvlR7MZbcx5SjBJr4Z285Mnuok
         FW6PKcSx/iC209pniqjzEKr0mZPEr91lG81K9HDst1mWSdVIq0XINu0fdpU7fHC47cBa
         MZ4m143q2cWJFpBv7M9ewwzaTCn/ojhQO6bMYHc6dPX7v6+tRU737lAq4sccxojEiT+9
         lZAg==
X-Forwarded-Encrypted: i=1; AL+hErEq3XDHGzQ6uq8r5GbC7L+nvBppgVrWiv7QN+EAi66DnpMt8RRXlwBtCWnvmv/rgKtqltU3W/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBk3JrptrPGMRxlECyzCrkUXlvNNN666b0KOJC4JGjdV11spd7
	0rHvzewznkjuwpfBpDDWge1k2zB1X8t7uOMMbwLqyqXaUzFstdm6yoINXsUeePCYXwk=
X-Gm-Gg: AZFdTZcnqc2f6SiualQtOVfCtIqI7K4fWL6LaGSS1EtYDNWFrfwcCeJ4WNA2c3s2iyb
	Ui8lX6iFUI1Wfj0Eews66eqVeWNHVBDV+5BK5WdoS8rUv7rpqYb/OwxhWmMi9swcd1O4hVxXgb/
	LZhjIrTah/4anLsUeiFi94XLubdG351lhHDaGe/vbx52vAhO0h5/UUvq+aNSryiyfq/z5B9odrA
	AZZkMs93NNvAP+r86FpEUslfW5M03Vp6xlJHuKT/sYaqNm6YA82jzAycsNEM8blbDTMRz6zpF2s
	DQUVE+v8gQPCQZ8w8Nkt2j3q5DH71ZYziZQTO+phOepnRS/1iimhZSKq1t9KMWZcXZWU2F2UuHM
	YWW8augdFqZiXGaU6wrlfAFOkxguTi4Qougxg+hOWuTrgSGtHDqL/ZiAtK1Btekz9U0WL24CT+C
	u3br31j1qAIo9Djuk/gkIOe6yxt65KPgMZVBX0sWVRa1MKIWtmVcnJyXgxl8K72fuzY7pJ8EAZM
	1sur/+d3vgf7r3A6ZUl5Y99mVQd5MW+Q5zqU9DMxJ0n6fnB/+J3jKhAcJHVsOujuz6nMfN5V79t
	OzGk/1J+A43oxl9xLmKyEwHeSKGD7n+xpbf/8SUBVA==
X-Received: by 2002:a05:600c:c172:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd8c1cf282mr34537525e9.6.1797336021782;
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm41227155e9.10.2026.12.15.04.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/2] KVM: arm64: nv: Fix a race in stage-2 TLBIs
Date: Tue, 15 Dec 2026 15:00:13 +0300
Message-Id: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MywrCMBBFf6XM2oFmJIr+ikjJY2JHSpRMLULpv
 5vo1uW5nHtWUC7CCuduhcKLqDxyBbPrIIwu3xglVgbq6WCot6iESaYJiws8KOc4LIQhkjN7Ph2
 TtVCvz8JJ3t/s5fpjffk7h7m1muGdMvrichjb9LfaHNi2D4bSw06kAAAA
X-Change-ID: 20261205-s2-fill-race_send_v2-cd2a13e97f55
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq found a race in nested virt TLBI.  Fix the race and add a selftest.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (2):
      KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI
      KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

 arch/arm64/kvm/mmu.c                               |  38 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 3 files changed, 593 insertions(+), 13 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261205-s2-fill-race_send_v2-cd2a13e97f55

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

