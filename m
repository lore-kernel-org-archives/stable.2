Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786756;
	b=khnHh42vVYBncKmFnP9gqr66hbji+b5quYBgqY17HdfjjrdXls8iZz3a5x/vsXe4dtbv
	 gbTqkmaQ6fcnTDfAaYUvbxotL0eGGR00FDAO3VY+vvBSdOBd2fCYCV3McNT5DyKnJeoEr
	 pEFL/I36Dsl43KIpFbc6QxBGBkSDowjcjcWj1grhdwAkFuuUurh3dbjtkpTXtCXy4WKZk
	 E5ptgnY53ZN2iZdh9jWIzmF6s0uHoMBa+bq7THgNGIGqxR+xl2zGG6h2BaaNlm/PZkRjy
	 4AGtF4+UmQV13iD3bxC/9OmKsTzaX0ShiNsBqKgQd24MaW0SNX35971m38h94UPl1dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=0V5C+ClWRXdOvgRzF6dvbQcrOkZiDg8bYIN4AwdJm+Ph7NUFGPOG9ZnWuDlXARQ1sRCs
	 NbsLFP7QTfTHRjBfBklvM4hwPMD7X1XrLsHul0LtpsirL6zA54CO5bDidmza8xl9vs86Y
	 q++NDuR1hZrMwTxvisQHdriKlhXK0N6zLSWu2uJ0d11r/YRu8vzYwwS3Cv2Bzttx6h+AP
	 cCzrzjELlA5826Dw9TNXYSZ+G1NSrQDrtjmrv6oCOh6dEP4iG0JIO5NKux/sNAK+fcO9k
	 OYx+Fzu41PqL6KcUjWSm55DHmnRLN7tYCYE5LH3sjRVHjfzmseUBWBn34Uvh6VkTj2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24121606A68C
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24121606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euFpDPUH
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952e98a9400so85259885a.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786754; x=1798391554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=euFpDPUHVTlOV580M6+nR4GOnqX15qQABV+kU1jorSc+9EYm0R0/z2/aKDt2zC2iEK
         J0BZ3RndnC5l3EAyTJjr8pssfA/Py19nuuZIQGdtp+kay7Zb0FVpH7GnWfNZdfX/3/Om
         C2t3CckGlvuzig+EvTs+q/BIAKDV6Oq0XOpdVL8AvUx19lhmSDq/Rgz5/h5dpsZmovpz
         hksfZCH86zl8bws1WptPbb+czmuGT0WOWD/MgFZEwkvdgwkQSvRtnYP/ahnjjBsLbg3o
         AaFpdvuM5WHL0L9vv8IUeiORalJerXVrcxxeIvuw9RSdfT4er/lCHImwWCl88qZh0dfM
         d55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786754; x=1798391554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=Wg5cdZ8/GymrdOzSZJn/tUjUHN9i8htLo6wlADqJiKdC9Q4p8CrbynR2piHWiFrU+k
         +g7R5frTnzfnD9h5u9Bvvn5MiGZ7SaxR2c/h7o1b+Rb3pV7+T8enJy+T3BFzC/pg8VuW
         lZrzJjz7xTukbeT87nKyDuZlfe1mrcs4TNxIr9+/+3PF2F4I6yP95eKXgmvds6WlUhT5
         7V74SiD1DrpZcqP3yAa0zp6229bZUsm49EZXMaTrZGTLz9ZQ9I6JeN8OJjmTZ+z8AlNy
         PJDRAKz7ett8B3ry7grqe2AV2vKE6eZ7qYvXpg/pG5ohjxlIbpegzuC4yxJg1ALelS8i
         uuyw==
X-Forwarded-Encrypted: i=1; AL+hErEc4eDATCSqIdVKSwx5pETnxwUvioCvvdiRxoyna++BaN/a0tKwTNxv6LHclxqOAia2Uy1+vQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhLmv99cDMHLilvFfShyPp8ZrL9TNXzFZxnvZg26jkFhK0kzhx
	qC3/CLH4uCxClTtIrn5rXQJPtmsPv8yqQEnH/91ME6FQZyXeDbEcayKO
X-Gm-Gg: AZFdTZeH08iVLap9RCk9a55vqZC4du+QHCFIocU5lCZadDkvxmsNCNtj9WWmp08Mzdh
	4QsO3H7vIL4F8pmdCRCknz/ythFR6J0Qg+J6qQph2zD8EEuJ8scadQc6REJMi64jVnUyA5Hl2u6
	Bq2KRST+wO9dRxz0vQJN/GUnZYKxjMs8QUOrAcHawWHuI1RBvMsk971GskqZKfY9TciDlVZSkRF
	BKIVOyms4okL7cIUNGLO623KjN2l3nmFa12LJqSdxYhAVQK1Tn0W09/xLH2odtQ1VDxV16qWqqn
	K/pvLuC4olJVWmk+a6adcbLFvpXe5YCEvr5xtEAXeGCLI1u1bCKPGv1xp9r+0EkdzglVgUhR5I2
	82mm0FFaUCF2snBuyuaZbtfA+ZFXd4jNntUyihTAWTTsa7OgwLGpj28beHHNCoCBTypXo5pWE5r
	mLJT43ni9B9l+RGEtpQN7f0SxseL+/2a/qcPwNtcosYOfOHiTGXEgDdT01E6UvWdSQNO2FJ+KxS
	9kUs3AVpdkI3iueQdsE+0zsQOJstt19+rOSjw+IVa9PWViLo5NrC+lPar2/Y6yvHr9B9PUhQGIs
	i8JMu5Nn9AxMUHfDlqMgkl4Nku75o6ltfEiO27fHJToPcZxxgwk/fUp/F5rf+tAixThKGdkHzB2
	Mxs83nczyyfr53QzkHy11x7N1Ni1Mt6kcgBYw77dY4GL8DbGP
X-Received: by 2002:a05:620a:3185:b0:94c:ed16:1000 with SMTP id af79cd13be357-951de08a322mr856746585a.49.1797786754100;
        Sun, 20 Dec 2026 09:12:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15fadsm36823576d6.12.2026.12.20.09.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:33 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 20:12:26 +0300
Message-ID: <20261220171229.35156-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()"),
which made vmx_check_emulate_instruction() return
X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while the CPU
is delivering an event and the emulation type includes EMULTYPE_PF.  If an
EPT misconfig occurs on an IDT access while vectoring an exception, KVM
re-enters the guest with the event still pending, immediately takes the
same EPT misconfig exit, and loops in KVM_RUN without returning to
userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
vmx_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..a6724fcbb6ee 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6009,16 +6009,23 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
 	gpa_t gpa;
+	int r;
+
+	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 		return 1;
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
-	 * nGPA here instead of the required GPA.
+	 * nGPA here instead of the required GPA.  Skip fast MMIO if
+	 * emulation during event vectoring is unsupported and let
+	 * kvm_mmu_page_fault() resolve stale or zapped SPTEs first; active
+	 * MMIO SPTEs reach x86_emulate_instruction() which reports the
+	 * vectoring error.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
-	if (!is_guest_mode(vcpu) &&
+	if (!r && !is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
 		return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

