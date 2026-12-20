Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797063;
	b=jjlUPYLkVc2eH+hb0rN4sQY64WrAl6S6x6FH13jZ543g8gLFA6w37GonK04pI+zizVey
	 S1z2rqw/fR2jCLBLqcO+21TxBxvHlOwbhm49ocF/0xI7O9UvZd1yCHnEPpeqy772DA/wT
	 jHwVDcF8gn/5h++Bh7vcxmQcYnWSxomagM4CG6Qfv7AAou3dRgDix2VACbwBb4ExooOGw
	 N4o/yE7GzZ9wd3Ci+N3CN7kXZWOVnM0CzWhZ6y1JhKVqW3j/N0LuA2Oxm1mT+Ync5fHD0
	 dMvtK89iOds2wxdKJQRKYGGnFZcn8ZgQFPU4bgBqi/dQEs3eSwi+8Tr0M4VfnwsC/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797063;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sKrHecjEFqSy6IUh8gaTAbEkvEltL8pEdEqEtMN2hrw=;
	b=g+1hnLYF+PCRZtANnbZk2Of4Kz03tR880O/evuPPSzX5c0PceGSKH+lVUIR0c7Tw49Tp
	 52az4CtJD2lahmmuiXhCLVpLjBDzP4x6S9DdYXMVh83h3lccDm8trVChQ624VGvPLGvhb
	 wGg3XsVu1xtG4oUZ0Wz+2PqeJKi8tqJVLPRbisqa6mMMDtSBti6NJ1DhnoSuGDUzTlMeO
	 bXCzXeXAOcQ1TnnQ2FKAp6xi8gSt19w27xPLFKzlmIwXUzF+HRbjt28AoI+5IE9x8AjS2
	 Wscervvq8jAFcBrrF/JYAADXIgIMoEKsqlYejmAVT78XybcxOiKrNHArrne8P+xOD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vf3OGyfw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583B760A2616
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vf3OGyfw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B791F000D9;
	Sun, 20 Dec 2026 20:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797797063;
	bh=sKrHecjEFqSy6IUh8gaTAbEkvEltL8pEdEqEtMN2hrw=;
	h=Subject:To:Cc:From:Date;
	b=Vf3OGyfw15R4PKK3AlV/tldhQlmESQ4jWW3u2ma3jmtZBQa/JRR1KUfFc82VQ8W5N
	 y0Xfu1Wj2IOtBY/ds6Nt+zS1GMqacLqpXSGARColaAbXv+vSi9Co/vEwkvMiKuE8Dv
	 UrUEY+qfgPSS1gECQw3ehz+h9C1lmCAoy6FD0GNc=
Subject: FAILED: patch "[PATCH] KVM: s390: Fix potential leak in kvm_s390_get_io_int()" failed to apply to 6.12-stable tree
To: imbrenda@linux.ibm.com,borntraeger@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:59:53 +0100
Message-ID: <2026122052-aptitude-smokeless-8a3b@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122052-aptitude-smokeless-8a3b@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5 Mon Sep 17 00:00:00 2001
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
Date: Thu, 3 Dec 2026 17:15:17 +0100
Subject: [PATCH] KVM: s390: Fix potential leak in kvm_s390_get_io_int()

In case all of the following apply at the same time:

* a higher priority GISA interrupt is pending
* a lower priority classic interrupt is also pending
* the pending interrupt queue is full

then kvm_s390_reinject_io_int() will fail, the classic interrupt is
dropped and its memory is leaked.

Fix by checking whether the reinjection of the interrupt succeeded, and
in case of failure, inject the lower priority interrupt and keep the
higher priority GISA interrupt pending.
While this is technically a violation of the architecture, it's a
smaller violation than dropping an interrupt completely.

This is not expected to happen during normal guest operation, due to
the large maximum size of the pending interrupt queue.

Fixes: 4b35f65e67ee ("KVM: s390: make kvm_s390_get_io_int() aware of GISA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>

diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index df0f89b33147..9b3c9a844362 100644
--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -1775,8 +1775,21 @@ gisa_out:
 	if (tmp_inti) {
 		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
 		tmp_inti->io.io_int_word = isc_to_int_word(isc);
-		if (inti)
-			kvm_s390_reinject_io_int(kvm, inti);
+		if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
+			/*
+			 * The maximum number of pending interrupts is so
+			 * high that this is impossible in practice during
+			 * normal guest operation.
+			 * If this happens anyway, deliver the lower
+			 * priority interrupt, instead of discarding it. It
+			 * is still technically a violation of the
+			 * architecture, but it's not as bad as dropping an
+			 * interrupt entirely.
+			 */
+			kfree(tmp_inti);
+			gisa_set_ipm_gisc(gi->origin, isc);
+			goto out;
+		}
 		inti = tmp_inti;
 	} else
 		gisa_set_ipm_gisc(gi->origin, isc);

