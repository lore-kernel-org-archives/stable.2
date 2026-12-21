Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872172;
	b=iMenA0ukp55F7vWIQtHIFh5IIeZFVg3ojwCccZACbiZnTSBfLMprTc7OMRNyP9cUaN3K
	 qJFxJRrWhOFJr4bxJPITxbZzjZMKDEw9G/KmXLiafcjkba5Mfam9P4ShmOrICOqqJfxWz
	 chP5I7uv1eTfWAMJoAjaDSNssjMQKv8RqRJmQ+BaixWbpwkvYNq3gFoHmv40S0UkG6kXg
	 qbCTT2UZ+UdMutTg7Epatqsa9o0LveC/XX1brxsy+pXjRmA0BgHWY6j7tTPSkcfjVzRWJ
	 /vHxZgzwJqjN5xVLbkGWIUwbj9SFzGy+30maCSIppcA4bBLpsdXTw+RGdflYpCCNNmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b97/kN3QRGAlxsAPg+UCvoHeoGaCA5gci/uUzBKLEIg=;
	b=SnWfiYfC5EyfIP3ZZ+MBWD00LPkqLi308tg79IJHh7l1Y37s+1hf/m10KAqEvIx5dQyS
	 nF0xfhWPEd9blO+Gz35y9wmg7cYB+mETAWFDIGSrOMLN3fJ/j7PSgdltpXMdK5EfgigwI
	 E+JcSNDTNAEIe2hDXecsxbX3nSN7fZoMicjN8YCDLvlcO9L2gKif4ppaXHyno3TXLczaG
	 IU+um+uwG9UTwiIxyeUlqTVnd3NhWAmFbZ7ELbHSxud35M88GEYwotC3E7T7nJ2Iagis2
	 1aG8f1lZqQ3osz12pO/XlzYu26yGBHVZx3B2217jKr89E7jcsVtxh82FQ1dRXEcxGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A71811f+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D39606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A71811f+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E6A01F000D9;
	Mon, 21 Dec 2026 16:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872171;
	bh=b97/kN3QRGAlxsAPg+UCvoHeoGaCA5gci/uUzBKLEIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A71811f+IHvLdLdUjMQB8XIxWeuqM7BFhj4PFRrw7c7T5vZgmVESAEoHvG3EVpwg/
	 hn9axZfT4f+BdFf1Z3xm3qPBTgtOS/wW+uxI7lBXRfgGPpwrtss3nTQAu48Twvi41r
	 oy6w0+k+sz4hryFHqYV+fH2FFUd45vGvaDqSM+sC462afT9GmP9UzuLKVWWZmXmhAz
	 Pk7vNOweKTf96UOyN+r2HEB1GKVe3KXgkh6EA6JAI5GOsdCLH1eYZ6xG0Dz/DstiGW
	 LFtvW3swn8dGN4W8zT6ctwm01RNgpfW2ANmf6ZQt23NTRK0QdseYOkVDxXKuHSO3MJ
	 n9kqVE/Gx5vOA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] KVM: s390: Fix get_all_floating_irqs()
Date: Mon, 21 Dec 2026 11:56:08 -0500
Message-ID: <20261221165552.768548-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122035-thee-suffice-1419@gregkh>
References: <2026122035-thee-suffice-1419@gregkh>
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

[ Upstream commit ae50d472225895e0d2a2c176aedf907ec1342c07 ]

When attempting to report all pending floating interrupt to userspace,
the GISA IPM bits are atomically tested and cleared, and the
corresponding interrupt description is written in the output buffer. If
the output buffer is too small, an error is returned to userspace, but
the GISA IPM bits are now lost.

Moreover, the contract of KVM_DEV_FLIC_GET_ALL_IRQS, which is the only
path to get_all_floating_irqs(), states that:

> All interrupts remain pending, i.e. are not deleted from the list of
> currently pending interrupts.

Fix by non-destructively testing for the GISA IPM bits.

Fixes: 24160af6cb28 ("KVM: s390: add GISA interrupts to FLIC ioctl interface")
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Message-ID: <20260812104436.109741-4-imbrenda@linux.ibm.com>
Stable-dep-of: 3e8d4c1f0354 ("KVM: s390: Fix NULL ptr dereferences in case of gisa race")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Depends on <20261221162545.315417-1-sashal@kernel.org>

 arch/s390/kvm/interrupt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/s390/kvm/interrupt.c b/arch/s390/kvm/interrupt.c
index 236bd607c5fe1..d1cc7847e164d 100644
--- a/arch/s390/kvm/interrupt.c
+++ b/arch/s390/kvm/interrupt.c
@@ -311,6 +311,11 @@ static inline int gisa_tac_ipm_gisc(struct kvm_s390_gisa *gisa, u32 gisc)
 	return test_and_clear_bit_inv(IPM_BIT_OFFSET + gisc, (unsigned long *) gisa);
 }
 
+static inline int gisa_test_ipm_gisc(struct kvm_s390_gisa *gisa, u32 gisc)
+{
+	return test_bit_inv(IPM_BIT_OFFSET + gisc, (unsigned long *)gisa);
+}
+
 static inline unsigned long pending_irqs_no_gisa(struct kvm_vcpu *vcpu)
 {
 	unsigned long pending = vcpu->kvm->arch.float_int.pending_irqs |
@@ -2286,7 +2291,7 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 				ret = -ENOMEM;
 				goto out_nolock;
 			}
-			if (gisa_tac_ipm_gisc(gi->origin, i)) {
+			if (gisa_test_ipm_gisc(gi->origin, i)) {
 				irq = (struct kvm_s390_irq *) &buf[n];
 				irq->type = KVM_S390_INT_IO(1, 0, 0, 0);
 				irq->u.io.io_int_word = isc_to_int_word(i);
-- 
2.53.0

