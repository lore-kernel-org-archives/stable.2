Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786758;
	b=TuNYtZC7l3f8CDNuV/JcVtFDmL5O6eIg/4s+mozEo2cmqhUFva0J/Ey2oGa19nocGg5U
	 EODoGbEehULvDYtwdEMWH/R2nBz3mZPkF8c/T2yci5Le2p7hCDrem9z47NU8VsVItl2J5
	 8gIWovpk1nJ7mVgk77iTIPYeRfMk1FrK6V2b/a8uOZIk9YlTQC7EHrOxuhVgUYZuy2Aby
	 UpwzD+RuCoNoWRFWFPgsBwh8qFBEnzTOen4DDNCdo7e0K3VnHJ3Aj03OkC8+kyPO8sAlD
	 X2N1qakeGrCLddX3UqXQ39Jg3aWARQbsGXR+8kwHvzIkUaXlUQyZFcZEsZ106GYWyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
	b=zsl5K9pdlqH6X5ySp6zlrLfi29qKN9WljytlHlUKpJtKhf4qDnzVxgk6sukU/XoGtYDu
	 xs9tRxCo8adVZNSWlJ7OJKuA2bkywRWtBYcCmZSJZLFQFRLfy7jzQXp/V/02Mu9bD8hWN
	 hDsOXpJMqwijXXg9XS4xdEU5vr4tysQVKCpYpZXI1BZy09DFG4pAMfPSB1elfIWarsgvx
	 rNLmhiF4L7kIhh4/h/nxLtvPdwdQcoq+gyzAHaZ+DaVYdawpLXNSWITskwSl1z4QxgD6W
	 q0v7zGHfSe2xMxpwLasbzfggyLKqUsWHYAUusdYic/E8Hzqkh/zuqI9F799y85pJgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sz/rnDcg";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A27606A6A8
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A27606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sz/rnDcg
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92489d5040fso2617076d6.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786757; x=1798391557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=Sz/rnDcg2zpalgqmIjTWw6dHpZN3Abps6PoSuVhTl6SZW3tKb6G21hyr950fqLLbDt
         M4WExB6IXJJsOTQiFvEq4GYnxagod09m0ASVZyxY+vRFAbmf4VCdFgbz1S02o+1+ODvm
         eSQ+r400+EezXf62S85NEao6HD98gtJ73Fh0P0C+wG0wcC0wKW8lzrcORTH5kinVb/4o
         GjOlRrtVYfcVaduEBrsIUQ9hdq5xoAewXG50W+QJXSSlaUKt79W1diVuSy7G4lkYtLYi
         mKhwJaPIDqVvwXtHpqPyyfO+MGr4sJDh+iIbwHw7nv3Nfe5NGzocgNmp0IzKjhZ3YNDL
         Tn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786757; x=1798391557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=utrmfL3iVrdmAkEe++p7AzKUOFld15KLTh9xk6HSPcIQF2s4P6wM/BYTNWDphibFxu
         6HrxMUikP8nQxpBLBfLARPqDtec5Rnwmd7w08HuW3eNN842A3dw3XXEBvnTPB8zyJfso
         X2mSlO8HKWwOK9PkU6WW8tJXFe2hT5RSdvJVt10AC+tdrjFdU+R0BHLXGo2IOrT0iyva
         gbvSVOgdEkNYbNElgMNRHC+fCirLYjpSTjUlLoZgEQsbzb5l1O/NI7SROViWQ4TWtVcL
         5Ru7bIF4fDzcRcz8uh/S/Fy8f6iLBB0xazZEb0wGWIp7OH1qF/qeFGRyxxcu0XzYBz0V
         53cA==
X-Forwarded-Encrypted: i=1; AL+hErE/OT8gkX4ZAfbSW2Yx2eYCgfhIaFhL+/qwqC+pynU3rgCtARBb8puZSoCbP1nHXLh7NS0nSGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHumICoocEBIodZznh2zX1bFh8mxRRA75mnw035SsT3nUjEW5PF
	kNvLU16vRNj1QQ4w3JFRfFYDsYyTJ/Zm8N48bX8nYuiHxf+CS/Yw96Dh
X-Gm-Gg: AZFdTZe/O7s2Q7C4PaFwNPmsYjtqn9N4Y0w8rL2JNIjGPgMoOvCOebh5zhJOoGXQ9gp
	g9AQx1z4D9TI5AeMmq0T5MLV/HDJccSg9yYO13c1FGbuyDmJGV42fqV9/KrmTgqLl+ZDpKpA/LU
	l3K/4C24+IKN4iZb200flY1s6uG50riaR0VXHHiGZ1SFA07KTbHDIkA7FimyapDlJ2mSn3YVQY2
	NZ4aH3b49e/NHZznvX6UOfDD03lQNPX65aufQj8YCAoSxbNDJ35pT9XJp/ZTOTgspBn+5kYq9KJ
	a4fw5xAcBV0F1ZT6Ta1o/clN8BxOu2PanukR9i0muLNSzi5jUD0RSqj2v+bJy/MkCh5mHpUwL9a
	xrtzjqWsJ5JWytNaPd2KRlZU6buZqP9u9+MzwBERHtA9m7vegZba+vddG6LXFWkPE0GF4DBq4oZ
	FwXG/wdrgh9z2l+KYYg5IBV7L2yJTlu04AtYKYjlQ4ndj+6EDXblz3UCd/zNG2v1XWWJ8UF4nkR
	6Fg1XjYpb0f9JG9aonqh5cILzA0KrefwarUg3qRoVDuOjbmh4xrgAwJIj29VRNRpCLDnQMwOSnv
	pBXCPWKbWRfzVS6jjPmJ/HnEJeece72E0o9HVC3JMzT/FZIH84MJVPb6aahaSyQOIJUmeaYQ1qP
	oN1b++kdXYI1OqwiMUyv3Uzm2Sg==
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr25392256d6.48.1797786757033;
        Sun, 20 Dec 2026 09:12:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19464686d6.16.2026.12.20.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:36 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 20:12:27 +0300
Message-ID: <20261220171229.35156-3-ndokutovich@gmail.com>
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

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..65eff5793220 100644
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
-- 
2.43.0

