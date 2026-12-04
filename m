Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374121;
	b=FkK2Rygp43wO3nqvi6PwecbVFuodyITKqRKm3jikhhGwTNi7ElEPLlLeOJyfly6Xqrxs
	 TYijIQVBg5dQi48w694+GUTwrv/hxQhPOCBXaH0Mn3buZ/PX0NLwN+BuNn5EpZor6+pFs
	 gn3lsJzN4CtjL/WrxlVCKdef/9YccK38Nbpvpra3igtLHQV9ToVJLp7k1K1K9RUr4VOxg
	 lKzlSkEzcCtIJs8oa7QLv0ydKg7mYFZnOfPLtI6l505G1zGEw+r0yO9b6FzmXN1Au2f9W
	 lCJwkCGQfGHRgYMF+qke0jv8nd1ANU9/pB1mJPzbDMpVl8OLET/1AWXgB/iUF4U5llQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bAuYdrtUquFIJ5nkKYZa+NOUPR9V/7UgWSHnMVjxxQg=;
	b=B7hz86A8jvRMFj465p3+X7t8E0471qnYnBtvyIk9wYz0/dqD+LhfwTIuEgRTqjdpC9qD
	 Y1G3J04aupppA4jdXBtjlzYTNjK0Z9Ijw5jPmMcviPsJHb2RvpyQl9kQFzLzP7SoI7iSn
	 7ON9jyeKOgcupnCk5ZYzmRaHUV4HXxmeyNWC4jqNT/8dGmKEHKWZYSpgy+Y8Voky2BMym
	 r45KRsZYVTaSdxlaN2oUEiGbkKhOsmlcphWTdVmEtL97+TiSUR5eeS8UyxWfHTyMkkgY6
	 FwOvfR3Uuft/A4mJEndlHDI9z3lroT6um7F9h8jaOh1n8nfG5PhtRDU6PPK0wdy904g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=fUCGVUBI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9236C606A68A
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9236C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=fUCGVUBI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so2495845e9.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374118; x=1796978918; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAuYdrtUquFIJ5nkKYZa+NOUPR9V/7UgWSHnMVjxxQg=;
        b=fUCGVUBIc5e+NgGfsIvyT/KZO1+l9z3BjZHJPjvlamjaA0eo8Ft96q8iZRRJej/Qa2
         JpbY2zRMG/YZJ6UP0lUqTkIcuESv7itxm0X/bteZDHLRt7/b5OP8iIi5nr+J3pINfggw
         YKHuF705yIFAjtcJtn1BPcwCOSqLAvAWcHdjJ0JHEfP2VBnKaNmdM2uY43s2lkItKldR
         GrE0UaSOxY4sIaizz+ddSUKBjdmf5u8rCAl2c9Achl3MC1mWbQBKrlgRN6VKuj1H0GyQ
         qlnexhe/ytZgmBmOIcUkgiSbFjXf4M+am+25DP1V4U6hFYBhA147SYBrGOYv1eRzTyTC
         3UYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374118; x=1796978918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAuYdrtUquFIJ5nkKYZa+NOUPR9V/7UgWSHnMVjxxQg=;
        b=0CplDjRBDLBLcok33MjUsxaUjgh+ZdvpXSWUJ+n5W7hJqZ/kPK0GfMw9GSU5OAKCi7
         tpfKJg2KoMFFy2TyJARC1SkIPaG8YaLz/hWmrf0vZFRIwTbp83OCgDGBNawinOqVkGp2
         dTgoYfCMVpz8a9IVkxEa4bAzXjb62QQDDJVGqcknpCzIzN35DBFnQodTsV9n+iVpe/jA
         +J4UBoWk6Mv5+bmpkYERPI8FM5hjxSoEMyjwwJ2AEyJ8RwLsyJ31x+BGWk36FTzwG16a
         cnrGAx7uNfGT+ai67m2yqix6NmgjezWIrW4k99QEvy99V7SMOsB5MFG8oIZ+D+G97/WV
         3WiQ==
X-Forwarded-Encrypted: i=1; AL+hErHamFgtHCHxnKcQSWvJRG7O89Umome4lm79a37m2SHd30gWnzd9OKECnBEJFZHkZ2nPIwrRAsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zJpp3K/Gki8BfhdSHmxsuEEXiwGHMr12UokN7PWwUMx0ozN/r
	hYmcpFDTPatDA2sCknM9lnAN2GMwJS60bJ+/dtaaYCzUQGZmbaTgGrloLmDAvPXK34o=
X-Gm-Gg: AZFdTZeFLexz1UKv+iV54LdAtiKDdj21KKSdrv9WaYx4PlTDwkStY31DGDjhZOXhmxW
	jxRpOWijyOaoARWRp5Skjv2jpAI/1zjaqsAUIvgM8JVBttJ+qNeynsYYBv0wZnPgSvvL7DlEKes
	PfA0VzBZufLQcKomvQ4fn1xj+lqz0WE4qfsZVsp6txK/AaecQ4b63pxqqKD+mAXL7eQdOgjPAg2
	YY49XQ2SVRoJXb05LdKOwuutrDUL2WhbAk0FQpenA0auyLSJ+9Xu7y+ktZj3YbBHpJ46SfHiU8u
	WrkdnJfBMBiflqsE+xb9nKy1IpWncCTFbJrUrEPo4ws8OilpN4o1Rx3WD+LknPbZEoyxCttqU6/
	FNwPOd7JdyFv3q4LZk8KxuwjCwQ8bl/PbOzn4t7B0T3+bAVgslfe8NS5no/2IyKc4YPTmghN6Mg
	GioQ8t7so/USOmotcNlx62lTp3Z63aPrICjIQoikwxLizYp4VC+5SD5fOHquMBoNo0o3x9reIUh
	2DCIbi5nSpQhPUXY6xvnQjuAUonvCN0p+qQwtmbpFNIHA0F6Frx3gUr0GrEa2V3564OQ8alvjeF
	AvfBiJ+G9icKRHVOIh4=
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr13596395e9.24.1796374118013;
        Fri, 04 Dec 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6f0085sm28336025e9.4.2026.12.04.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:12 +0300
Subject: [PATCH v4 8/9] KVM: arm64: nv: Re-inject a stored SError after the
 exit is handled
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
Message-Id: <20261204-double_exception_v4-v4-8-523921511673@pereq.eu>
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

KVM only has room for one pending exception or PC increment per vcpu.
If something is already pending and we try to add another through
kvm_pend_exception() or kvm_incr_pc(), it triggers a WARN().  If we add
an exception on top of an exception, the first one is lost.  If we add a
PC increment on top of an exception, the PC increment is lost and the
trapped instruction runs again.

Normally an exit handler records an exception or a PC increment, and
__kvm_adjust_pc() commits it before the next guest entry.  However, with
nested virtualization kvm_nested_sync_hwstate() can add an exception
before the exit handler runs.  It re-injects a stored SError after the
guest exits but before handle_exit(), which can pend the SError as an
exception.  The exit handler then records its own on top, for example an
HVC forwarded to the guest hypervisor, the FPAC for a failed ERETAA, or
the PC increment for a trapped instruction it has emulated.  This
triggers the WARN().

In this situation where we have two exceptions, the correct order is to
handle the exit first and then the SError.  Change the
kvm_nested_sync_hwstate() function to only store the SError.  Then
kvm_nested_flush_hwstate() uses __kvm_adjust_pc() to commit the exit
handler's exception or PC increment, re-injects the SError, and the
guest is entered.  The early re-injection was there so that a pending
SError wakes the vcpu from WFI, so kvm_arch_vcpu_runnable() now treats
a deliverable stored SError as a wakeup.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: No change
v2: No change
---
 arch/arm64/include/asm/kvm_emulate.h |  1 +
 arch/arm64/kvm/arm.c                 |  1 +
 arch/arm64/kvm/inject_fault.c        |  6 ++++++
 arch/arm64/kvm/nested.c              | 16 ++++++----------
 4 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index b66689818515..3d6f9d022a5d 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -48,6 +48,7 @@ void kvm_skip_instr32(struct kvm_vcpu *vcpu);
 void kvm_inject_undefined(struct kvm_vcpu *vcpu);
 void kvm_inject_sync(struct kvm_vcpu *vcpu, u64 esr);
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr);
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu);
 int kvm_inject_sea(struct kvm_vcpu *vcpu, bool iabt, u64 addr);
 int kvm_inject_dabt_excl_atomic(struct kvm_vcpu *vcpu, u64 addr);
 void kvm_inject_size_fault(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index fe5e4e47b935..8923d28185c7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -966,6 +966,7 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
 {
 	bool irq_lines = *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
 
+	irq_lines |= kvm_nested_serror_deliverable(v);
 	irq_lines |= (!irqchip_in_kernel(v->kvm) &&
 		      (kvm_timer_should_notify_user(v) ||
 		       kvm_pmu_should_notify_user(v)));
diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index 0f6a89b65074..1d5dfd4b9e00 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -357,6 +357,12 @@ static bool kvm_serror_undeliverable_at_el2(struct kvm_vcpu *vcpu)
 	return !(vcpu_el2_tge_is_set(vcpu) || vcpu_el2_amo_is_set(vcpu));
 }
 
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu)
+{
+	return vcpu_get_flag(vcpu, NESTED_SERROR_PENDING) &&
+	       !(vcpu_is_el2(vcpu) && kvm_serror_undeliverable_at_el2(vcpu));
+}
+
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..f063c01c565a 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2213,8 +2213,11 @@ void kvm_nested_flush_hwstate(struct kvm_vcpu *vcpu)
 	if (!vcpu_has_nv(vcpu))
 		return;
 
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
+	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING))) {
+		/* Commit the exit handler's exception first */
+		__kvm_adjust_pc(vcpu);
 		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
+	}
 
 	vgic_v3_nested_update_mi(vcpu);
 
@@ -2231,18 +2234,11 @@ void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu)
 
 	/*
 	 * We previously decided that an SError was deliverable to the guest.
-	 * Reap the pending state from HCR_EL2 and...
+	 * Reap the pending state from HCR_EL2, and re-inject it from
+	 * kvm_nested_flush_hwstate() once the exit has been handled.
 	 */
 	if (unlikely(__test_and_clear_bit(__ffs(HCR_EL2_VSE), hcr)))
 		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
-
-	/*
-	 * Re-attempt SError injection in case the deliverability has changed,
-	 * which is necessary to faithfully emulate WFI the case of a pending
-	 * SError being a wakeup condition.
-	 */
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
-		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
 }
 
 /*

-- 
2.53.0

