Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797077;
	b=4i3fe+g0VMbeS8yPpQQd1r+rEJjGt+DshHA6L85/FkEwlEl+uyLNFvW7dr4NV96tbxrz
	 DP3UMgCGznMIl91UcbbMnQCyG0YPOeP14xQrqFqr0oYUOQ4yF8ng7Ah+haFqeCXR6i0/L
	 J1HCZ8d9rjKVerFnDnDy/64EAAAHoTVSLJALpwwLdTka6bHlIwKCZjafHwOVzxvekbewz
	 MchJ4p2d/Jj7wZLfrjqApTt1wrGwMZiyB7efi/X3hP+Wr1GTXYdf74qdaXr0z6Ezadnjq
	 6Sojo21aQTHaqP2fr6ux2NPOBq8aFgKCrf6Sx3RMKdeyhbDIeGd/1fhS9CZZyhD1JgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797077;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CXKQB/B6rjqITSjaSDaThRh7ARGJJdSqQQJth7cET/w=;
	b=ngx5DcDLjHrxgLu4At+09sHVSARWAssSc5Mqh30gy/vkR7uKziQ0liBpoeUmZOgonQch
	 rgX8ZAymFq7oUGke23ULUlnWBd5i3mrHmLSwndkAwZtzGAK3r4a2Js+Q5iLZwP7qdVYDk
	 av/kodbFQeDP83MJCHWfpJRIDwGJFnUaSqpLvqPnigrxvL/SNxD89qDA3WQvwfLKv3J8W
	 fjA/brZTrBEItsBTzMWiaNEsN1bzcm8scJxy7n+D+n0oZowdNdmth3bWUq3LFO4+ig7yf
	 8bRMHcUvfMMu/N1i/W2/4meDFPijDR39Vc8JSdhoElGIdeLVLLCZtdoBckv0+w/vXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O0PnBhx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444E5606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O0PnBhx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F10D1F000D9;
	Sun, 20 Dec 2026 20:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797797077;
	bh=CXKQB/B6rjqITSjaSDaThRh7ARGJJdSqQQJth7cET/w=;
	h=Subject:To:Cc:From:Date;
	b=O0PnBhx9Znz8644vul77H2uQuMPaiR4GHYrZ8aBm09sF76Vwv4tkQEVIlzaT6CHpj
	 NsTpx62GqEOBxAe3/Q4AIdZ5odwAFHHoF1QWOgb3UfvdL/zVCynKqFzzdT+HfmZXbv
	 XqiXhXs4oMdrCYVfc1BSDD5HvM2GdWgCMAmWB5No=
Subject: FAILED: patch "[PATCH] KVM: s390: Fix NULL ptr dereferences in case of gisa race" failed to apply to 6.6-stable tree
To: imbrenda@linux.ibm.com,borntraeger@linux.ibm.com,frankja@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 21:01:37 +0100
Message-ID: <2026122037-flattered-mortified-f789@gregkh>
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
git cherry-pick -x 3e8d4c1f0354b759557c782f35eb410fc442fef0
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122037-flattered-mortified-f789@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3e8d4c1f0354b759557c782f35eb410fc442fef0 Mon Sep 17 00:00:00 2001
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
Date: Fri, 11 Dec 2026 15:19:09 +0100
Subject: [PATCH] KVM: s390: Fix NULL ptr dereferences in case of gisa race

When kvm_s390_gisa_disable() runs, it sets gi->origin to NULL. In
several place there are checks for NULL, but only at the beginning, and
no other locking exists to prevent the pointer from becoming NULL and
being dereferenced later on.

Read gi->origin only once at the beginning, and use the cached value
throughout the functions. This prevents the NULL pointer dereference.
The memory pointed to by the cached pointer will not be freed anyway.

Opportunistically fix a minor case of UB in get_top_gisa_isc().

Fixes: ee6a569d3bf6 ("KVM: s390: pv: make use of ultravisor AIV support")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index 9b3c9a844362..05e895798f4e 100644
--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -243,17 +243,21 @@ static inline void gisa_clear_ipm(struct kvm_s390_gisa *gisa)
  */
 static inline u8 gisa_get_ipm_or_restore_iam(struct kvm_s390_gisa_interrupt *gi)
 {
+	struct kvm_s390_gisa *origin;
 	u8 pending_mask, alert_mask;
 	u64 word, _word;
 
-	word = READ_ONCE(gi->origin->u64.word[0]);
+	origin = READ_ONCE(gi->origin);
+	if (!origin)
+		return 0;
+	word = READ_ONCE(origin->u64.word[0]);
 	do {
 		alert_mask = READ_ONCE(gi->alert.mask);
 		pending_mask = (u8)(word >> 24) & alert_mask;
 		if (pending_mask)
 			return pending_mask;
 		_word = (word & ~0xffUL) | alert_mask;
-	} while (!try_cmpxchg(&gi->origin->u64.word[0], &word, _word));
+	} while (!try_cmpxchg(&origin->u64.word[0], &word, _word));
 
 	return 0;
 }
@@ -1132,6 +1136,7 @@ static int __must_check __deliver_io(struct kvm_vcpu *vcpu,
 	struct kvm_s390_float_interrupt *fi;
 	struct kvm_s390_gisa_interrupt *gi = &vcpu->kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti = NULL;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_io_info io;
 	u32 isc;
 	int rc = 0;
@@ -1174,7 +1179,8 @@ static int __must_check __deliver_io(struct kvm_vcpu *vcpu,
 		goto out;
 	}
 
-	if (gi->origin && gisa_tac_ipm_gisc(gi->origin, isc)) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && gisa_tac_ipm_gisc(origin, isc)) {
 		/*
 		 * in case an adapter interrupt was not delivered
 		 * in SIE context KVM will handle the delivery
@@ -1278,7 +1284,7 @@ int kvm_s390_handle_wait(struct kvm_vcpu *vcpu)
 		return -EOPNOTSUPP; /* disabled wait */
 	}
 
-	if (gi->origin &&
+	if (READ_ONCE(gi->origin) &&
 	    (gisa_get_ipm_or_restore_iam(gi) &
 	     vcpu->arch.sie_block->gcr[6] >> 24))
 		return 0;
@@ -1712,25 +1718,23 @@ static struct kvm_s390_interrupt_info *get_top_io_int(struct kvm *kvm,
 	return inti;
 }
 
-static int get_top_gisa_isc(struct kvm *kvm, u64 isc_mask, u32 schid)
+static int get_top_gisa_isc(struct kvm_s390_gisa *origin, u64 isc_mask, u32 schid)
 {
-	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	unsigned long active_mask;
 	int isc;
 
 	if (schid)
-		goto out;
-	if (!gi->origin)
-		goto out;
+		return -EINVAL;
+	if (!origin)
+		return -EINVAL;
 
-	active_mask = (isc_mask & gisa_get_ipm(gi->origin) << 24) << 32;
+	active_mask = (isc_mask & (unsigned long)gisa_get_ipm(origin) << 24) << 32;
 	while (active_mask) {
 		isc = __fls(active_mask) ^ (BITS_PER_LONG - 1);
-		if (gisa_tac_ipm_gisc(gi->origin, isc))
+		if (gisa_tac_ipm_gisc(origin, isc))
 			return isc;
 		clear_bit_inv(isc, &active_mask);
 	}
-out:
 	return -EINVAL;
 }
 
@@ -1751,11 +1755,13 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 {
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti, *tmp_inti;
+	struct kvm_s390_gisa *origin;
 	int isc;
 
+	origin = READ_ONCE(gi->origin);
 	inti = get_top_io_int(kvm, isc_mask, schid);
 
-	isc = get_top_gisa_isc(kvm, isc_mask, schid);
+	isc = get_top_gisa_isc(origin, isc_mask, schid);
 	if (isc < 0)
 		/* no AI in GISA */
 		goto out;
@@ -1767,7 +1773,7 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 	/* both types of interrupts present */
 	if (int_word_to_isc(inti->io.io_int_word) <= isc) {
 		/* classical IO int with higher priority */
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 		goto out;
 	}
 gisa_out:
@@ -1787,12 +1793,12 @@ gisa_out:
 			 * interrupt entirely.
 			 */
 			kfree(tmp_inti);
-			gisa_set_ipm_gisc(gi->origin, isc);
+			gisa_set_ipm_gisc(origin, isc);
 			goto out;
 		}
 		inti = tmp_inti;
 	} else
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 out:
 	return inti;
 }
@@ -1889,6 +1895,7 @@ static int __inject_io(struct kvm *kvm, struct kvm_s390_interrupt_info *inti)
 {
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct list_head *list;
 	int isc;
 	unsigned long flags;
@@ -1902,9 +1909,10 @@ static int __inject_io(struct kvm *kvm, struct kvm_s390_interrupt_info *inti)
 	 * This is ok as the code will pick interrupts from both "lists"
 	 * for delivery.
 	 */
-	if (gi->origin && inti->type & KVM_S390_INT_IO_AI_MASK) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && inti->type & KVM_S390_INT_IO_AI_MASK) {
 		VM_EVENT(kvm, 4, "%s isc %1u", "inject: I/O (AI/gisa)", isc);
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 		kfree(inti);
 		return 0;
 	}
@@ -2328,6 +2336,7 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_irq *buf;
 	struct kvm_s390_irq *irq;
 	int max_irqs;
@@ -2350,14 +2359,15 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 
 	max_irqs = len / sizeof(struct kvm_s390_irq);
 
-	if (gi->origin && gisa_get_ipm(gi->origin)) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && gisa_get_ipm(origin)) {
 		for (i = 0; i <= MAX_ISC; i++) {
 			if (n == max_irqs) {
 				/* signal userspace to try again */
 				ret = -ENOMEM;
 				goto out_nolock;
 			}
-			if (gisa_test_ipm_gisc(gi->origin, i)) {
+			if (gisa_test_ipm_gisc(origin, i)) {
 				irq = (struct kvm_s390_irq *) &buf[n];
 				irq->type = KVM_S390_INT_IO(1, 0, 0, 0);
 				irq->u.io.io_int_word = isc_to_int_word(i);
@@ -3595,7 +3605,7 @@ void kvm_s390_gisa_destroy(struct kvm *kvm)
 	if (gisa_set_iam(gi->origin, gi->alert.mask))
 		process_gib_alert_list();
 	hrtimer_cancel(&gi->timer);
-	gi->origin = NULL;
+	WRITE_ONCE(gi->origin, NULL);
 	VM_EVENT(kvm, 3, "gisa 0x%p destroyed", gisa);
 }
 

