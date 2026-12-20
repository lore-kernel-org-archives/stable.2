Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797066;
	b=VhDMCL7x0BGFBzJ8N6bv7heMCLXWAZu8OI8MuM7SaNtyELY/jdSpBvcImzm1w8GztTUB
	 kxcVkDSv3tx22LqoOQSht5+VoYisrHDoB77I6eUryy/dIsCSnHnQ5Uaytwyxn9Y+1iDL1
	 xf9t63Lb0GWHsFRGBzddE35Vhf6NRtrRrOxUs72zEYm3YjAdRXuufe/zLb3NZ9tD9rxSt
	 tcUMjNDP0dGl3bju9on527HZFQCbPShfxlezPSUmDVWkJzGL8JXkpcEn6JXBYjaNdUmFY
	 WpoFbcmeD8eghEoVNkzoLrNVFsslJDvt3sV83iyjbDS44GtOx8TIlEyRTfDRXb45Ixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797066;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hjKXqi9VmeIOLfjyCSbkUqCAYsfGtNaDmbLWISo60ao=;
	b=cYqLXHz9POVoOh3CSpGsrzSm/vNMr4ObjlwhhjlowMrxdcNwqx0AVHs69x+0KSRE7yux
	 J9+oS+sMH6lBj/MKsgAgQDOHhsMpUNP8UM/ug/ybZJF/SZ4kZdUFj2DNC56fsU5ozU0JT
	 dks0GXPmfWKE9aUEhdXCSl+d987gse+qt2qixWtf0rhG8OFgUvqnmgiriiJEMk3/pbhiR
	 DLkc4a9ro71NVzIqZmRfgztjcb8x6sugsJsS0Js7K9LK/zSNoHw9VcLn352HPv7X/XBdR
	 Ghlit/n9ERj/GiZhV39sPfhgL82VxXVvOc7aBlNIgq4xL8QkiBWs1g1zw8tpftX0GtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mmBE/gsJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307A8606A334
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmBE/gsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EEBE1F000D9;
	Sun, 20 Dec 2026 20:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797797066;
	bh=hjKXqi9VmeIOLfjyCSbkUqCAYsfGtNaDmbLWISo60ao=;
	h=Subject:To:Cc:From:Date;
	b=mmBE/gsJykytCRBP3A7+XE1eHVZdp22KuntEVrF/b3pc34kUhoIh8qkzdXlZar0wF
	 72ChVIJ97lm2tYwqFVhcIL8LGXoDBk0dpAaEauYC7KEpYzbtAkVgEhokxb31mjc1GX
	 27qtCDIdIM9pi9F6vrsu0eAqjFyQb3P9D0gXPtdc=
Subject: FAILED: patch "[PATCH] KVM: s390: Fix potential leak in kvm_s390_get_io_int()" failed to apply to 6.1-stable tree
To: imbrenda@linux.ibm.com,borntraeger@linux.ibm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:59:54 +0100
Message-ID: <2026122054-cannabis-peroxide-e79c@gregkh>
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
git cherry-pick -x a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122054-cannabis-peroxide-e79c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

