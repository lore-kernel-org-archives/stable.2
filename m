Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795646;
	b=I8xntdG6cClrcRf05hG3OKh3LMlDU3QaXYJq509ZQVjBLOG5wlaESKdAdbFGCS+jHjgw
	 tSInqcqaDJZP000HuJ/mULqBl9Va7tFJctcbR+nDyiIUYPiz2XsTLb68OJfdfzmr/QcqJ
	 nVFABYde7q+bh56PnVgKZiXu04g9u1ugCjBsx+bw4ABMLK2Orm2qLh0vieZTilIpO/Inu
	 QJtdNji8i9EXjbjm5YPlH1lHdk4sB5njXHpF/o1dfOlTt4ofqcf7RRjwb8aiCspZVJzk9
	 J1qJwHQawuzdOHlIpYm6fR9Gd2i3Xm5yM94Fr5xj11egdyIuQhyD8qdWTFVz2gwWMSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
	b=az8CMd9Ru0UyGp2ZLrih6rA7vcKT6bysGOHx/ETYz15s+A6tnA8jPzww+grRzNEApt+b
	 vDv515Sv3tL54q3p5kgjVjghkT7mjmYMMDbGOdgnNuSFA0XgZxy1jvLHu3hBrZgvtVJth
	 0hqZW4n43jXC0kmApF+EZp5lxtJ7UpQgczQ5fmanN2vNgz5OSxEeSEg0Bnd7oTQZ3CxxD
	 /hs7W33DD4UlQLxv4O3LYvX+FrXOjdQAg1zoTdn6d7OiN/RwKQlImMv3yWtsOgLljgPHQ
	 5DGva+i7rvwDuPlRWrwNJO6NK3mdlCoCT+djy3KEP3nifrHfn47sqlq5Cpw5febPeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF79606A33D
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF79606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txe7kBUk
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952643d2dffso158978585a.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 11:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795645; x=1798400445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=txe7kBUk2BxVPlj9KN2jwZ3clvRqKVWnIdBwBou3uZB2p5SdxixEHNJBSBBk8N/nkf
         YG07LmRTe1tw1JchdYa2kX2ElIKZb3mraSC6YfucZHPCVgjmUjLAEalbVGqHSvTJqNSj
         Pq9SMdNFkbtPi4DVKrbeFCeNa6VpatuK4AsDmMSO89mwmtUWjG7wes89nxVJ2p9ZSFWO
         rA3ENqRlksFkCGT6WlcODuh6Up7zXulOIGAOIzJ8mR+RjlYGRO1YqxIPKhLtUDEOwb/t
         ITx1EdRoMsylj08sv9Pf95DjhTdENKMi2M+cyTseSlQbFHDLKSXSsbbfJTu6u2k9jQvG
         HD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795645; x=1798400445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0xjnrhypMFfNhu5rADcFA8abtofuzXy1cqzk0VKY+I=;
        b=GMduG+Nv6dlwsxzlQ+JkEfbn2/zANJOnj1fQRTdYmCKc6RXFLxSMNgnhqRurtbuc4i
         2uIBbnshZO6GQVakGoxXQ5yITDP9LTBQaRr2BHvQIwMRMyGlN6278C408BEYU9664+0a
         d3ZAIDSJqnUNPUAeIc09UnOjHX4zouRWgWLeE+Qe4gxSIf6l5niKpPly15fuK4ltHMsp
         L1NU6pEpfsnIr2EyBhXKKCcq/O7nzR/2eka1GmgHxyVXQVg8g0zeuN2Jom71qvbfgTPX
         TfA5dV58y2cTKpkA/B5E6j3rdP+f58qVBLjobRY+gxjJp17rPLlJmUxj5oTrnAJM5Owj
         pTTw==
X-Forwarded-Encrypted: i=1; AL+hErGitaut7kjj/nOeu/lJvDH7laIZ/Qv/R2pFS7LwfSNtIOmWEvfMW6eIdKsOLrymh0Nu89m2cAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb+kKuOWieC6rbjEiyO0hJsj24BguhijxiFQa78Rg33UoxRDmI
	uPA44ARI7cjbuj6TJ32q6WFnOkUQNf8BxoQVm65AVY3W9qcJYchl261z
X-Gm-Gg: AZFdTZfaKCyHs5KXmLIFElGIp+OBvOnNH1U/Tn8U5jhzYFKo3J+swqpmseu63AwSCqU
	euX5u1/wAiP7VToJJO3gU1t9ru4J3SWwpx2gFtJckXVAtESUAoVjipDctpbBgXY0JM8Juf9pbGD
	Pn95lp8nVMWNLiWHsJeAIdxuwmFFMFjs9RrbfFls6p5XxlgUi6xWAq/6DaQuYlmJ0Z2tyjakRIy
	K075t56NcEs6isXWswlwGZwDdUgC1xxeFBdIqN0KmGbaDht5oArOxANkxAW7r5C0GJYi0SrAWH4
	H0oTVVxfScufSCtqLti7qdkvrskvS9ZbPjEUI9iiKdWxnvqDKYe1fzUmE/cocN7roVTmldx0a6p
	dNAQ2BXQJj7vFlIzSwDOP78n+aNa4HaWjMmr8yYliU0LJrhOVS2ecdY2zCNIjpoSXkCVGjvIbd2
	Qen1kSkwjxPRGLV0BP4WyqY6RJ7K5JjU0H+5jr89bHpsYeQDP3pMi67PF5++ILtpbEIPxX7HbWx
	axZyojpJowgUMO2O2rswb/W5TmoYf9+6gktZLgVD0eHpDUSeoh+TNIKa/hFEij4rwbWAKn/BiXH
	sOZdbYfrCu9GBALevmY+0JnlrXUgllQ9xKOt38KG5/L7E+Br2R3Y21Z79/yC+njRDAgZrfE2h0e
	nGuSxJ4HM9ImglQTh/Ithl3bOrQ==
X-Received: by 2002:a05:620a:538a:20b0:94d:ae2d:8a49 with SMTP id af79cd13be357-9520b3fccdbmr603919285a.39.1797795645312;
        Sun, 20 Dec 2026 11:40:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm397556285a.13.2026.12.20.11.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Sun, 20 Dec 2026 22:40:35 +0300
Message-ID: <20261220194038.58967-2-ndokutovich@gmail.com>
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

