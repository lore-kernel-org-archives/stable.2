Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145259;
	b=YFkKvP/b4eoDMlhf551lThAkuzeGhZZUY1hFRm26HDY+rYf5WtskbHBpI+hDvLULHuUV
	 NBkFFM5XT0GvCN5/h+UCPL57EpVLtc+hax1Jq89VzNkkgIzrXhAqojHOhseIV51AeA0+k
	 Iva0qNzzB1D6ZTgqVi+kGtRvEauIxFMWTJ4kc6R4lYXLyqqHqqDztRN7dMZEVAcITmVIX
	 Y9kbBy6ZMo6neVsHEIwwxnAB5aqWkfX4FDByZgx4AZPPv9ie+cuRxDLOAi/s07VjGe/Tr
	 rCET1LkMIBgNZrMIErwr7e2LZ+0HRQQvNumDAdEwvb7mis7/NzNWxej6OM4CLd/yALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iQiYxcYLFWRFM9Rl18ELYXX9SbGy3kL1hNw1KXQubDg=;
	b=PMPSDUJMetEB/w0K1CznvgF+EUy8PhKFJGdmML/76BCAE2IDHuLrJ8qhHzwd8woYI2yJ
	 9Z6kNwgw3mU7E3Vf5YqWlUqRgdA6lpFpYzZTP7Lkkmc5jVC9/Lg0v0LR+L0DrjyflTkyC
	 90OLUgNSRNwTSchFQjeYP9O4CepgWgxSUUEgpS+IQDFFfDCZcl8KVNDYYA3vSBLmO4qP0
	 aKSPzTqD54qNMAhE2671ctIV0oT//PyXKRHOS3SLs4vC8KQ/3EDBfVPdxKsfnDFXQpwFK
	 KEe8ZBqnxa6EwGPNvo4aNUcFQ3hOHXy+TkYIB+IopnLnsImGlLKX1kZXmxD7tJqgwzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oY1CnaBn;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F060606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 17:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F060606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oY1CnaBn
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so15250208a91.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145258; x=1796750058; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQiYxcYLFWRFM9Rl18ELYXX9SbGy3kL1hNw1KXQubDg=;
        b=oY1CnaBnnvqZ9kWmpniCe4jipH8PZzSTMJqKkeaNLa9Dgw2wHk+9okEEFfYBkRPFDs
         U0RaHX/cQPoOpzc2aI3M/WLDzaDQTYT/w4StShhB4zIw3lYf87/L1azcyjT0vlV6nvzE
         U2C8UXZUZmKkogR6BA06h41G54jleQadY4OQEXT6ifCqgMT9+9d5AO8RmzTbxKd3qjTb
         pmLZQ1mdHgfyB78x2aL3K+x8KsyLpdqbaDmOM7EZq9mAUtnihcllw2D/3G29GTc5ZIqr
         ZbmZiA4LQHKo3Zm9ncr2QHlx+BmV9LRjWc4ip9gFPxSJ4JBmHN2euuJBnCt+sgZIHkKd
         K1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145258; x=1796750058;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQiYxcYLFWRFM9Rl18ELYXX9SbGy3kL1hNw1KXQubDg=;
        b=TVoCiXiZ3gXzMJPDNstlvrtgtxYMdoz5mmUybUm7fNaJVYmQxaIpr2nzDeIB4pQQGa
         aXulFpILeGzb0tud1YaO02z9wnBMeCU5DFcldmbLw8oBznm+GAJfEXTXZp7AVufnrFu2
         M3ZBfF0CSJNWraaOGlANYFuX8s05ghG7hCIF5KLIuXlL2S38vuZqSra+X3SRxmkvoMic
         cglz0qyOhjN3pnzh6DVKcmYT8qsyHm0QexFUYKrtIFG9aafT4SL63FJjQuADfVWQr5RR
         Pajn/ESV4zW/nTAymo4Vxp2FU/SvdlvYNcFMJ92yFhW/KUyGdqplSYQlOfV6+2PHRheR
         2m6Q==
X-Forwarded-Encrypted: i=1; AL+hErGHv8vHOthC6nVY+jZx2YTdmS3Qo96ca7em0TbW50Pr+02pdjwfQMGaHh9Z7c/45w8+2g/HwXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3ANyVU7K2d8JF6y9iu6i4TEOcnYEwXK3S/0HbqDMbIIePDU36
	DK1MCmv86tVhQztfnfM7oiG09uvcPsK40qUZ/n6gCRBJuDVqEzuK8PsI9mabEHdSjJASjbTFn1s
	zXl5B0A==
X-Received: from pghg20.prod.google.com ([2002:a63:e614:0:b0:cdb:53a9:eb7a])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:e7d0:b0:3a7:3474:b1ee
 with SMTP id 98e67ed59e1d1-3b41cb3276cmr38111946a91.60.1796145257628; Tue, 01
 Dec 2026 09:14:17 -0800 (PST)
Date: Tue, 1 Dec 2026 09:14:16 -0800
In-Reply-To: <20261125182703.1694998-3-yosry@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125182703.1694998-1-yosry@kernel.org> <20261125182703.1694998-3-yosry@kernel.org>
Message-ID: <aw8AaM0HwfvUINaL@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/3] KVM: x86/pmu: Always defer PMU reprogramming on SVM
 nested transitions
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Nov 25, 2026, Yosry Ahmed wrote:
> Always defer PMU counter reprogramming via KVM_REQ_PMU on SVM nested
> transitions and EFER.SVME toggles instead of invoking
> kvm_pmu_handle_event() synchronously. The motivation for synchronous
> handling was to ensure to-be-emulated PMCs are updated before
> instruction emulation completes, such that instructions count in the
> mode they retire in (as per the hardware behavior).
> 
> However, since kvm_pmu_request_counters_reprogram() now recalculates
> to-be-emulated PMCs synchronously, and kvm_pmu_recalc_pmc_emulation() ->
> pmc_is_locally_enabled() already accounts for Host-Only and Guest-Only
> bits on AMD, VMRUN or WRMSR(MSR_EFER) would correctly be counted in the
> mode they retire in.
> 
> In addition to being a nice cleanup, this fixes an unprotected SRCU
> access (and potential UAF) when userspace updates EFER.SVME via
> KVM_SET_SREGS[2], as svm_set_efer() ends up calling
> kvm_mediated_pmu_refresh_event_filter() -> pmc_is_event_allowed(), which
> dereferences kvm->arch.pmu_event_filter via srcu_dereference(). This
> results in the following splat (with CONFIG_PROVE_RCU):
> 
>   WARNING: suspicious RCU usage
>   arch/x86/kvm/pmu.c:539 suspicious rcu_dereference_check() usage!
>   ...
>   pmc_is_event_allowed+0x27c/0x2b0 [kvm]
>   kvm_pmu_handle_event+0x365/0x880 [kvm]
>   svm_set_efer+0x16b/0x1a0 [kvm_amd]
>   __set_sregs_common+0x2fd/0x6a0 [kvm]
>   __set_sregs+0x37/0xd0 [kvm]
>   kvm_arch_vcpu_ioctl_set_sregs+0x3e/0x50 [kvm]
>   kvm_vcpu_ioctl+0x53a/0x6b0 [kvm]
> 
> Fixes: a02a25a65246 ("KVM: x86/pmu: Reprogram Host/Guest-Only counters on nested transitions")

I strongly prefer we fix the immediate SRCU issue and then do the more agressive
cleanup.  I don't want to get into a game of whack-a-mole with stable@ backports,
e.g. if it turns out there's a flaw with always deferring updates.

IIUC, it would be this?

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 3621f1a47d37..36e518df017b 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -577,7 +577,6 @@ static bool kvm_is_valid_sregs(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs)
 static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
 			      int *mmu_reset_needed, bool update_pdptrs)
 {
-	int idx;
 	struct desc_ptr dt;

 	if (!kvm_is_valid_sregs(vcpu, sregs))
@@ -589,6 +588,8 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
 	if (vcpu->arch.guest_state_protected)
 		return 0;

+	guard(srcu)(&vcpu->kvm->srcu);
+
 	dt.size = sregs->idt.limit;
 	dt.address = sregs->idt.base;
 	kvm_x86_call(set_idt)(vcpu, &dt);
@@ -611,13 +612,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, struct kvm_sregs *sregs,
 	*mmu_reset_needed |= kvm_read_cr4(vcpu) != sregs->cr4;
 	kvm_x86_call(set_cr4)(vcpu, sregs->cr4);

-	if (update_pdptrs) {
-		idx = srcu_read_lock(&vcpu->kvm->srcu);
-		if (is_pae_paging(vcpu)) {
-			load_pdptrs(vcpu, kvm_read_cr3(vcpu));
-			*mmu_reset_needed = 1;
-		}
-		srcu_read_unlock(&vcpu->kvm->srcu, idx);
+	if (update_pdptrs && is_pae_paging(vcpu)) {
+		load_pdptrs(vcpu, kvm_read_cr3(vcpu));
+		*mmu_reset_needed = 1;
 	}

 	kvm_set_segment(vcpu, &sregs->cs, VCPU_SREG_CS);
