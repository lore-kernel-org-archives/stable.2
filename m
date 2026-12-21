Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870711;
	b=pzGIFCPTr88qFHvdz/cBTF9L3T9AbGwNuz3P2fOO+S36437Ru47fe3BOP0mumUjmFSyy
	 t7quqIeYLBGRfoMX5bYa6Y7nCHRCf9zKJJZr+/M3Jz08cVgDeh/i3gaeMNj9hw1aqsJc4
	 LkK5R1BBMxSKlII6phPuX30o4Qj2b9Z/T/lsI45x9ClGvtYPiMkDcdF8NYOgAlJz8ah5t
	 gp5Xrm/Or56vYBSbHK3oEOmq65mQs5CXN1Kh8NwG/8jZW3ebsPEWnmUIWpgYo1Tk5Y5SQ
	 AFdD8hJ6nNiIhipdz5vPQKKYWRhiAiPyV/Bl0vK1eDXWpcI7fy9EceyUzlTuRMvQigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zixO97ORbdAtuQEvmsruFSn2dcMVo/oMnSSMYJu5jIo=;
	b=HMFuetfDD1nVUo+sg+N1Hgm2p6iPBzvUl4NAb1pXIl7aR7bfnAyGEwt9Zt9M/gKIbwAr
	 9Lg4ST5HjE2t5uHlyyWAz8v7CxMcdT+GetJqZIt3J1IGKzItoijcNvPsFXRckPmzKGD3T
	 PkL0i+mme5jsIwgoHL+mOXUHWXAMBC2ojmKAU3nnOQtNUwbksmPvB2CONqBLIBNiUN1zc
	 giIL5MhnUFjQVr7cUJzjiFxtQfKS9hv0qQ7gQUvKOCccn2JobfRqHqK5FmCryFzFaF60m
	 b2gbIWJ+5o2bkETjNcjgGQw/XqkWIzaIeVoTFq6nDPZSc9DjLG+KKUEpQM7X3FGAWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJZaxQzg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8288B606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJZaxQzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B35E1F000D9;
	Mon, 21 Dec 2026 16:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870711;
	bh=zixO97ORbdAtuQEvmsruFSn2dcMVo/oMnSSMYJu5jIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DJZaxQzgs9sySQCtCztiyTUSMSkf4xIIyxBZfQBJfXzrFzWsRr0a3aCoBo+vKU/wk
	 KHUuZcSt2AuoeFr10EKNzBqBHFHk3q6T+Dc5EmMZYa1NSsAKuh7z9Igm3RYTg4t/i3
	 qhY3v5yQkxpYRFMWR75ipZo34y9QAYQsN/+Z89yMwbxgv5rxKNFP7AR1SrSCeSn+eL
	 aiiaq6GHJE4MdmtSKhmi6l39OIQfSPkVh/L15RY/rKjwoKznlie9KKfoqaOFOEEWpw
	 GRNoU5GCoWg1AbQsjcq8JUdEa7w15/jq8Ax8CBLNeCbM6ccAPNMLcKdP+X7mZpy0yR
	 TN30rX/WDuSBA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] KVM: s390: Fix potential leak in kvm_s390_get_io_int()
Date: Mon, 21 Dec 2026 11:31:49 -0500
Message-ID: <20261221163125.564433-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122052-aptitude-smokeless-8a3b@gregkh>
References: <2026122052-aptitude-smokeless-8a3b@gregkh>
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
index 1474a776efa3e..d9b3797449383 100644
--- a/arch/s390/kvm/interrupt.c
+++ b/arch/s390/kvm/interrupt.c
@@ -1805,8 +1805,21 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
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

