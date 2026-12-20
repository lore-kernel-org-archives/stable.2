Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795650;
	b=Gn5k0HCbeyTLnk1K/ZNBC2N7fP5CWFQ5c03KpmAXLiwp8SqswXpdLOkLVYizqYvamuK+
	 yRkVcDe0zT7HYsIodlQj9eZ06usXr41P1hhGdVkgUoFf4DPQmHt7PsSOuemaD5lgt5AqE
	 pqdqOO9METHagaG4dl6/dSuN0BWEFBo3iBA62oo+SYIuwlJijVcsJMm7rYWxG/o2QnGGm
	 to7ewcG/vFSa8YoszeXdu4W2RWNgeLiqfySH32p5TQ1WUoOtCpaK2WOz33CcDh7ak+esQ
	 Em0OH4EXE7kt5v+gFyrrUrdW7zBY/mhPQP+StfGiZkV4atN5x9LlO2tZpgReBq2I4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
	b=Byr3PgId0VPAD45q6yYNQPh60Pg2f6B/0LkIizcNrQYt/WO7v8Gi+NGNjKwOtm+/YeM3
	 EhVoDyr0evkl3GSlOe+J4bGdPPEMWW0dv5gLwERHmBq5bD8KVgCAfV3gCNbnOye8AXekN
	 lIaKo+oWSz3UiszKjw7k54kLhd7zOFSieweCBxO+qR0eZ+L3RuAthFhwJB9WyBgAEs7X9
	 T3cIzSHq6rzzfalFNVp2dF6JlLaj+SoYR7teXRyZfmeUPKO6uqR1UULlqJINbUlWNjcT0
	 26cd/jtUErsau/Z26VqYh4NLE7N04HjJhvNHJnc7f+fOTb4qFV53D7dXxbbnkGcVh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4DF606A33D
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4DF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2MVWwSa
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91c847584b8so25064696d6.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 11:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795649; x=1798400449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=l2MVWwSaz1dKI8b5maYeo0Ld/4CIIZYgH1j+qhtJKghqq4eMNvVAjfvLh2lhyp8x6K
         sYSS++YRFjs8egF+HYJ32fr/eevxuL89Myl8+ifLsa76pEzbxCRgAAzjdYJH2aiwsGKb
         nNAvSzxeP5+O7tgSwBXqNsSxGrtXGxrEoJlRq20BdI8rrnmbRfC704r/wRiuKyDfZx3i
         lWBEcrk/xpAQYjGPK6BkHbbKsldVYtYqXg4Yvf7QXq2FHXwqcvFCKiRU3fmIOYaPCE6t
         EOOXK7RK5Focym8MYw/0RIQu3pUrkrkRjLSeSYqekGhWUVFLTiObnCSplDNlctNadQmt
         XTHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795649; x=1798400449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al5UpEcqGkjIivUGvGHyPTTMHcEUJMLGFWp/GUWZOwo=;
        b=P068WXs+U18tV59wFVJxKNwIs2f1j+ikjl1AK2z2LY63BWHgP89y39+Pr3HilVapv5
         vBERmtayDUqHfYs/2iSkxNqDO+AE2l8A7AJu+1KiSqstT0yp4zbu8t/UkMLY8J8GOPez
         RAS151CJrCFkQhE3pfh984lVtueTUf/ZX1Fbg2LCssQJ6LmrEgazlgDmOlxvZXrbmqgT
         vWi0SVo+IKUtGpcJHDL6kPf8ZppWgTBcL8m/MwMBLlWCFxK2KIm5QQEeUZJOVlmU54Cp
         L88qJcKTqn3m7Lx6VplIBuIZl7qUyPohxJd6ZUlRO91aoAWVUIE29oQJJGdU5T6bzVZ1
         xXlA==
X-Forwarded-Encrypted: i=1; AL+hErFokrltqCqW/4B8fSdasCWLn7QIdU/o+UnyuIq1hEoVRFWIFzbMnji39k/qHgB4xxM7g4fdFDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzgmSYwwQUbNLrPpGP7Tyc++IVh8wf//xxV4wrmxIgUGaDarym
	Ks1RGhlg0slrza+gP7TQl6lEq2AgYY8pAsFHJHXb7Udwxcxeu12mBM4z
X-Gm-Gg: AZFdTZflRyCy+6A001n2L4+YVBOiUEVIM/mRz+xmEJxXSWmby1HeSR0BuL8dtQ7jZ4v
	3kRzIuy1WJ532BHCx5+EJ6pdx80APjBBAtAK0iUIQ/hgl582SgdiXhEktECArlV4vPE2M7CUFYG
	UKpqjFwT3/+vjQ6ejsVjbSVo3Xb1ldXYTo2Nt44aaAJ/nF+SwV0MblM6e2xgm5wAWruUYquF0OJ
	165iNfomdQvMZuqotvnALHgOxFnhKR31AK0PJb/CMCZJ+Ewz75pzbnEbB6X//xL/efed/yg03gG
	HHcvbtL3tL9ClcdlSc7CRmAUYyLukTxqhr4l/5AfHAfS8Od68fDPDxIvxOrXdPeCRGiQtX4cmpt
	xO3kJ6N7NWn/oCnEXz5TtHn8YxOPIIEdEW3dY9fu9kJ6MNS/oUJR8ZpqmMSLKaIJzavP/iOpell
	hw3RQotO1M/SrWHYxWtC1LRiB/oAK5DDsEqiMrO8hDjo6HAhopVTnCqzO0mCbSGj0yrIqahMJOI
	xAORoNDg7nGidIz2MPo3lh85VGlfHKTQqoKLlquGuN0KujqML1pZl7T7TdeZmlUr06Z2tfS0hTd
	bIrgmTl+NWPpdV6hNOunhNrj1CbIJh7tG+qmAajIbk1z6SBcOReJLZWP4S48jll7/TrB8KElvPu
	rQolIKhN1QcL0YdaHpYvbaKmfMg==
X-Received: by 2002:ad4:5fc7:0:b0:924:877c:19b4 with SMTP id 6a1803df08f44-924877c1d2amr29385826d6.25.1797795648719;
        Sun, 20 Dec 2026 11:40:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm38103816d6.36.2026.12.20.11.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 22:40:36 +0300
Message-ID: <20261220194038.58967-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

An SEV-SNP guest can take a reserved-bit NPF with PFERR_GUEST_ENC_MASK
set, e.g. for an encrypted access to a GPA whose MMIO SPTE was installed
via a shared access.  Reserved-bit NPFs are MMIO faults and emulated MMIO
is shared-only; translating PFERR_GUEST_ENC_MASK to
PFERR_PRIVATE_ACCESS for such a fault would hit
KVM_BUG_ON(error_code & PFERR_PRIVATE_ACCESS) in kvm_mmu_page_fault().
Do not mark reserved-bit NPFs private.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..be43c6ece2c8 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
@@ -2062,7 +2064,14 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 			error_code &= ~PFERR_USER_MASK;
 	}
 
-	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK))
+	/*
+	 * Reserved-bit #NPFs are MMIO faults, and emulated MMIO is
+	 * shared-only.  Do not mark them private even if the guest used an
+	 * encrypted (C-bit=1) access, i.e. even if PFERR_GUEST_ENC_MASK is
+	 * set; doing so would trip KVM_BUG_ON() in kvm_mmu_page_fault().
+	 */
+	if (is_sev_snp_guest(vcpu) && (error_code & PFERR_GUEST_ENC_MASK) &&
+	    !(error_code & PFERR_RSVD_MASK))
 		error_code |= PFERR_PRIVATE_ACCESS;
 
 	trace_kvm_page_fault(vcpu, gpa, error_code);
-- 
2.43.0

