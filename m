Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797055;
	b=BYag4V760lb8/rTjKDyfQMkOeF21mOGjuy+Q+q6H/0gOPmI2kk3C3oQUhBzVsUNSsfxp
	 ZPH3CowT2QsHp1Xg9vFKHz3oSODSdiwCYINOk3CzBSaF1r1TzZ/P/oN8g2FoHJ7VrTTYw
	 t02zCktUBiqpn4F9SE37hdh+s/ROWhILLP2rUFrGex3Cczi+wlDBEtdKeOYtk/X4U9yI1
	 bJ1LEEXYfCn+RnG/AS0B1FIgXrWUiVbf7H5izenZTsRNwhYI3mfB6svukrEnwXcFW0j5/
	 mF7VcjRAK/5rDCyGbht6OKdFhCohUrarLInpasQCJY3gVWev2UYLcUT3NwQ7wcxlDWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797055;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aLj4Bcb8gUOoyoZ1KddPzjTIIod0lTfNFTZr4b7W0Do=;
	b=KQ7IJLLlySegJQK69T+eMsohSDAU9mtEId5IhQxqTIn9s9EFqpZeAV/9zjbu8UkVE4Ei
	 7RuzadyLWMzy9e6QWHiPQGuXCzCSVRQ1bfJ91apN2xaCTGoD3KLzYxLqHOu8Jfum56YSj
	 VMSaWkYWX/Bg321y2kcVXdbdlYMUjKGLsEM5oIUHf0wiWOa/5z1C3ATkIRlYuhueb2SvY
	 RyhluX7ZT9b5/t2GhhyBd5KIn972ifpvWidGCij31+DVDEGmTOFu/Gh7THcFC4XQVFM5m
	 g4UZBx2RXnitfonsiI6zqB47gbRFz63EnaDXtTEy1dvkdXHMWttnweCOkOhrceK4gnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iltMu+dW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4784560A260A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iltMu+dW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DEDC1F000DD;
	Sun, 20 Dec 2026 20:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797797055;
	bh=aLj4Bcb8gUOoyoZ1KddPzjTIIod0lTfNFTZr4b7W0Do=;
	h=Subject:To:Cc:From:Date;
	b=iltMu+dWL5QuTsdKE9VmnVRJ13lDrUMJGt+Wocv89V4l7U5WFraJRij/m7iFO40uZ
	 EkbnZXoWPcxLygvddHPWP+x2qB0dTNH5njYsq1PqsfTsfEldVU6fTCgByFpRCbNi0A
	 SfWle8yaGi3JzIaE6HVROhVA9JsvwdxQtRd/3k48=
Subject: FAILED: patch "[PATCH] KVM: s390: Fix noinstr for sie64a()" failed to apply to 6.18-stable tree
To: imbrenda@linux.ibm.com,frankja@linux.ibm.com,seiden@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:59:29 +0100
Message-ID: <2026122029-frigidly-snort-42e1@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 98fdfb5130f70a143a59f6f9c674e8901062c746
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122029-frigidly-snort-42e1@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 98fdfb5130f70a143a59f6f9c674e8901062c746 Mon Sep 17 00:00:00 2001
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
Date: Fri, 11 Dec 2026 15:19:11 +0100
Subject: [PATCH] KVM: s390: Fix noinstr for sie64a()

The sie64a() wrapper for __sie64a() converts the virtual address of the
state description to a physical address using virt_to_phys(), and is
called by kvm_s390_enter_exit_sie(), which is marked noinstr.

But virt_to_phys() is not inline, is not marked noinstr, and calls
common code that is not marked noinstr.

Fix by passing the physical address to kvm_s390_enter_exit_sie() as
parameter, so it can be evaluated with instrumentation.

The wrapper is now useless and can be removed, since __sie64a() is now
called directly.

Fixes: 57d88f02eb44 ("KVM: s390: Rework guest entry logic")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>

diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
index f7802600b3fb..c439bea102b1 100644
--- a/arch/s390/include/asm/kvm_host_s390.h
+++ b/arch/s390/include/asm/kvm_host_s390.h
@@ -696,17 +696,12 @@ void kvm_arch_crypto_set_masks(struct kvm *kvm, unsigned long *apm,
 int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
 	     unsigned long gasce);
 
-static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
-{
-	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
-}
-
 extern char sie_exit;
 
 bool kvm_s390_pv_is_protected(struct kvm *kvm);
 bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
 
-extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				   u64 *gprs, unsigned long gasce);
 
 extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 264db39ad271..b62344cdd0cb 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4749,7 +4749,7 @@ static int vcpu_post_run(struct kvm_vcpu *vcpu, int sie_return)
 	return vcpu_post_run_handle_fault(vcpu);
 }
 
-int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+int noinstr kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				    u64 *gprs, unsigned long gasce)
 {
 	int ret;
@@ -4761,7 +4761,7 @@ int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
 	 * tracing that entry to the guest will enable host IRQs, and exit from
 	 * the guest will disable host IRQs.
 	 */
-	ret = sie64a(scb, gprs, gasce);
+	ret = __sie64a(sie_block_phys, scb, gprs, gasce);
 
 	guest_state_exit_irqoff();
 
@@ -4811,7 +4811,8 @@ xfer_to_guest_mode_check:
 		guest_timing_enter_irqoff();
 		__disable_cpu_timer_accounting(vcpu);
 
-		sie_return = kvm_s390_enter_exit_sie(vcpu->arch.sie_block,
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(vcpu->arch.sie_block),
+						     vcpu->arch.sie_block,
 						     vcpu->run->s.regs.gprs,
 						     vcpu->arch.gmap->asce.val);
 
diff --git a/arch/s390/kvm/s390/vsie.c b/arch/s390/kvm/s390/vsie.c
index 426724830c58..552046ee04d0 100644
--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -1217,7 +1217,8 @@ xfer_to_guest_mode_check:
 			goto xfer_to_guest_mode_check;
 		}
 		guest_timing_enter_irqoff();
-		sie_return = kvm_s390_enter_exit_sie(scb_s, vcpu->run->s.regs.gprs, sg->asce.val);
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(scb_s), scb_s,
+						     vcpu->run->s.regs.gprs, sg->asce.val);
 		guest_timing_exit_irqoff();
 		local_irq_enable();
 	}

