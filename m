Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870890;
	b=J/tMFTrUFBbEFO7doZeL5E8+cDhwqNwNBPo2HCOATElG5ZuR2vgxiIRb2tL8gNDujr59
	 8HlTE0G45ubZERf2nS1IM4smBonzcK4+zCsgpQfF7PqExaRbCKNQ/xt1mXReTRLZb2Kun
	 hbPMF8XCbvfr7ldk8AnwvlwuOhAd2MYsD1pqgLENpO5QWEppBqIbFF66jsIjJhG9LxaNo
	 J+h0rImEu1oNy/GXvuvHWJxYhF6ECnpbkQsfl0VLKb+KfeLeh+5w9OVPlS1OejffobHh3
	 z4QF0UasEJruF+PG5oU/rizDgkdpN6qOe/YW4l4KjikcRUY2pvMrRl+0nrSZT4UpUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x/gdyBzo8Yr+i+WkxmuVDxQy1CzzZWTu7SfC2fN+Zm0=;
	b=CzPdLjCYrkG0YgjezH+D2rWLxBp2wrcsBjDr2HLQE1EzKQkrqfQHyRaPgfZJZpm7d+07
	 NmEnR1k6ehCXywqBTl3RZnm75Iw8KedSsOZAqHn0dxlAaYYo6yDrNnZi7X0ipsxVZRh5p
	 z32rSx8WxjvCIC7UKovWQwQuCZ7NZnsjylzLFDw+pSonaReUnjrDD0t8/BGLj9x+InJ8g
	 19WelYLQRp02sQyQ626ZL/60Ap5c1RB/OHPYWZaO8hhQNL53rXruI04m+eV03vw8d1WP+
	 reOsFZdnQmAmbmRSHQmdHEHmWu9dBslRU2Ikb/bL4I/OHQX0fVrArxhS/oT4vuPBq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdjE5ldx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D4C606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdjE5ldx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3781F000D9;
	Mon, 21 Dec 2026 16:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870890;
	bh=x/gdyBzo8Yr+i+WkxmuVDxQy1CzzZWTu7SfC2fN+Zm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdjE5ldxNGZ3EPpTKy34nGVn9U9SW6gCzkrZuy7k6jZr8F3KL56ist5jsTjme2dGA
	 3S4MY0gG6QV/gaIN4H2fLx7X2O6HmHn6H1C0kTK/WvP//zYmUmEnR2l6RDKJ+8spa2
	 vzQa4pggSlyVuwbV0+Ud2SsvqitjdUp3NKt1B3bilMeQTQPIHkkwAwdfna2Pu1m+1x
	 55fb6RllcChDmk8wHxFRn2OIgU0PlFZnQ9enLijO7eZo4JFawXk9ych642qMwnBU8A
	 dHmL+1zGUGdRxr0XRscyxCr8Gx4Wi9pIZkVJLZpoEJY6SFeEjMRD7MKlA755lKQHld
	 QQ6PxbGUo/5AA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] KVM: s390: Fix potential leak in kvm_s390_get_io_int()
Date: Mon, 21 Dec 2026 11:34:48 -0500
Message-ID: <20261221163426.648288-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122053-chevron-zodiac-effe@gregkh>
References: <2026122053-chevron-zodiac-effe@gregkh>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

[ Upstream commit a6cc7c2a5f0a9e0a0e9d584ff5b4b7f760b112f5 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kvm/interrupt.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kvm/interrupt.c b/arch/s390/kvm/interrupt.c
index fe31bf352ce09..f7d08042f1c20 100644
--- a/arch/s390/kvm/interrupt.c
+++ b/arch/s390/kvm/interrupt.c
@@ -1807,8 +1807,21 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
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
-- 
2.53.0

