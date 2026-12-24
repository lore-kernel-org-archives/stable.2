Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081368;
	b=Ua8EMnhHO1qqHN/qmLnPIC1NoooHwItavd908tmVfKIdmLP3ls6bAYLT+Mjme8ehyi63
	 i+fUdDuIwXafLojrtWHo4I2v/Cx9QqCL92LGMFznASxztgWG3OWr2rZFRavfd/wP2AJet
	 CgQu2yYA1TkvAL0BcD2LB5tO0ggMfTb6QGLSKxoDjOnCgTe9U8LnqI+LMu+lCPKqeZKfo
	 VRbFTFlOkKcoaa3UNU3/yz7R2zwu+Guoc1oPcC/RLcWIY/RMuoAvOdOBEgfRxcLhsS7MG
	 LJHMzVq5QR24vN/eppmX2XUjZ9rkYQKRMHWpzl8ivPhlkQFyE0N+DaJ18agog8tJOWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
	b=YWMPFiO4YfZ1dPLnjr6DPXI0YN2U3S8oiQlzm7G8z79ka3K2dCdq+N1ulIvGDZ0mt6tE
	 Ci4A4KUs1v/CQUsV/f4CmuSM0LdsL1F65yDJn/7birJtBXYzLWveJtXK8+uBOxXVQQBbR
	 DhpzS81JbtU0dqreO4kChzMVeWLyEPw/cYgUy5+83Yhn2WHfK+pAOriCRFF+iydwHn6j0
	 /PU0jtfSGth4FwmX9dlxo5iafv4y9gpE7sSM1z2bdW/rcKMudgflfgHCImC4eY6uK01IA
	 3bzaU56AG0jjKW50TiSKat/wFAiaW/tMRULBj+Yc/IXOkevoAQ3jjxhA/baGNclA28w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbiJUvZY;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAF2606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbiJUvZY
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f721f49a7eso14799915ad.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081367; x=1798686167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
        b=WbiJUvZYGgwSyQdu2yGihefaIwSplnKZGaUGCxjuZbQTSR5R1pUmczLLukghV/R1xB
         xujeQ+QWcAFDAcF1EYFs9KPENYSoH/CRoKHmkV+95JxJVdQtbukUuEux6UqGdZeTSL0P
         44U0i/N3TC17YLm2ItmpUqIYQoevqGVfW01vPgK/GadtodZ5XG9ftXbYA7XKhPS2dHBH
         Rk1ApbbQF3FrsXoxF1WZtmYC7rzHs4lk0qjJQKKwjNH8shCcqEQkI4X12sHxSBcANbok
         4pQ1KIXQYoSpQ/IEAMZMfmBKzuAX9AqwadNIM4vdOiZudRe0fSMJYxYE7urbkpBNuczd
         QjwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081367; x=1798686167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y9DtojXxSiGnELXKgSgiaCvbcZw9mV+NiCFdd2TMzEQ=;
        b=FBVJnFsfcfyG6LHNZV5gKN9oYkkAOi4S4T10MNrCWjH3X02da3Tjd1CLQ6ndx24irQ
         n1L3zfA/W1BoSQM14TXi5RKz0O1cul/spsahf2fr7fUblSIxLA4SDQfUHi6FpOS9DQxM
         KFWGL37Nhr5Atc5UFrw01FgpopAkO8HlEQdcK7EE9frhbJBo2rYjUVwx5VEJV+tlgcs1
         CM7gPv7trCKrqAdbxS0myxsIS5wVIUQomWjTPg6jDHedLxsxK+UVIblKlHYrKEQ/vspM
         8kpaZuqHRbA3O2F60H/WdDjRBWZF/ps+rSDIhqBKmPdUZ9TayxW+vFESwaA7PFTraGbk
         Whfw==
X-Forwarded-Encrypted: i=1; AL+hErGhLdtwpsFgs9VbIjXoWlaF0cw7uIPjKNSCEmWwfK8Cb1ito1rYAt1xMFAYHi108qehfqJROts=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnEjlP3NZhn9eFreGM2GTlN36hiCeAYji/hVT3Ul8Oy2ZJ/FwX
	j9kPlswwqSQycFViQimNucY7e1vjOfnv67Lgo0XWBPyA3KqIG4D/1tbY
X-Gm-Gg: AZFdTZeVzttNVUgyFD/kfBMbw+ugbc2AFAaN1Ombx0LC5Voiu3SkuFz6N9ImeybgcLB
	Lfr/s4+gDgq0tejGtZSXqK70ubsXSFccVvMlWXo+/Ym5eBUzXp3Iqt/up9BsBh1rG8Em1cAztPL
	b1BELdDsqgrMbw4LQ/mG8C0uTt6wSfol4/58cdnpfN+h4PFqIEfNiXGgVBVCOZOV/7ZHdiwXTqm
	WPisMdMVZzMkKBnJWoPjrdfXdabBNB8YfiDH6zKd5j1ydnd5xjhcHpk1vWl3YilmJCZ/sz94/4j
	sjpT4nVnioxLwAXYO5/suOV20Rf0VUAtgChAXtOe4Vc/K/xQ1EPzMnfXWzWkY1JOk5IOHAm5le1
	ZT3dcWJ7gv1UNlDw96WOwIORWCsNmJWNw8GWkZ86az7SOD9tlk5nS5SJDVew+oEHinDw05SLh2m
	dIcS9ClCNGTW/0bpamGMAOyFqRZ0f0qXhmOJRtwIerx5sRTbZWnGFJpMxD9FlAnXi2Ic2vGGYVG
	pEFOosK/IhqxjQzm+AfWZA9LLahYEhfIcccVRd3qhMaRgKM+TWnCdRTNkvCK4HIEleZJQXzJP2O
	nYbBbAFsBqA3roG7hQ24XT8fWllWAOAQOZ3sWvqYtHq6AuHsMGzdEV5WzFuBNVacQS6fPPV/Z34
	ulw6h74cR8FTsDsfv+Q==
X-Received: by 2002:a17:902:f687:b0:2f7:495d:e07d with SMTP id d9443c01a7336-2f77237ae3fmr57008155ad.16.1798081366914;
        Wed, 23 Dec 2026 19:02:46 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm101485945ad.23.2026.12.23.19.02.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:02:46 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Zenghui Yu <zenghui.yu@linux.dev>
Subject: [PATCH v2] KVM: arm64: vgic-v3: Check VCBPR in VMCR, not in the guest's operand
Date: Thu, 24 Dec 2026 11:00:12 +0800
Message-ID: <20261224030239.65282-1-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <aywlEY8K6JjbMtHb@kernel.org>
References: <aywlEY8K6JjbMtHb@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use
generated ICH_VMCR_EL2") rewrote __vgic_v3_write_bpr1() and in the
process introduced a bug by extracting the CBPR bit from the wrong
variable. Just fix it.

Fixes: 4a03431b742b ("KVM: arm64: gic-v3: Switch vGIC-v3 to use generated ICH_VMCR_EL2")
Cc: stable@vger.kernel.org
Reviewed-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
v2:
 - Trim the commit message (Marc)
 - Cc the author of the offending commit and the people from get_maintainer.pl
 - Add Reviewed-by

 arch/arm64/kvm/hyp/vgic-v3-sr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v3-sr.c b/arch/arm64/kvm/hyp/vgic-v3-sr.c
index 2dfb5ff9db57..227c078c2e99 100644
--- a/arch/arm64/kvm/hyp/vgic-v3-sr.c
+++ b/arch/arm64/kvm/hyp/vgic-v3-sr.c
@@ -903,7 +903,7 @@ static void __vgic_v3_write_bpr1(struct kvm_vcpu *vcpu, u32 vmcr, int rt)
 	u64 val = vcpu_get_reg(vcpu, rt);
 	u8 bpr_min = __vgic_v3_bpr_min();
 
-	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, val))
+	if (FIELD_GET(ICH_VMCR_EL2_VCBPR, vmcr))
 		return;
 
 	/* Enforce BPR limiting */
-- 
2.43.7

