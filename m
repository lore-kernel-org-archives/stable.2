Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923583;
	b=rIxJnPCv/VPYIPeNKY/PgPq3YseLFawUhX6YFH+mfbtYSzprWqspg5eZOC5RUcJdGvuw
	 fB2fGyjDAH8Tsqb9VbK7VDCMVgXaJzhe7l1Um5d//LtBe8xtgyptmmgdehR8qataL9r5Z
	 AMmBJb7CEgxhmKmOvrJIBFyUvPMLNEbgbM1XZFEp299vK1v2CNX6oHSdZIXSTmyUahzuy
	 es1N1SdPOH7BodiXDSWCTrqSTDR38a7XmVgZJDovTf8yeE9iUvuurJkNj0EqMp7LAopC8
	 /LHZyFYX81CrxaiBHOTJX5rrDCt7lVn/borY0FtGQcmcEjQejUE7XBGUAaYjtrn9yKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
	b=bNo74fpqaDDLLrzI0IHCK5fd10K2TynBCyNQ7uaKdVO4ULtG3qV1sDt4Cob2BcSRlHBw
	 0b4/UMK8vhUs6WsvsVBf1h9me7b9T7If/ClvjLLEvl11oJtqGRgQUhOHOg43JdBZ2B0fS
	 YL4p//QOx7UceI7uJPUZSoDFO0vL03bwCSqYlPzVCJwW1K9EuymLBy4ooYXziceAAP8do
	 yfB8gYpTxTlK7Vtaa2rXrAlvG+4OlMEwHDynKvQ4W4QS1VSKSdGRAGEGudAX6V2QeUN4u
	 TMA3MCMKDJCxHf8Gf2dsn/xyBg6N5SZt1s8Tc2J5NVxD/zayXH0f376hxDrbRzOMFZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DyCdRuvv;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D58606A33A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D58606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DyCdRuvv
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so60447a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796923582; x=1797528382; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
        b=DyCdRuvvz43Vhup9OH8Byc/ViSFo23yQcODAnl35BfBBuyfalQNVLbBW22Yfj6YI+r
         jabtHV+qkQORuwZBU+i5eLpIVFGJ5DnmrVSJ+ytx0WNE4u1ETAafBfmQbtP9nrm5n3Zx
         lSPyvQFCq9KJf2RJ7bIHYGq3Lyt/ipEnMEsuUCtS9eDr02ETIM2byGOiRRxRSsxb+HnF
         bmmYKC/KJNARYj1mHKYamUMiEyb3ntNl1w4DHlFmnquNejq6GqGN65wkun4D8egLfJiC
         s9xjZBYABuQqqr62WmUR5G5T7QnoMr5F0TsaOYSCqmy/MAgllcb64EgA3vS37PcQbz7U
         knhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923582; x=1797528382;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQNUAoWK5dLO4rhZIvIzAn6vQUAR5hM+T0uzz3RC/So=;
        b=lnSsK46ELgIsr34QqmWtqnjaB0lHOJgXWENpjO1G0McU7NEsGOycdGqJ2Xc1h6sKdg
         GY4KmQh8xQtw8xawIoOU0oWndNTbFRgjqcpLQeB42sUJIVpc7dZPUcBPYQIuBlpTjN4Y
         N+hdg+6fPJTGJtg3FW0DzL9TEz5Gf1yDfDaYqdZTz2a3s+jOWlqnp7yAJ+HP69ru3s1x
         cL3qgH3h2XNup6/SXVOE5G+G2GiWLpyOYrDyJharVIoRdpnH+BVMiDw77N9UQW3QeTWF
         lgqIbo25NDMNUJzb6zhM6j756kWjiDl6A6TNZtVc+EeHUz/gJswtTHAscpU3+r92prAj
         oNEg==
X-Forwarded-Encrypted: i=1; AL+hErHgBDWJTiO3TFb73O0hKsW7330YAfoJa9YVCU2ox4KkXVjPcxLK9MtwTlw2YyB+nTHw/FHW9qo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pnfLzYB3F5Q1cz7C0hEPOLPwKbkOuj7oAfWlfzwe7CbcPEY34
	jjbzaT5IVQGOm6yDhgCGpHOlYCrq1deexpgJALO2y0CpSTR2Q5BwTbW1SgwP8vxV5eTPtUwANox
	a14WOzA==
X-Received: from pgckw2-n1.prod.google.com ([2002:a05:6a02:8d02:10b0:ce1:4595:4071])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:7f94:b0:3f9:da1e:970b
 with SMTP id adf61e73a8af0-41c5c7a22c6mr7929747637.52.1796923582291; Thu, 10
 Dec 2026 09:26:22 -0800 (PST)
Date: Thu, 10 Dec 2026 09:26:21 -0800
In-Reply-To: <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
Message-ID: <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> > > Since sev_vmcbs[] can now be written/read concurrently from remote CPUs,
> > > use READ_ONCE()/WRITE_ONCE() for accesses.
> > >
> > > Note that resetting the tracked VMCB pointers is always safe. It can
> > > cause extra TLB flushes, but never missing a flush.
> > >
> > > Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> > > Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migration")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > > ---
> > >  arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
> > >  1 file changed, 26 insertions(+), 10 deletions(-)
> > >
> > > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > > index f91a477fbbbbb..d71856b8d3235 100644
> > > --- a/arch/x86/kvm/svm/sev.c
> > > +++ b/arch/x86/kvm/svm/sev.c
> > > @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
> > >       return to_kvm_sev_info(kvm)->asid;
> > >  }
> > >
> > > -static void sev_asid_free(struct kvm_sev_info *sev)
> > > +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct vmcb *vmcb)
> > >  {
> > >       struct svm_cpu_data *sd;
> > >       int cpu;
> > >
> > > +     for_each_possible_cpu(cpu) {
> > > +             sd = per_cpu_ptr(&svm_data, cpu);
> > > +             if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) == vmcb)
> > > +                     WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
> >
> > Doesn't this need to be an atomic RMW?  If the assertion it that there can be
> > concurrent writes, then the READ_ONCE() can effectively get a false positive.
> > If the "resetting the tracked VMCB pointers is always safe" is asserting that
> > clobbering the cache is functionally ok, then plumbing in the @vmcb is a
> > performance optimization that can and should go on top, especially since it
> > sounds like that code is buggy.  Or we can just drop the optimization entirely,
> > which honestly probably has my vote.
> 
> I had it without the optimization first, and Sashiko (locally) shouted

This is why I dislike off-list review, even when it comes from agents.  I get that
people want to avoid posting broken code (I am one of those people), but 

> at me for how awful I am for clearing sev_vmcbs[] redundantly for
> every single vCPU being destroyed. I thought about it for a bit, and
> naturally made the decision that you wouldn't agree with (as usual).
> 
> It is an optimization, but it fixes a "regression" introduced by this
> patch, which is why I didn't add it separately. Previously
> sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] on
> all pCPUs.

> Now, it's called on every vCPU destruction

Why?  I don't understand why the fix isn't:

diff --git arch/x86/kvm/svm/sev.c arch/x86/kvm/svm/sev.c
index b90c5f14c1ac..90fe8355e378 100644
--- arch/x86/kvm/svm/sev.c
+++ arch/x86/kvm/svm/sev.c
@@ -3029,6 +3029,7 @@ void sev_vm_destroy(struct kvm *kvm)
                 */
                mutex_unlock(&sev_mirror_lock);
                kvm_put_kvm(owner_kvm);
+               <nuke asids>
                return;
        }
