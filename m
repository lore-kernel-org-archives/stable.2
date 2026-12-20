Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796432;
	b=ZRmLtl/WwNEo1d/zE4uO7Q4QxR/V1OKeJojNxKmL/Yjt7cWDGvZvQxfKDQz/blxBgrTb
	 ZRX/70OlN28dKKsiMd+32k1yxAp2TZ9qVbgDlK9359JnKTjPjrFZkmW7WbR1pai3jQfAG
	 K8Dvcx1rjuDXiqqGowXPsuc+EVjzfugznpBL8uJ43KSVzktC/Py1tGUbaMtLEjvGnIsOD
	 Yrrj1tBg93wbeayn0TH5MIOzQ7YIOGpEOxwKZ0nxS/Kltudyta52+E+Jp4gRxgM7HXOeV
	 BDDXmnu2LmPBLvz9HeHf1XATECTlzD6snkV3YbAw2+V9G4bUPhHP1KIAHg6XeDA8Olw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796432;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oTgoUYS0H+UISWIc/wBr0/4JJ2i4l7XS96JTA/oQinQ=;
	b=ogEnTt+WMltBNOivyTrru+SinOuoDC2+p85y7RrXDr/Rrg3Y3RC5L7BWXfifytxSMLWU
	 Q2SyEwFuA7agYMveYmjw08GtlYOoyyc5mBL0GF53S3aVHZaBQ8nNyCTEVltNWa0m7G1ZX
	 3jiRDsxn8L3wnONcJcQaZOSqzkMZFjJcq1zWDHfWolWqZHXDKWkMiF/qfaFK9U/s7NNjL
	 OE9p3/B9b06fCjVXrghRPDec3lqVS/xgZxfDb/sH684aaFhIWwudSTTPJCjXO3Jmc0OLE
	 /VqU9MWr6yTgKTi7RMFtyljg5RljfYuISUHpwuG9Cgye8gSu7KL9ZZ0gEKyhmjHYJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aw4stJla;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE8F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aw4stJla
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96F8B1F000DA;
	Sun, 20 Dec 2026 19:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796432;
	bh=oTgoUYS0H+UISWIc/wBr0/4JJ2i4l7XS96JTA/oQinQ=;
	h=Subject:To:Cc:From:Date;
	b=Aw4stJlajDfZ5t6SzATT8GPL8lD9TcvDLv7bpKGEkv5LrvX5SD0vpqvslR1AXfHZn
	 9GVwmQrSOk2vqAKv3wqNUs2Xi3WViUf7DGylc+mBUuqZ0zS1b/ksGh2F3cvFE0LNHr
	 M43+I5Mdp6W9d39N6AxE22O1FVPV6zG1npLUOmJM=
Subject: FAILED: patch "[PATCH] KVM: x86: Compute the LVTT mask on-demand" failed to apply to 6.1-stable tree
To: seanjc@google.com,pbonzini@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:51:07 +0100
Message-ID: <2026122007-spool-sandbar-76e9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 534811e91ece8f5a7b75d59e9a48a96426c45b6a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122007-spool-sandbar-76e9@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 534811e91ece8f5a7b75d59e9a48a96426c45b6a Mon Sep 17 00:00:00 2001
From: Sean Christopherson <seanjc@google.com>
Date: Wed, 16 Dec 2026 07:44:50 -0800
Subject: [PATCH] KVM: x86: Compute the LVTT mask on-demand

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

diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
index e267454b6c3d..7fc5e210d0d8 100644
--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -431,14 +431,8 @@ void kvm_vcpu_after_set_cpuid(struct kvm_vcpu *vcpu)
 	guest_cpu_cap_change(vcpu, X86_FEATURE_GBPAGES, allow_gbpages);
 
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
 
 	vcpu->arch.guest_supported_xcr0 = cpuid_get_supported_xcr0(vcpu);
 	vcpu->arch.guest_supported_xss = cpuid_get_supported_xss(vcpu);
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 4040f76742fa..a9bd18002a81 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -647,6 +647,12 @@ void kvm_apic_after_set_mcg_cap(struct kvm_vcpu *vcpu)
 	kvm_apic_set_version(vcpu);
 }
 
+static __always_inline unsigned int kvm_apic_get_lvtt_mode_mask(struct kvm_lapic *apic)
+{
+	return BIT(17) |
+	       (guest_cpu_cap_has(apic->vcpu, X86_FEATURE_TSC_DEADLINE_TIMER) ? BIT(18) : 0);
+}
+
 static const unsigned int apic_lvt_mask[KVM_APIC_MAX_NR_LVT_ENTRIES] = {
 	[LVT_TIMER] = LVT_MASK,      /* timer mode mask added at runtime */
 	[LVT_THERMAL_MONITOR] = LVT_MASK | APIC_MODE_MASK,
@@ -1925,7 +1931,7 @@ static void kvm_lapic_reset_timer(struct kvm_lapic *apic)
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
-			apic->lapic_timer.timer_mode_mask;
+			 kvm_apic_get_lvtt_mode_mask(apic);
 
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
@@ -2559,7 +2565,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 	case APIC_LVTT:
 		if (!kvm_apic_sw_enabled(apic))
 			val |= APIC_LVT_MASKED;
-		val &= (apic_lvt_mask[LVT_TIMER] | apic->lapic_timer.timer_mode_mask);
+		val &= (apic_lvt_mask[LVT_TIMER] | kvm_apic_get_lvtt_mode_mask(apic));
 		kvm_lapic_set_reg(apic, APIC_LVTT, val);
 		apic_update_lvtt(apic);
 		break;
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index db071d0b172d..c44764aa207f 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -84,7 +84,6 @@ struct kvm_timer {
 	s64 period; 				/* unit: ns */
 	ktime_t target_expiration;
 	u32 timer_mode;
-	u32 timer_mode_mask;
 	u64 tscdeadline;
 	u64 expired_tscdeadline;
 	u32 timer_advance_ns;

