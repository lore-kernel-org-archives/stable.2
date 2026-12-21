Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863128;
	b=S6ACOW/xABXnZZLFC3aexShvR4sCa4uv5K/imy9pc7U1lQT7XcZA4wP7sxChxuRgSdO8
	 nOngQOj7t2MRlXMZlTGptRusKmkD61BW3MIc/gw+1Hjv8knnWOsSi4gM2B1qKP43/WzUI
	 HsTUx1vQ2bjHPLm8LRaEZoj/xEDWBNEQ31PHM79yxyiDV6sgS+WZ3jHFxFrysBpZ2QDEe
	 YXA6yL8ERQqkC2IxLQxP4LtlyMMHzCrzkIva1yD6cSwjzZxNFj+K1QBQckWcMoT3nldAx
	 vU6dmqIrLuelfu3FFI4SqFBblr2Ts1M4Y2D4XMdcgE414VIqF3DasK3oZ0UFAKA+6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g2NV8mip1fqcpYhwr3DayWTG+RAiBM14eiJwUdOUlFU=;
	b=FZJFIWrwx3s3/QIcjgFqSj1zCGGO0TQNDtYXyX2ERc93WMS6WPmyrIif1N9LJDxPWyjK
	 WNFx2SjcaHlPQBPGxaCf5Zgx5/T66um2HO8OUS74xNFu3d4zanijXY2hc20KMI5Dno7LR
	 p5YZ894jpQoBEmz9kIVq8P1QK46AOGq+oGfPdGeHWnXrxxWruR9d6pVnrOOyIaa6slifs
	 bT84K37tWfohNzfWFp9zUlm766c7ehkHUMzjypNM5w5nDx4OcCC3jPkww8BsdCcc3BKN7
	 aRkyXKL9U5910puS8GrYDzerQoV33R8QF+HfpK6KUJILOPvcWWn0zvpRE+g3eEOMNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L20MayzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A2F606A338
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L20MayzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBF71F000DB;
	Mon, 21 Dec 2026 14:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863128;
	bh=g2NV8mip1fqcpYhwr3DayWTG+RAiBM14eiJwUdOUlFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L20MayzOrtZk/WDSmXd2SIj47oR+c10EdqwXCoSWfmaxRAjqpDuXYyFz7PVkrcGvt
	 mOcOpXdvrIvrS9B4KI2kbYf5y1SgorQ48vCU49Iqs1CvQrDSKUAYvTBtRjZCihJGmW
	 zzj/Nzgs1YyQAWmG/3VFEu61RAS+uGnA2OWoRyeQ1Nydyewd/sUTjE8R2LQ/BGPUMd
	 MXjD0amXLjdT4UW50xAqEvxVkye+cC+2EPzh8kWyjDqTTg5u3CamS9NS1VLmMI+90Y
	 b2nsZLes83jfnvuEdVgKu92hmIkW33q0LvqhGSWwLumfuJG3Ma6XHQMLNDOuFsJSbd
	 ASFJoS7o4tpzA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] KVM: x86: Compute the LVTT mask on-demand
Date: Mon, 21 Dec 2026 09:25:26 -0500
Message-ID: <20261221142429.2374796-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122006-bulldog-footsie-b442@gregkh>
References: <2026122006-bulldog-footsie-b442@gregkh>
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
[ sashal: Replaced guest_cpu_cap_has() with guest_cpuid_has() for the TSC deadline timer feature check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kvm/cpuid.c |  8 +-------
 arch/x86/kvm/lapic.c | 10 ++++++++--
 arch/x86/kvm/lapic.h |  1 -
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
index 02df9cc1da311..d52f5acb41db7 100644
--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -373,14 +373,8 @@ static void kvm_vcpu_after_set_cpuid(struct kvm_vcpu *vcpu)
 		kvm_governed_feature_set(vcpu, X86_FEATURE_GBPAGES);
 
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
index f3fc78ca6fbd6..a1f208f9ab829 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -610,6 +610,12 @@ void kvm_apic_after_set_mcg_cap(struct kvm_vcpu *vcpu)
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
@@ -1800,7 +1806,7 @@ static void kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
-			apic->lapic_timer.timer_mode_mask;
+			 kvm_apic_get_lvtt_mode_mask(apic);
 
 	switch (timer_mode) {
 	case APIC_LVT_TIMER_ONESHOT:
@@ -2445,7 +2451,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 	case APIC_LVTT:
 		if (!kvm_apic_sw_enabled(apic))
 			val |= APIC_LVT_MASKED;
-		val &= (apic_lvt_mask[0] | apic->lapic_timer.timer_mode_mask);
+		val &= (apic_lvt_mask[LVT_TIMER] | kvm_apic_get_lvtt_mode_mask(apic));
 		kvm_lapic_set_reg(apic, APIC_LVTT, val);
 		apic_update_lvtt(apic);
 		break;
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index 0dd069b8d6d11..994aeb650c6e2 100644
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

