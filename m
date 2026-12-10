Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918575;
	b=44sgf6k3goQpvQMz5lS3Is5/N3OVH7GxmZ1reYNHFj/trDYcbR+yvIXpL3MM5oZTce7N
	 qZpozaFzyYOsp4sGSH46SSMkmaim4mfwqs2gFJiZUxA+6VULFCzhDHfRlob55KPKK6nvv
	 XoUxGBjvVs4CXpA7WCqCXWyzfs+ApI02zUvAx2tvnGnI/ABLcj/Yp5jxc4EfDS9/kB30f
	 w9m+lGLMBKIC+no8PB9LMgkK40Fbqpv0KSpDohrcxJRHDG0Z9T5Lt7QtgGwvtCtDopoA9
	 UR7y2Xj10EInUD0ziCkZqFfZ423/4q+7Ns3NYh8E00OJv6idgp8tsqjcLSCM/rI/MTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CrNxTPAz+sV/9X9+cbDgcPyawHcIbzUe1KVpfVKL+Hg=;
	b=iVl8Q48bZjGLHNTQfjNig5yS1LMpY+cJyWsLKOsaYWZMm61dt4/bWPEKtbjM4xdx+d0h
	 s3wRM4U+oA6gzgKlnvVEb3QBU1anS9AkDZw5ZbaN14UIsIKx14ETzfWu17gl6DtERneKg
	 k0/a9tzgwpLofJBTfYOVdwR8pJ0RqO98M1ih+gJPY/Pmye4yH5n2swvSVWvzP9sIIvvrT
	 H63zP4dF+id+nkeZd0eMLStyrZGMMrd/mDRO80T+vkdjXl5JDXehoosuP2IyOcVFZMOue
	 RLio9ASstWzWndelb7XoyHerwzpTa1bC8jggkxUToW+08u+LpgZgWptC4GqCo5xAkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Sgb4Q8/V";
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26754606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26754606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sgb4Q8/V
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso2275188a91.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918573; x=1797523373; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrNxTPAz+sV/9X9+cbDgcPyawHcIbzUe1KVpfVKL+Hg=;
        b=Sgb4Q8/VVXfgtqWktYA3iTKgbh/qM8JYeJVr3X70fCXe/0tWuYahinX9r9krX4K3XA
         /A+f8+C/C08LnNWEVhyZlz8Mdiwo/GhinwkAI4X1/wpICQCD1Luv6ixsPr3OWPsxtRmk
         3h7R2vIU0knPv+Um1uf96UCBHZrFK3kEdMN2TKVJUadmyRYP5PmxnnWp/f1e/YmEHHqU
         qhOipruI7JkFNH84gpUr7lCu+Za4j9Syd2AzGRSUYvmIN/yqWV7RAl+fv21udBvuv5Uk
         VdE1qwbbXHixN1MPf1i02yov2bsYPAWICceaTLBzL9+NlDBe1gVv3YSGxLA83no/OUtR
         ZMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918573; x=1797523373;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrNxTPAz+sV/9X9+cbDgcPyawHcIbzUe1KVpfVKL+Hg=;
        b=S5mZnf3SHOuyKEnuQtn56UBBZw3W5TUa5phq5Tp0mwcJXD/IEleCybb0AxaeVATZZq
         AQoBPWZGgM/d/8NT29/wMsxRDtpQTU9Nuu1DwKIH79fGt4QXxsxi629pyWWkKNvzU2Ki
         sE/P+NDThUql6n5R8m3fGAHG2mVIaAIApijFfGZ0MXJrlJ2wQfA/WYZBYGVeDUeL7Fze
         cdJO7B/4fU5mteihbSoiJYbItdbNCz73Hih/Gcc2PhJRnlWLQq82/t8cHe1wj6jYmF6p
         bFbIozwf+B4icPwSBeleZTNCDB7MrZUYpcSiIJX9PfgkEWJkQAbr3IIKI4fnWBgTHa5a
         oIpA==
X-Forwarded-Encrypted: i=1; AL+hErFxTDc8f7eRmRdUidYNS7RLZeX49SS++k5bE0f5kyS5IQfKkkU8RBaGZ0F59DbyML5Q+YWjrEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7w92ZSyMlzi1+cKgBPsUZPldxXdaRpeeYLqXWbmt4b+ht7u/+
	6iI3Kqo3vEa4a6v9w6kVTrUFjducsSDiMoyH2hUsJWHDq9mtQVdSo/idDmyYkL+ocopO1Kk/WCZ
	C6AgV1Q==
X-Received: from pjua7.prod.google.com ([2002:a17:90a:cb87:b0:3b4:51c7:396f])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4fd0:b0:3b0:9a1b:b708
 with SMTP id 98e67ed59e1d1-3b86f39393dmr6317613a91.62.1796918573330; Thu, 10
 Dec 2026 08:02:53 -0800 (PST)
Date: Thu, 10 Dec 2026 08:02:52 -0800
In-Reply-To: <20261207180843.920630-1-yosry@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org>
Message-ID: <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Mon, Dec 07, 2026, Yosry Ahmed wrote:
> Clear per-CPU VMCB pointers for an ASID in sev_vmcbs[] when a vCPU is
> freed or when an SEV VM is migrated, not just when freeing an ASID.
> 
> SEV tracks last used VMCB per ASID per pCPU in sev_vmcbs[], to flush the
> ASID when switching vCPUs from the same VM on the same pCPU (as they all
> use the same ASID).  When an SEV VM is destroyed, sev_asid_free() frees
> the ASID and clears all the VMCB pointers in sev_vmcbs[] on all pCPUs.
> 
> However, when an SEV VM is mirrored (via
> KVM_CAP_VM_COPY_ENC_CONTEXT_FROM) or migrated (via
> KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM), the VMCBs can be freed but not the
> ASID. This leaves dangling pointers to freed VMCBs in sev_vmcbs[]. If
> the same freed page is re-allocated as a VMCB, the tracking could miss
> that the ASID is now used for a new vCPU, leading to a new VM using
> stale TLB entries of an old one.
> 
> Refactor clearing sev_vmcbs[] for a specific ASID out of
> sev_asid_free(), and call it in the vCPU teardown path. This covers the
> mirroring case, since the source VM remains alive and attached to the
> ASID after mirroring, so cleaning up the VMCB pointers can only be done
> when the mirror VM is destroyed. Note that clearing has to be done for
> each vCPU destruction, not on VM destruction, as that would leave a
> window between the VMCB being freed and the dangling pointers being
> cleared.
> 
> For the migration case, clear all VMCB pointers for the ASID right away
> as the ASID is detached from the source VM during migration, so it
> cannot wait until vCPU destruction.

This description and the two separate Fixes strongly suggest this should be two
patches, not one.

> Since sev_vmcbs[] can now be written/read concurrently from remote CPUs,
> use READ_ONCE()/WRITE_ONCE() for accesses.
> 
> Note that resetting the tracked VMCB pointers is always safe. It can
> cause extra TLB flushes, but never missing a flush.
> 
> Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---
>  arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
>  1 file changed, 26 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> index f91a477fbbbbb..d71856b8d3235 100644
> --- a/arch/x86/kvm/svm/sev.c
> +++ b/arch/x86/kvm/svm/sev.c
> @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
>  	return to_kvm_sev_info(kvm)->asid;
>  }
>  
> -static void sev_asid_free(struct kvm_sev_info *sev)
> +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct vmcb *vmcb)
>  {
>  	struct svm_cpu_data *sd;
>  	int cpu;
>  
> +	for_each_possible_cpu(cpu) {
> +		sd = per_cpu_ptr(&svm_data, cpu);
> +		if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) == vmcb)
> +			WRITE_ONCE(sd->sev_vmcbs[asid], NULL);

Doesn't this need to be an atomic RMW?  If the assertion it that there can be
concurrent writes, then the READ_ONCE() can effectively get a false positive.
If the "resetting the tracked VMCB pointers is always safe" is asserting that
clobbering the cache is functionally ok, then plumbing in the @vmcb is a
performance optimization that can and should go on top, especially since it
sounds like that code is buggy.  Or we can just drop the optimization entirely,
which honestly probably has my vote.
