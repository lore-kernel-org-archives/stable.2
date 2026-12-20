Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778109;
	b=qkyGbhddMd/kCwe6trYpRcl4BaGFRZ/89JpYjoK9HUxzOBvjgtJn/7lFK8SniVEOjrw3
	 tosBQcH4jCdkA4C0okzXvtjw67pGOdeKj4nBH7qAwyPqB9r8G44TNrGBYVEDUrTPmllzn
	 JU+CFRlY4VGAxWrtwGpMfg97PpWEssfj5rj7eIqdUaE+SDNndVZj/dcbYObFNu9Vvm/2T
	 XmY5Knh+LJtFtoSqY3m6qOV0PqFotZHqU9dEtrBPuhshrYgR2SJLCSLihhWsuq7ioyp9k
	 F8hIPKY1R82aPTwv033f2cnPCz5WmldD6l4cvo7IPQpNzythamKdp2e3bI9/6rYajvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
	b=irEVUTM+M3J8Eai9/o/0bZti1bTIyVegWpXZ77skRAfNt2uQScBAMC5bzbqUlnuL2QAa
	 CKGMV/+/PrPRdBAlpYJnLHPOCDvTnCJ4ANdRaYeV4JqXgqOcU6drxR4lFb7hldqwEMGVK
	 Tr5cO4qk8rsbN5lb3N1qEydlIB+/7X4cN2gTrs1ZShVKliIdB5Gz01qHhV/oTKB3ex0BQ
	 7qzbfPMOBDwMSxLfQOEIQhfneE88CmlAeDjuZygLx0tI5bYQyPoJfO0jDocM+KbkXQqvu
	 Pd3l7dy4akLHg8Zq6XehYY+yafj6BLRK95YcEqmvUshUsph0Qrq6DkRlw28t4F+v8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57017606A6AD
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57017606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsTTgaR0
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56030093250so51909041cf.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778108; x=1798382908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=QsTTgaR0AsgYCOnw+wdbjRU1Qt2yT959CRaQPTZAMmyixV5fUUzAmafMoQYa264IgY
         OqyhnkVb2WyfvuMIzh4EC4IATcbEKeZueHx+ENU6Z1WUB/6GZFElr1jF3OAnb7Z2F6cZ
         Mqo+e0cIQoNC03Q5K6X97SynT6TloDC0vQDn/KNNE/pztibEBwv+jnX8qIFtfypkYeUu
         TkhkKmatAMBDx3ocZf4lJYAqEgk8ZR+fd6J2SMwDC9N1OiSO7UcctxMkqO2/Jhco1NkC
         YOz/Jmm+v80trAI1xJX33kkNWYpVtAxigirUB2A5Fzog4hQ2h9FZj3+BZUlhwJ3+JmLL
         Disw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778108; x=1798382908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MqfKgwDxuqBlVBiiSbSSnplPXNkn+st8s+ZfO3OS8fw=;
        b=lczQJTao4rX3dxgGKCTyXh67rvKoaG1Z/D+g40dPy9LVJWxCikhPxeGnU3M2VMvG8i
         o+EP0AtZInKcPLEqWfUCpbkOVmOGCmUc3BCKS+y78RKuPsV9xx1qLU3hmndJCq32G3zS
         PD/BmvuclxgrXqSHs5LqN6VuZLbKqRKW1W/lhCb5hRQLp03at8mb9+1y9t99mLOyLYzI
         PcRl6WvueehWABLYVGychBO1ej/+yaJHuKH29T+g8VubYv4znULrj8Lkk7bjSAZLrqGO
         GEsBtGJ+ugywAuh0kMjxgW8YqVAyDUybVH4vsJ8u5xyGqEAJ9R7AUR0Winc3L67sm3or
         Dcdw==
X-Forwarded-Encrypted: i=1; AL+hErFuhePS2HsegSrUvY5R0cQffWKMkPVeJbGvUA6/MrZs6McZ7yyuqyjkIVFYxHbWtd8wCwluSPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAdZ8PiXEYxAsoIPzG6JkcTiEx2dX1KpwT8MaoUk9XVVMNwArC
	gV1hpZf7ac5+YjzTpjKNaf41YxD1laBho9Si7X7pbHPHVVs3ZI7V37CG
X-Gm-Gg: AZFdTZdUsq3EfeVOKjkc/03+pKdq63rq0+Cqmn8bjF6anQugsKXYrRJ1XaBGM+BJbjo
	djRDbyb59nMFuSFEUpXQCSir4tieN1evzuyKD0ISBPVE21xfsow0bgzJrA373w2FbNpBVyc/vWY
	WsXdYnsbRwHnEQm/iovfOx2HMJ2ypSSE+zY3SIPGozTUns7OF+eJAmS+4aAk9M00CPqqumV1cGo
	i7vAOipjolKca8x1vh/qUg2rcCI/Xy1+PSsj8KZIhBR4yAglCECTX113lUV3hQ1fsEQj1xy2ky0
	abFjDKBNWYPW9XIW4kQyUB2y3dvTjxSDKSkxD8CyhA20GwbfJ3oksCBLqWq4XgOBIlZ0cn52+Lu
	s7pQmhize56yXt7LD86X3TKP8dlYmTOEVoSA9y1ty8/Ag24w7Qii2LTlJsN3778on1CyP1LYl/L
	yfMyVr3U5Remg+ndarzo35UTAy/D12g107t8i18p85BMjWifUMyA4IIyZcqPIdBtx1isMU9JRHH
	OIcmOktMilgwAE9PitcfEPghlJEvjhnwQ8MSWLp69FdmEAnAOdFJhRTscJJkHBvVDf5b2J+p+q7
	M3GDSpuhGvjmCJMRJdJp8Pf2u84eTrSuKL/KnEm6ehlfKHiD2GzcoeJ6IK2d5l4cRjf7U2p8Nfr
	ReWDuzOB07BT9Rd0mzacOl2DF+A==
X-Received: by 2002:a05:622a:548:b0:560:1f7b:71d5 with SMTP id d75a77b69052e-5606c4883f0mr70763941cf.57.1797778107920;
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm26378041cf.22.2026.12.20.06.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:27 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 17:48:16 +0300
Message-ID: <20261220144818.1169-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220144818.1169-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 80857efecc07..e6affddbdabf 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

