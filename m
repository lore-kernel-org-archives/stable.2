Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374114;
	b=fmCM6uRg4jEFEHMRIw0NqkcjvwWTeXQb7vL0bMDOLNStkUbrxvrn5K08PKjqsYIu+6b5
	 VYJsgyKPP/SUtnCFW+ox8Wsy8soxR50ua9UA0+vF+8LQrND6kMC9pR5ekmth6L7MF8RXI
	 RMMZcHAEYxB9fxwzGuCB7Ec9cs833i8Bxg7obJsUN0sUfeWUud1VjuDT2vNQK5TrgYZ6a
	 eWUbE8g2hEDEFGPrrgrGCfI5SwumKVDeI2hDeyZwGDFzhcIxqolURP4OMIJO+bmmvODp4
	 PewX03bEy/xBSPzBEF8F08wZtuTY6sqMTsUxr1dhzoUNkUCwFsAHOlyW3L6Oe/My3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
	b=Y3rgbqP7FfX9G967Ly3Lw5omaxeIn0yWFW+0qZdf6IUWr2NEwI1LT9rpgtaN79MnbGKW
	 LY6iQEiE0j2D4PZrMHl4ahoS7tQ3OI5EwpuPgcVPqpg6w4NvheeFXa/iUif0i2tG0sbZB
	 /AAexJBDzOS2bZJ3M1IMUX9U56PqDCUPDcGt3IngJ/PjT6n/eX7Ohtba4ezsKuzJfdHl7
	 AO5kmiJNmtAG8VaahMU9pHcuQCqfndFejwd1Vz2+DD4cHKnMUArn/vsKBOgxqYHVeBQbO
	 spZNhCaRbDpR66lXgYgAFa4Av6wUiclik5K+FFpb/ibEkeQY0OTDUSqotKQHTe5niew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="EDIkYTV/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC97F606A6A4
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC97F606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EDIkYTV/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so4748805e9.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374112; x=1796978912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=EDIkYTV/VBdawSoxUsTcAb37z1hf4+NdVaylygGe+zZroXCsBITg4tjj/pxod+4cXm
         knMAKmmt+zaeEtvGGFr8geBMc6hd4Sim7RP7GXqLP/AZpB572Z+7ltwYDrq7ZRyA6PPC
         aJKBiy5r4MYBeyl5/+LSjUrc57mIF8Dh7yCiKlBoknaBqwlcOaEnPkl3aV7M0e2Je8aM
         H/qHyVQWlr3gBVH8le1yWJjtuWNKpQxpwwS8fdYsjvR0l0An68rcXPD289badGSpL4uS
         Zfwp2MBDvXHLdOHUzGud1HrEjt5m7piHo+MWVtvlHjbE2hWy2AZAK3pma1Cr6wHy7GJW
         bcHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374112; x=1796978912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=GofNOfUCAWi776gxicMnEO26R5Jy2xKppFQbIUx/oeK6vhd4BbzWo3S2O9Qakp3SUR
         6O5Ee84nM0m3mejvGCDq3hlJMRQUS8RZsvG/OdXG19sXGQEXucQsZQREhuhxfI1tva5V
         GWvi43o+lM7Bt7UJ0FCv1PvZcriXg/+f4h6t9Kv4d/KzghkBAVzjwUFcF+pKAKbC5xcX
         ef7WUyu+3fJ2ZFpr8dgpJazk6V3lP8jgIKFpjJ8Xjm+nm1phYtCEFZlID7GOxTogBBjb
         A28zTeHqv4CQRLe59SZo22SS5b7pHiIEzhpbZQc1ObL1T0BhkY5pE0Bf3t3SEBRyaH0H
         V3Ow==
X-Forwarded-Encrypted: i=1; AL+hErEwm0/mPbxc3DISOMzd2vR7OqaN81KP2JwQFS3VyUiRPWHygy/CFwt3zZVlOQn4alvm8lSS5+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ng5VvHeG7DfI2x3ubrNDV6LgfI5qwF77KP80I1pKF3HZgXUbh
	FAQvhWv2hrde5z3wDVdzJi5+KpHX1JvVL+d7n+IcnRxTrLDYOvPYvKGsoeJoO7sFjgk=
X-Gm-Gg: AZFdTZdE/aE2aQfH0FnAKeUEM7ouYp7Fy/oQRgzg7CN2j/2eBOXvHgXGYh7CU0WdRJ3
	2K1er3mHvb1SV7hnTBf/qQ6HknfIgmapAzh9NuwPPBIUYdnGBKmSwi6Ztwr6RoospnAMTQJBl8x
	+sZxpI0qS64j1lrQF+LSQIvnfVuR5neqyhtdnwlYXNv2g3vWhrdklHlWJB9fmy4c8VFi6tRetAY
	ZM3YG6gxTbt/RMgAxCgJGWeSiE+hZku0rr1wg9c9IrmX+uhAt3CYICSMeQ58jAdOLCKePk3KFac
	Hi2G8AG3+chYgaqqCdsZGfqVGMAq+wFctuxseheWshh88Jwzjd41tgwJteHwhXkyEPIX4HxoVWu
	fvqR+o9N9wUPydJ7LCk4SOO33n2u0oGll/b1OEr3M5ARIQCC8fbIEAzJLx419goHZZwGbzLZofK
	9338sOcfO7QJ7gaq2yyqbKiuC1JWqCquT/ZLcAgs33/HmIVwJAyhfaOFMB85Q9orubE7Du216kG
	NDy2MzljqByKAlQxneHT+CE4Xq4ZOiKrXXUrNtG1VVI7V+0Ereko7yotxWWOAjPP8kf7iWkeutz
	EhlgyqkjC0cCmmqNtp4=
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr24740755e9.24.1796374112322;
        Fri, 04 Dec 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm36324285e9.7.2026.12.04.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:10 +0300
Subject: [PATCH v4 6/9] KVM: arm64: nv: Replace a pending SError when
 injecting a new one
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
Message-Id: <20261204-double_exception_v4-v4-6-523921511673@pereq.eu>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The kvm_inject_serror_esr() function injects SErrors as the name
implies.  The bug is that it doesn't handle already pending errors
correctly in nested virtualization.

In vanilla KVM the kvm_inject_serror_esr() function always sets
the SError to pending.  However with nested KVM, it might set it
to pending or it might deliver the SError directly.  We can only
have one pending error at a time.  Imagine we enter the function
with an SError pending already.  In the current code if we decide
to pend the new error that's fine, everything works.  However if
we decide to deliver it directly then the pend flags should be
cleared but they are not.  So we deliver the SError directly and
then deliver the SError that was pending on the next exit or entry.

This bug can be triggered in the current code, however in a later patch
in this series "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" the bug will become much easier to trigger.

In the current code this can only happen when userspace changes where
the SError goes between two KVM_RUN calls.  For example, userspace
injects an SError with the KVM_SET_VCPU_EVENTS ioctl while the vcpu is
at vEL2 with SErrors masked, so KVM sets HCR_EL2.VSE.  Then userspace
uses KVM_SET_ONE_REG to move the vcpu to L2 and injects a second SError.
L1 takes SErrors from L2, so KVM delivers the second SError to L1
straight away, but HCR_EL2.VSE is still set.  When L1 unmasks SErrors,
it takes the first SError as well.

After the "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" commit then kvm_nested_sync_hwstate() only stores a pending
SError when the guest exits.  Then kvm_nested_flush_hwstate() re-injects
the SError before the next entry.  In between, KVM handles the exit and
may return to userspace.  If userspace injects an SError during that
time, for example on an MMIO exit, the stored SError is still pending,
without any change to the routing or masking.  So this patch has to come
first before the re-inject path.

Clear the pend flags unconditionally at the start of the function.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: Add how the bug is triggered to the commit message
v2: New patch
---
 arch/arm64/kvm/inject_fault.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index aa2011cc0d5a..0f6a89b65074 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -361,6 +361,10 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
 
+	/* A new SError replaces any that is already pending. */
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
+	*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+
 	if (is_nested_ctxt(vcpu) && kvm_serror_target_is_el2(vcpu))
 		return kvm_inject_nested_serror(vcpu, esr);
 

-- 
2.53.0

