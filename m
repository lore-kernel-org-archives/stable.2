Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864519;
	b=PADbwaRGeCTyYj9UbUoFRQDqbfxAFQYWfkJCKURsNbLGGfmWa8SWBWmys7KCCnfz098z
	 N8aYCa6YybvcUsjmWL5Umy8CbdNVk0Xun5IGzVV7YRN7Lz8oEZfYRsElQ0P60W3FOEx31
	 3SOF4C0ez4MTTvish33P0M+77wZ4GleU8Jc/Ix7rDC/8PMD8IYMwSo3UV+Il8aZIjWh3+
	 zOBL83Li3W6K1xWpayIovmjASgcjEpG96zDS4Hox8gKc1/ewz4kUD6r8YAuvjep09gXck
	 q/4S7WzAm6gUhZDdCvmpMXCHLRAaalzMgfA1F/FCogLXjmABYEz3MqLW8kjFKOpbOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=81q9qfY0u2frDicwDGqpN2iUeXlgqre1A2uCZUHTsEI=;
	b=gANOw8uKpeuwQR5BqfJ0ijTophqAjTV2Xj8YisbcIZWDtefdJxY4IX1dcu3mhtG6ATNm
	 sQo7U1K2kLWb/PI9HtXTgtMR5GU+38/bFdsYN8d37AqCyc458ZM0EzvqI4QWnEi396QfB
	 ljaiis3Jr3XQV6xYkXmrm7+SkwE+fmaRVgxKHY/96SC1Frw+onDKvUqf3VFG60HxllHfr
	 aUkEg77Ngmj1tvaIG2PUiSr9VjOZTlA6lD4OUEnpV3TDdwXuM0nDbhfk925DdpSAQE6HD
	 dp8saBdwRigRMZ78L2LefzmWe3xQ7n3dhh1z8tudsxYzUmDuerKzOVItWwHnd9Hv07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCYyjjVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CD6606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCYyjjVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7345E1F000D9;
	Mon, 21 Dec 2026 14:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864519;
	bh=81q9qfY0u2frDicwDGqpN2iUeXlgqre1A2uCZUHTsEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NCYyjjVlWEhnL1LfoXvZaaDxQiUrbC9MrA2Cm+mK8WjKfSmEPFH+EZDNP2NmM1Js5
	 /zSc6SN9VuTSwMJDFfe1XsyBJXweArJiK01wbwNSFNnEI9NFfZeNSgnG1TCAOexffF
	 LwOhzLIe9Rh0rKwttpyZK71pVpl6jbgHDJUIFYtyEv1oW16yrvG/xexhYmNVQgAccI
	 ENm51fLKVrBaEgz96oDRAxiNpNA67Avo/UbpRjgXJZ/Yl03mkzDRPudXhbJk6rJklF
	 ERCXvnLQmQFc3RYjYSFIKslb9BEiGHXu4PBK0VVCFsMpAnr21h32ibyCMaigRSW8U7
	 9/L8y7cIMNp8A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] KVM: x86: Compute the LVTT mask on-demand
Date: Mon, 21 Dec 2026 09:48:37 -0500
Message-ID: <20261221144756.2755129-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122007-spool-sandbar-76e9@gregkh>
References: <2026122007-spool-sandbar-76e9@gregkh>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 534811e91ece8f5a7b75d59e9a48a96426c45b6a ]

Compute the mask of legal bits for the LVTT (APIC Timer) on-demand instead
of generating and caching the mask in response to guest CPUID changes.  If
userspace sets CPUID multiple times, first with TSC_DEADLINE enabled and
then without CPUID.0x1 at all, then KVM will incorrectly leave bit 18 set
in the LVTT mask.

Note!  Dropping bit 18 when TSC_DEADLINE isn't supported is subtly required
for architectural correctness on both Intel and AMD, as the timer mode is
controlled *only* by bit 17 when TSC_DEADLINE isn't supported.  Per the SDM:

  If CPUID.01H:ECX.TSC_DEADLINE[24] = 0, the mode is determined by bit 17
  of the register.

and the APM:

  The timer can operate in two modes, periodic and one-shot, under the
  control of bit 17 (Timer Mode) in APIC Timer Local Vector Table Register.

Fixes: a3e06bbe8445 ("KVM: emulate lapic tsc deadline timer for guest")
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261216154456.93771-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
[ sashal: Replaced guest_cpu_cap_has() with guest_cpuid_has() for the TSC deadline timer check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/cpuid.c |  8 +-------
 arch/x86/kvm/lapic.c | 10 ++++++++--
 arch/x86/kvm/lapic.h |  1 -
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
index db508118891d0..802bdf339944a 100644
--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -347,14 +347,8 @@ static void kvm_vcpu_after_set_cpuid(struct kvm_vcpu *vcpu)
 	struct kvm_cpuid_entry2 *best;
 
 	best = kvm_find_cpuid_entry(vcpu, 1);
-	if (best && apic) {
-		if (cpuid_entry_has(best, X86_FEATURE_TSC_DEADLINE_TIMER))
-			apic->lapic_timer.timer_mode_mask = 3 << 17;
-		else
-			apic->lapic_timer.timer_mode_mask = 1 << 17;
-
+	if (best && apic)
 		kvm_apic_set_version(vcpu);
-	}
 
 	vcpu->arch.guest_supported_xcr0 =
 		cpuid_get_supported_xcr0(vcpu->arch.cpuid_entries, vcpu->arch.cpuid_nent);
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 6cc375dbe76f0..24bc8cee52bde 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -456,6 +456,12 @@ void kvm_apic_after_set_mcg_cap(struct kvm_vcpu *vcpu)
 	kvm_apic_set_version(vcpu);
 }
 
+static __always_inline unsigned int kvm_apic_get_lvtt_mode_mask(struct kvm_lapic *apic)
+{
+	return BIT(17) |
+	       (guest_cpuid_has(apic->vcpu, X86_FEATURE_TSC_DEADLINE_TIMER) ? BIT(18) : 0);
+}
+
 static const unsigned int apic_lvt_mask[KVM_APIC_MAX_NR_LVT_ENTRIES] = {
 	[LVT_TIMER] = LVT_MASK,      /* timer mode mask added at runtime */
 	[LVT_THERMAL_MONITOR] = LVT_MASK | APIC_MODE_MASK,
@@ -1634,7 +1640,7 @@ static void kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
-			apic->lapic_timer.timer_mode_mask;
+			 kvm_apic_get_lvtt_mode_mask(apic);
 
 	switch (timer_mode) {
 	case APIC_LVT_TIMER_ONESHOT:
@@ -2302,7 +2308,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 	case APIC_LVTT:
 		if (!kvm_apic_sw_enabled(apic))
 			val |= APIC_LVT_MASKED;
-		val &= (apic_lvt_mask[0] | apic->lapic_timer.timer_mode_mask);
+		val &= (apic_lvt_mask[LVT_TIMER] | kvm_apic_get_lvtt_mode_mask(apic));
 		kvm_lapic_set_reg(apic, APIC_LVTT, val);
 		apic_update_lvtt(apic);
 		break;
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index e5d2dc58fcf85..74beda0c8b4dc 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -48,7 +48,6 @@ struct kvm_timer {
 	s64 period; 				/* unit: ns */
 	ktime_t target_expiration;
 	u32 timer_mode;
-	u32 timer_mode_mask;
 	u64 tscdeadline;
 	u64 expired_tscdeadline;
 	u32 timer_advance_ns;
-- 
2.53.0

