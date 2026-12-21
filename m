Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861526;
	b=xgfCTX+5qyzAsohn40jNf36Q9G7XHW5H5M2FSvkw4vcLvY8rORADCKQWwW5JmcHQfp34
	 Xo1kCjIbKyKegK5razGlQzkwzKyWMbcXjXl1iEypmILU/CwYQ/pt7V8g8ZnLxjQl63QeL
	 ifhvUYD7cmRko6xBgUjseANbAeWdp/FI3nwyOnJNZe15YMD96L8c05RVMu3/mR34AfXzY
	 6YSvHK8k2k/PmOpVthe8PRrewku5XmZyPeDZ2q0bji1pPUFZUQTav0nV4qUJ4u8CaEwAt
	 WLInftg6rvq7svw+mFFn2XoWpl0MLN5ULoqt+rj3kuPi2XgMtiYmSEvsVWw38lE0oPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TI5hhQUdc7IgIQ5wwrk7LPWYnQg6WXO+xRAYx4rd4UI=;
	b=MFUm5pn3ZRNb9tn/btIAbv1uK8SfH04H6GHwAFxMasgLU4I1FcADbxe733q4JMCne1Af
	 dgnt+sihy74GdUsy/PyxxbKW8rFC7wAv1zpT9QMavm24RC+BdHFcv8/jPrT9YxDsCoskI
	 9HXsdXO90o2Aw0tY37ClGmsVXTl17A5jkCDL4Lu5PB53/PeVyASkxHitK4ZiMFtPqkDVY
	 tB8hVL1oeYimg4ZcW3B8A8Q5ujrCuOpct598BkT8wOaDPCItttWTawaCHVD//GuhogNvJ
	 R6UXHmrDQ39yy8Qd8OgMs9I2YGYVLlB5rsvREBAn28zLYoKN567nsOotSZ2i6DEGlkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGAnjjEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F992606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGAnjjEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A081F000D9;
	Mon, 21 Dec 2026 13:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861525;
	bh=TI5hhQUdc7IgIQ5wwrk7LPWYnQg6WXO+xRAYx4rd4UI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGAnjjEnR3XS7Hx/oDaU9ce+OeKnGrd0OanWwtc0Kp+X8kCZtiQ13ruil3g/eXpZT
	 DCRbvOO6xpbz+8BxK3Wx86fpoFzp5ixmlxWDG4qksA6gyQFVoYzhm2J2wufBQU6tVl
	 A8JqZwOJ//MW+g4gYcnOTcatKDDcHyiwcwVSEe8YMqBCt8VOI8DZ6wNXNfVGSzGEc+
	 FMahHmNpTQPSYnRprdtW7OeKPC4ihtTsHQ8J66F9vLbasq32QG+QR++J6GJFYkL01g
	 Fhb/HbQ0tV8mfzm1xXrCL1A+T7DlWlMngq2e7rDebRS1/Wq8vtJhw1smfn0TjFHrxD
	 iND1QnMeGgLtA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] KVM: x86: Compute the LVTT mask on-demand
Date: Mon, 21 Dec 2026 08:58:43 -0500
Message-ID: <20261221135716.2095116-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122005-graveness-scabby-76d4@gregkh>
References: <2026122005-graveness-scabby-76d4@gregkh>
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
[ sashal: replaced guest_cpu_cap_has() with guest_cpuid_has() for X86_FEATURE_TSC_DEADLINE_TIMER ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/cpuid.c |  8 +-------
 arch/x86/kvm/lapic.c | 10 ++++++++--
 arch/x86/kvm/lapic.h |  1 -
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
index 24a8242024284..3f688569c5715 100644
--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -395,14 +395,8 @@ static void kvm_vcpu_after_set_cpuid(struct kvm_vcpu *vcpu)
 		guest_cpu_cap_set(vcpu, X86_FEATURE_GBPAGES);
 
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
index 9373b52b5ea39..0145372482976 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -623,6 +623,12 @@ void kvm_apic_after_set_mcg_cap(struct kvm_vcpu *vcpu)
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
@@ -1816,7 +1822,7 @@ static void kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
-			apic->lapic_timer.timer_mode_mask;
+			 kvm_apic_get_lvtt_mode_mask(apic);
 
 	switch (timer_mode) {
 	case APIC_LVT_TIMER_ONESHOT:
@@ -2460,7 +2466,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 	case APIC_LVTT:
 		if (!kvm_apic_sw_enabled(apic))
 			val |= APIC_LVT_MASKED;
-		val &= (apic_lvt_mask[0] | apic->lapic_timer.timer_mode_mask);
+		val &= (apic_lvt_mask[LVT_TIMER] | kvm_apic_get_lvtt_mode_mask(apic));
 		kvm_lapic_set_reg(apic, APIC_LVTT, val);
 		apic_update_lvtt(apic);
 		break;
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index a0668b0b1d36b..7893a8242e36e 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -47,7 +47,6 @@ struct kvm_timer {
 	s64 period; 				/* unit: ns */
 	ktime_t target_expiration;
 	u32 timer_mode;
-	u32 timer_mode_mask;
 	u64 tscdeadline;
 	u64 expired_tscdeadline;
 	u32 timer_advance_ns;
-- 
2.53.0

