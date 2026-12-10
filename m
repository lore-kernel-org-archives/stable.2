Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919497;
	b=AHq+Ewi02SGeXy2rYTUmKyrJVAzCQGlxboX+NhPBqqoHCf6LafBO0PljhVLdnrBZmGSL
	 KNge6SNOqMdR0Hl9lR+4qi94MhyGj3vvf8wDn0Tys2kZkhstjask8grj4TNm3GUZGnLUX
	 C1KGYsfstIcsBObCJDCCXg4699k61GSS78FD4CcAHk/6x38ER6H8enIg123XIOFywVo/6
	 Bc8xW73ZMwTlRAT7w9aS3g+e1wdbS8g5shJESY2UYUl3gdWUreWuf0AIF/ypVH2Gbuv8E
	 QAwkBAkMbuAejn+KSAWe43TV27Nr+3aLeDE1wv+zH54yBYZ9lGVRk/jT1oBnusgNAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919497;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DRKlD+W4ZlCKm/4zg1Rbix+44iZi6634nSwlBpkHwrE=;
	b=3OWQcIlkVvb9K+OfWr1srjpJV9FXVoMUXMslpzWHlMyxVB5a6D3r4KJKO55FOXwGUdla
	 4Emtt5fe0phlr1fjgUvst11lrW6xxbBSVXUztgGiBAMmfiJCgpQArnG+zxGlnoU/34jqP
	 OZq+VTLAxNzX+kS52HU35qFhbOiQutiGi3rbg19HMk2W77yaTDsvrXKQHF214LhaD/f3V
	 uHSLV+0UYrOc+x/Vz6dv6jolb55Er2WMR2I17lZKr6+aJGeEK/iaESQdPLaZj75v8XX1G
	 HqUhLQwASvzWvd7ZUq0gcslvPiLu6S9drnTwqwVMoARITQWE4D0nL3yd93zcIMyCP+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGLZOI95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89691606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGLZOI95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F77E1F00A07
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919497;
	bh=DRKlD+W4ZlCKm/4zg1Rbix+44iZi6634nSwlBpkHwrE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cGLZOI95eGy3IvNUkThCDDlp+2k4JQ8VWvmx//WHwAcfgU2UX3uSFRjgS+7tknXPm
	 X9rSeXS1X7HNojD+nlqBebZKoGzzeDeGr0JBt1NMSev8eIi/TkiIq83CfcY0gRoA9G
	 a7uiHnnrmVtuFpgYXkgY4kVyur8c//o7XAsdbUxfA9jOhq1kTMWlTJ3ABY2c7f5UFU
	 rYiHJykhUS/aYnRKEx+LNNZZzouau4dNtJCF9Gh8kT+c9wqBIE2Q5vjmxQNO60tjO6
	 oKhnzl3F2lq1DIxFj6DZLC1xkbdQs4iw5BghFAbzihLzLKTbNve+rzujLvAtAMuXev
	 3FsNFqKWzSaBw==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5587af3de8so371095766b.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:18:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFptBzx3Fq7Dq9x2ojc7sxkpKjmB8MwLL7RjJaAXyps/eo8iH5AMipJ99WO44bkkZLe1Cy6Tu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9PY/WOo0W4NBYtz3WuL/UKyKvkuG/s/ngT5UeZeF/svC2BeyS
	r8EudQ1QNLTdRZNH5cCd+Fb1ZxtXgdkRKyvOoWaK8oKEPtx85efTdcJW7Hibdag8HiYW0n/teb9
	7DnyqEmnDftbUCkfo4/3xI+bibLENrZ4=
X-Received: by 2002:a17:907:3da3:b0:c55:93b8:9deb with SMTP id
 a640c23a62f3a-c55964789damr520136066b.20.1796919496091; Thu, 10 Dec 2026
 08:18:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207180843.920630-1-yosry@kernel.org> <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
In-Reply-To: <axrNLG6x8tLxjYdB@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 08:18:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
X-Gm-Features: Aa3M54p5h19Tmv9CVQMaR2e4t5ex73yrfJIllMoVt3iROJO0RfnlcmDaNGslz18
Message-ID: <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:02=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Mon, Dec 07, 2026, Yosry Ahmed wrote:
> > Clear per-CPU VMCB pointers for an ASID in sev_vmcbs[] when a vCPU is
> > freed or when an SEV VM is migrated, not just when freeing an ASID.
> >
> > SEV tracks last used VMCB per ASID per pCPU in sev_vmcbs[], to flush th=
e
> > ASID when switching vCPUs from the same VM on the same pCPU (as they al=
l
> > use the same ASID).  When an SEV VM is destroyed, sev_asid_free() frees
> > the ASID and clears all the VMCB pointers in sev_vmcbs[] on all pCPUs.
> >
> > However, when an SEV VM is mirrored (via
> > KVM_CAP_VM_COPY_ENC_CONTEXT_FROM) or migrated (via
> > KVM_CAP_VM_MOVE_ENC_CONTEXT_FROM), the VMCBs can be freed but not the
> > ASID. This leaves dangling pointers to freed VMCBs in sev_vmcbs[]. If
> > the same freed page is re-allocated as a VMCB, the tracking could miss
> > that the ASID is now used for a new vCPU, leading to a new VM using
> > stale TLB entries of an old one.
> >
> > Refactor clearing sev_vmcbs[] for a specific ASID out of
> > sev_asid_free(), and call it in the vCPU teardown path. This covers the
> > mirroring case, since the source VM remains alive and attached to the
> > ASID after mirroring, so cleaning up the VMCB pointers can only be done
> > when the mirror VM is destroyed. Note that clearing has to be done for
> > each vCPU destruction, not on VM destruction, as that would leave a
> > window between the VMCB being freed and the dangling pointers being
> > cleared.
> >
> > For the migration case, clear all VMCB pointers for the ASID right away
> > as the ASID is detached from the source VM during migration, so it
> > cannot wait until vCPU destruction.
>
> This description and the two separate Fixes strongly suggest this should =
be two
> patches, not one.

It can be, yes. It's just that one patch will have all the diff, and
the other patch will add one line to sev_migrate_from(). But it's
understandable.

> > Since sev_vmcbs[] can now be written/read concurrently from remote CPUs=
,
> > use READ_ONCE()/WRITE_ONCE() for accesses.
> >
> > Note that resetting the tracked VMCB pointers is always safe. It can
> > cause extra TLB flushes, but never missing a flush.
> >
> > Fixes: 54526d1fd593 ("KVM: x86: Support KVM VMs sharing SEV context")
> > Fixes: b56639318bb2 ("KVM: SEV: Add support for SEV intra host migratio=
n")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> > ---
> >  arch/x86/kvm/svm/sev.c | 36 ++++++++++++++++++++++++++----------
> >  1 file changed, 26 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/x86/kvm/svm/sev.c b/arch/x86/kvm/svm/sev.c
> > index f91a477fbbbbb..d71856b8d3235 100644
> > --- a/arch/x86/kvm/svm/sev.c
> > +++ b/arch/x86/kvm/svm/sev.c
> > @@ -320,19 +320,30 @@ static unsigned int sev_get_asid(struct kvm *kvm)
> >       return to_kvm_sev_info(kvm)->asid;
> >  }
> >
> > -static void sev_asid_free(struct kvm_sev_info *sev)
> > +static void __sev_clear_asid_vmcb_tracking(unsigned int asid, struct v=
mcb *vmcb)
> >  {
> >       struct svm_cpu_data *sd;
> >       int cpu;
> >
> > +     for_each_possible_cpu(cpu) {
> > +             sd =3D per_cpu_ptr(&svm_data, cpu);
> > +             if (!vmcb || READ_ONCE(sd->sev_vmcbs[asid]) =3D=3D vmcb)
> > +                     WRITE_ONCE(sd->sev_vmcbs[asid], NULL);
>
> Doesn't this need to be an atomic RMW?  If the assertion it that there ca=
n be
> concurrent writes, then the READ_ONCE() can effectively get a false posit=
ive.
> If the "resetting the tracked VMCB pointers is always safe" is asserting =
that
> clobbering the cache is functionally ok, then plumbing in the @vmcb is a
> performance optimization that can and should go on top, especially since =
it
> sounds like that code is buggy.  Or we can just drop the optimization ent=
irely,
> which honestly probably has my vote.

I had it without the optimization first, and Sashiko (locally) shouted
at me for how awful I am for clearing sev_vmcbs[] redundantly for
every single vCPU being destroyed. I thought about it for a bit, and
naturally made the decision that you wouldn't agree with (as usual).

It is an optimization, but it fixes a "regression" introduced by this
patch, which is why I didn't add it separately. Previously
sev_asid_free() was called once per VM and cleared sev->vmcbs[asid] on
all pCPUs. Now, it's called on every vCPU destruction, so
unconditionally clearing sev->vmcbs[asid] every time would be
redundant for all vCPUs after the first one. Anyway, it probably
doesn't matter in practice? Technically we'll be pulling in the
cacheline every time so it's a small noisy neighbor effect when a VM
is being destroyed.

Anyway, I will happily defer to you to make a decision here:
- Keep as-is (and maybe add a comment).
- Do a cmpxchg (but then it will have to be conditional on vmcb not
being NULL, otherwise WRITE_ONCE())
- Just WRITE_ONCE() and do the redundant clearing.

(Side note: There's already some redundancy because sev_asid_free()
still clears sev->vmcbs[asid] when sev_free_vcpu() should have already
taken care of it, but I convinced myself this is defense-in-depth lol)
