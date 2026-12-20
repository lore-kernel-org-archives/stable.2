Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796429;
	b=24l7DR2fs7FjoiD9WBVazAjdsV3IzuFGwfF6fi5gB9qT4pFG9lr8DowjhN0+SYrVH0Dh
	 tT2od9i6aOGPq6NkrWMOQkTLA9IzLVJxvS4b6MZmbqd96xa2RJjCOfqAwiG+2S4EL3uog
	 r//YPjuxRwcq7kr9ijKfbE6d8g2bbd7TkJYqe/snB0GURJfR5rD2+xrokal0jyi5GWaaT
	 0pHSco5TFUdSe+hk5rOhUy2RFQc0KtbXt3jS1h/TYtrn2vbURHweDoy82K1IulSXNGrnd
	 0ZGATr7ODF8AmMFcnc6m0lkCXAxKwbS+ZQBUey0ZQDHZOQ8PaGCWJJ09yent2tR8jhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796429;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ca/dcYgtUqwBGPNE0eS7vk1wcDHyGSJYJ2KVOegH0MY=;
	b=UwtuyzPLSdWLLB243v3Kq29gOn9RmY0U6rr++Tq1T/9yyFFWc3+MFic1MwulmRnbNIRp
	 D4hti0NI7NrWbf5zZT/QstkGsBAKPSeCM27yyjUeUvwMbjOPiHO1sDqUnpRLXuuPL0q14
	 Gf+nyio9IJPgjTo6KJVYWzffAUyHM+o42NDEsTxjHq3loriOvMqNOzPvjJtd8BMoRq+1r
	 y7CYWug7im54KFBJKn5b+JRwff43c6P4YYFXvgZEGN/HeFeIBhJNR5QRa1uiXclbydKQZ
	 zERVZeJ6hBjRzqpttwDJVtJ8+yFaWsG057ITgANRucTLI98MH9W+3qpk243BoEnH84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oOc36NIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA941606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oOc36NIM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7E31F000D9;
	Sun, 20 Dec 2026 19:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796429;
	bh=Ca/dcYgtUqwBGPNE0eS7vk1wcDHyGSJYJ2KVOegH0MY=;
	h=Subject:To:Cc:From:Date;
	b=oOc36NIMKLTcMiJ7yB4NKHpfHieyMCKQnFHOLA/Qc5V684gGuqPHplh9GpUgQvAyj
	 0gMZpxge2DtNCd9LUl/gp3lTd4EGhIAqhFC1w2j3hZ5xWAvKFXogxemkSIc35zyUit
	 K/XjP8xvlVILt5C0CvvLlMYDyvYk8OK21zir58uE=
Subject: FAILED: patch "[PATCH] KVM: x86: Compute the LVTT mask on-demand" failed to apply to 6.6-stable tree
To: seanjc@google.com,pbonzini@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:51:06 +0100
Message-ID: <2026122006-bulldog-footsie-b442@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 534811e91ece8f5a7b75d59e9a48a96426c45b6a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122006-bulldog-footsie-b442@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

