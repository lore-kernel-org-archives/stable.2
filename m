Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778106;
	b=mkePc5iRLDk39VnaL4lYzB/BCf56cJ/PCQqRmNXuVso4n54y9FIIQgk8Ke8MZ4INn0Rg
	 REYpQYCs9TB8jq6VnXDc3lit4C0B5QTzY7Wbo0XF8F/PnZY1V+a/fLYuGjCYCcmq4v84U
	 X09wml8id7FsseuNeeUVVeG704JD+pjkPXnjWwZZ4H9bxgThA4/Ei1qtD+YZ9cArNZiHW
	 uM4N/cmn0fwjyNez3d0CbPaAgFWRlFQTVXgd0y+VJn7XwzsGsxYpUlqFztkeMA0aUaxJT
	 8+SOiBs6Xmf4M5kTaYVieWZOk/5NMRSFVfhjI6FgP7PXySrBNCk5AYaMmAtzleMEdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
	b=YDywjgK3/vGCvWMjN/RP3ewoPGwPVhIPK2yVWF3nBjjiBv+mX0Q4+H0gMAeakIj2qFvz
	 fdkJ1EkNGcAf6v4jj5TAwmWL5i9bVwhzlKBHIxAPRxA2EEqFU1OY9iDXhqchlxdq3oaYH
	 hNBSHOBLITXmRsb+KcBoAkzxNSWI//DpIbncgcsibT0COCjhfbKhjMAWe65LPv4X/+qkY
	 ZDvLRLrOeQQe/dJRKg56LxdMCQwKaQak+kWS4xIveCp9LWyXrf55ftFCa9/4ZAdIq3FCK
	 zwEhTD8zYlSaUhyxRax+DqY6pmuIljf+17xgXK5MsX8U7Y0kAf1vmydOxNj4E6N4vHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56242606A6A1
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56242606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIo1Gx2s
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56076c6532dso7166291cf.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778105; x=1798382905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=FIo1Gx2sw7pAYW+4cuSeYFkiGALQVK4gPk8ypotcQUNwEdXd9vQaMKknBRw52kQp08
         1lDlwSTL+3aT/lHQefhpJGi9vonqoRA5be1UXkypm6Fj6jArkjr78lyVptjuVverlV04
         ApQxpacflMekcR5aDFAqxt9hjyf5yzZAODKMoAU/WCSM8A0LgNr6OmGEgF6xVizyExoD
         uJBfTZ2hBPNNW5OtWGsWtMigxkKOMHAbBDrh3PX9Yfqbk6EVC/1G84OmMBZ+4M9d5KIG
         Pz52/BheFHxSNxwrnoptekpthcLxWlXUmcBQ3FfcIjOqiyVXLtFfcjoq1kkoN1Ps0+Xe
         7HAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778105; x=1798382905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7ciDDJFIc+0G4lr/HLLcxxHeWpb9hksrqLDdVmvQ3Q=;
        b=0rN4Mj6wrA3SU4qavLMjG9Ztm0BbdZdZJnrb68NQqN3eLt1Yyih0tFR3C6Gy1LUpa6
         DpPOlRL4XpFrqFrBVaRbKb8s6wbUqAetuKpGVGjvJR725OCL3SK7yxE6QnyZ1yg2QJTc
         Il9yBRI/Lpm4HxGxfBERkkccWHcVVHmE5qy8RUdz+lpCbI/UJ1tbUEYepgqAilrH+c7C
         bZhT0I/urU7HuVQlsLD5dqANIRNM5IqXN/wi/yGRu/5xQDCZ3R2ygMIhXoV4Gn0OVuDD
         ubLec1QgffeergfqQprg02g/K0HI91UF4z1LabR5nXAKhrnqhxNLbrOOPbNKRAOjVBmJ
         mxIQ==
X-Forwarded-Encrypted: i=1; AL+hErHU+HO0vKWzD7CozayrGgDqJODDe4MXDt0zE2vAW5c9yaSNL0SYvzqLmwwCu+GPcaPHeY5jnX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPgUehOgBfc1ym+IW0yivR/F76b2VHIAwAazv8T9GVaaKKfSbq
	tdNZT66vX3nW1IyUI6DTMx6YlaCnSbMzwuow8jRE1+WXZcP6HVMqIVnC
X-Gm-Gg: AZFdTZcq7C0OCQzCmUkyeQUCgF+9DwU18XgkCQXgZOj74u+u+Ha75SyMZjCMkD7+0a1
	WN0PJRG3NSkwvsqYCC5+HZ4xIp3Sz5kz2vNwi3lPUvDv+CpmxOy5R3XSrZNsybX1bbrjSrUVcVQ
	B41Be5bHcBJIdgaGItpr1mPhcfvlnXhBKXi11bHpX1w9vQNWMHW/qVJiWzdRUhVGPudTDVrShDy
	PW3jlyWUq1Ljgy2I6v0Yu1yjm06/djgIA1TSFF6OuUpSCaAm/sVDFZ7Nhyi08PG+0fmdepPiG/Y
	+xK8e875dDNSZcjGurW/SvUBJ7NW/c+3UeJgMb9ocoPw7MxQh8rc5yB7YijisJSnpZSF3kQfBLT
	HVy1NPjyFXUemAKgOW6Nv5JxrLgXARh6RpEVw/vrKGUgaPbgnDx3UaF17w02szQMlzTjwsLLbIB
	VKd9kblxffiwFMHopM1tE+/QWvFxoxme7HQvvRIV/570uy2dF5Z78DiuEQKwPnnJ8Qd1CKrRrrj
	Bk1JkNvlGcBBkdVYAeAl9W18xjz0cCX/W4YbRyXUL3d07dwKuKCgKW4OR9NEYhzMOO0uyvQ3iky
	L5CoMXRZG6del1b/B/lc1iEExzh+UZw+OJbcdhzBa0EjrhQjGt/DcB5tGyxy03z8R+cWoeE/3MO
	Qz091k441Gu6uj2xkjF+QQHkXPlfoNbES1ZMSGfQXYFt3EMQ=
X-Received: by 2002:a05:622a:34f:b0:55d:6cfa:3e85 with SMTP id d75a77b69052e-5606a511463mr75994811cf.16.1797778105378;
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be10facsm11046491cf.26.2026.12.20.06.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:25 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 17:48:15 +0300
Message-ID: <20261220144818.1169-3-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in npf_interception() by preparing
the same KVM_INTERNAL_ERROR_DELIVERY_EV exit used by the VMX EPT
misconfig path and returning 0 to exit to userspace.  Keep returning 1
for other non-zero results, including X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..80857efecc07 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,8 +2039,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+			kvm_prepare_event_vectoring_exit(vcpu, gpa);
+			return 0;
+		}
+		if (r)
 			return 1;
 
 		if (nrips && svm->vmcb->control.next_rip &&
-- 
2.43.0

