Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870373;
	b=Gcb1PQwGVwT7l71RHx2kGr5sRne1iFIa/N7H0YJZelpgZZ97+O/iwO+1j02GiqDQLMYN
	 9kQ6/jnGqlwOjezd3NGUxQR/fsOazILMApPrpwiw2iZqzffcS9kwlnNGPUiGtXMbF1d/S
	 n3aJYlPGxh7VIwv+jBCqZbj9ILRo2/vi1+ZMVDvxprlcYrJrHU3v+PLIAAiMO3J6Znl3j
	 cQQy2y96uFLG00kGXX/0d2dh/CwkGopuN3xXwYqLr4m7kMqe3R/5iaF/Ei3+GlfypeRVA
	 HJoiISl6iMwQ+oaXn/Oj9ZNZgRScQR8HYIugsjurxoqb/zN2B+J7JJp5zDEoap1k7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sNt1/tLC5p0/hvXZdWydTcncP0gkho2I9DhHL867UVo=;
	b=x2Ihb7080+sG90YBx8aYUHp3QfSlVn0U+jM97+HxDyr4z91G2XTiDKJK2pagtX5ggalD
	 zJi4hzrDf6HzSJKVpaTRtalDW2Orf1x5WJkLwyw7VALYC4zhYI/Jnl+fNA/UsxOOTtZ1/
	 qUp5S7iEyGnn2IGVn51X4HUdinbfTO9QIqT3/vcPZqSJMR0jXJAVx6v1N6uGjADrnHgyh
	 OibGy5yWY3Izi0wI4Vq3+5Z2o91xvoZPXW9XUay138kOTrrc9VqmEVkL30EBsrCV8OYRc
	 SSTpaVtaUaJLYpyM1i3KMCJelVq5RoIIZPpahsATk2FOteGbUg4HWAPt/jxvIqGJXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3N2MDQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C871606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3N2MDQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708121F000D9;
	Mon, 21 Dec 2026 16:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870373;
	bh=sNt1/tLC5p0/hvXZdWydTcncP0gkho2I9DhHL867UVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l3N2MDQYp9Nut7Gxz9AQHy1LdEIcye1u5LzKum8ZS+vFsZHvAGx34XdfI0my6GprV
	 ncc3IQ+UWNMNKq4nQlClI8Ikdg15VQAGDBrKZbxfhikrR4MB3r7JLoiqQCidOp+cVd
	 qB1Dc7ALaHrYtYn6zXIK0h6Pmm0pukkLvh00qXnU9QYVD82+bb/La/nsBWgOc0du6e
	 LhYz8bYnlVuDzm8LP6gPH8d9vi1+IsElnbrDFEVnIy9LUfqJAWrSyFGzHpI1nlZ7Vm
	 qQW0Ms18vWUgj0gSU4NjsoiF58p0Txjvi3ILcEoV0BCceYhb4TWO/8IAHK5dzV7BCc
	 szEvwcLDupnGA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] KVM: s390: Fix potential leak in kvm_s390_get_io_int()
Date: Mon, 21 Dec 2026 11:26:11 -0500
Message-ID: <20261221162545.315417-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122052-smokeless-subway-9869@gregkh>
References: <2026122052-smokeless-subway-9869@gregkh>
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
index d39884e63fa13..236bd607c5fe1 100644
--- a/arch/s390/kvm/interrupt.c
+++ b/arch/s390/kvm/interrupt.c
@@ -1798,8 +1798,21 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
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

