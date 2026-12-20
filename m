Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797057;
	b=mbjZcj6k0K1o6SMQCra+g2GxtCyH4m18iC3nFAkaNfHibq4XPnDJTl97SGpxs6i/edqP
	 +W8pmcpG08nwLhNH9vrKNMrvWiC6P54hhY6RARadbtUwZ4ajokqjqYAp6XsdZUKtVOgmV
	 AvXNRylqvulQGuaWZWjQZclRQJQZn9i1271H0o8xAVvUdHokSsbyHhwT9RNsQfD5op0rW
	 nv+FxeQI95jhILBwS10szYW7/BZdhDq2d5jR8iQOrCt+RzqDJ03gASp93+GJbbvmNan4H
	 PW0VpOir13Wr10tYGSbCZErqOsLHOuTOHGC5sx7ZmxqnVXd2ZpPE26Ql7AJEmoSjv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797057;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xDdaMfyeHRM3DJsabPst2jh4yXdEDyFNpGvr3f3DxaI=;
	b=f4C2tp6XvRroxyikMDZgwqLQK/qRlSKNvw8tNv6VfQyvRq36aoCpw/GhlZq65MQzi1/d
	 E4CKNYsteA+xE/i6zV5OHnRxnJ5MrwxGNUAaB0WW/K9touX+WB2RVfolZaeov2f5hrOj7
	 H+1YE9st2xAFmhb0nlJDj1d8f49UNidCjgmo0RuNnmAgEBh7c9iQ5iDUNRbGirdNzLp0i
	 ugnhgvQY/df/AaxzRpPquHHV+df53tA+daHeBIuguDebFcUZk8rVQc4N+wOCQxh0oYk3c
	 zoeMtocl/Jcg2ZANCMLvfSge0vZIvtIhaiMLDScCxpIggSYbRrZILwj5j9SwX5WHPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RGO303os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB00E606A336
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RGO303os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E5C1F000DA;
	Sun, 20 Dec 2026 20:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797797057;
	bh=xDdaMfyeHRM3DJsabPst2jh4yXdEDyFNpGvr3f3DxaI=;
	h=Subject:To:Cc:From:Date;
	b=RGO303osnZrw9Z87Dp9BK5ll41EUYbQTHRpuSOPh3Sms6Wuhu6KwK301k3F7okVtR
	 pSU407qTH4kbhTpGLVEG02QksaEQe82909OeRiMbtBqIyAoXtoPOKr03D9ZcXt7xBD
	 gYsApxXwA6SYvXnSdQcTEx7LOyPedqGmvlLDYWgw=
Subject: FAILED: patch "[PATCH] KVM: s390: Fix potential leak in kvm_s390_get_io_int()" failed to apply to 6.18-stable tree
To: imbrenda@linux.ibm.com,borntraeger@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:59:52 +0100
Message-ID: <2026122052-smokeless-subway-9869@gregkh>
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
git cherry-pick -x a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122052-smokeless-subway-9869@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

