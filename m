Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463989;
	b=tRzi8GQxb0rvdaP9VxQ3hkouDHT9mXQCX5SXjiiI4h9td/Ipg//coVGubwjDynokppoY
	 mJHL+wbSJKZlUjiekZnz1XUbcUXVJqX3qskFj3kkRzCUacfkfWff6/dLFT9jIJmjH7M7c
	 H+JT27/G6VAdt0ryRRcIbcvhcGywmsd2axiNLBngLTeg1w9wExRfD73AEr/Ko3Ez++pJa
	 njKR9phdIo5LWH++2QTd7fVjLqyzv6ribEqadI7Vdx6EZDSGlk9iZ/JLvhWBH3fxo9pHm
	 9pZC1OQzhJOsC2vOnNq4vM+fh8CAsCgCPTtlRefiXumJtdSIjSESNnyuXyP7Z9QUUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463989;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDnxPXQeVWsMf6e+JU4WLIF0wtrJ4vmJOP9slBIMzmg=;
	b=vmiH9cAhWUnAWaymvRLHPiXwdTAIO5qaRHewjjYvUCcjjsVJH7rRex4wDTNvK9Ubqk18
	 EBCyrlHfh3LWv9LOSt+63plfaNerkDsquiuISTk6mUttYeCd+QmQYs+kb9yPsKspWFHu2
	 JZFrt3wmcz8jFcHtxj636hpaz5HlMmEe4Ag/L0adglBnkxnhpojiQy9xSs0BnxMPqMazU
	 Y8USB9DsorQIL1pdggY0zXBMNEx694e4+Vft0ebzwqGMGno9yXpy6hKe/tzwqaSbd6eUG
	 q5gdEQKHU/XXQV7Rm5OSsG9YSKhXjli6vTV+5/KUFW/NR8YfAFghYk07zkoGP1LHi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxdSyiMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AF8606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxdSyiMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8951F01566
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463988;
	bh=tDnxPXQeVWsMf6e+JU4WLIF0wtrJ4vmJOP9slBIMzmg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PxdSyiMDwbjUtwmZno8etgfLLS/us/A2fIpysP7RsDLHCiVrhn01mYVdOAMxqN2V9
	 bhp46OMEzFCmcTGp7RitZcPOx7DgBFYFBbdy89um43B0W8oiVSeHKk56qNpZRzXABf
	 qbGMbM719q4E6wo0lxKFQF8M4F3fSDhWY8vpKAW6HBeT7g3pTSdxCzjdMUnm1fFeYP
	 Cj9nNA2CU6/AtTtOjiuE9GgfPRRnEUT6n/TJ1C/Xu3E++Tq08LqvTF7BnAmY6jUe8q
	 JYl9ju1Oa43guRQzrfUlfcR4+byLOYDDO2bw35TuCXK0n5CihrSZQXDeVBFrclKsHL
	 2uKUPo99wf4iQ==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c567aacc198so34335866b.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:33:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFxea4ayYRhdCoZMIGO22qB82NuHXUjdVgGN7es9Z3fTxiccLfRCcwPT3G7OpOGGk0QYHAVpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+BOqHpsNsiAGCByrBjEwCryaLG0oYT2dhE8/ywj0ZpDpo5zdp
	cEt8cNWebuPq4Ac1C2r9nrPEqJsGdrv0ChElBv/DuoaogrzMJMm0JNV+fjwmsltnjyuiLfHvEvz
	0WQ16x3QpOzLV4UAygEEOIHJ7Z6pP4SE=
X-Received: by 2002:a17:906:794a:b0:c55:9141:f083 with SMTP id
 a640c23a62f3a-c56a3700e09mr1509866b.29.1797463987501; Wed, 16 Dec 2026
 15:33:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
 <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal> <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
 <ayMTsvQdRBc8BbS6@seanjc-mac.roam.internal>
In-Reply-To: <ayMTsvQdRBc8BbS6@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 15:32:55 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNbeEEP=kbqMZkW9CC+FZr4SHaKC5xoGwxZj6=mR1yP2A@mail.gmail.com>
X-Gm-Features: Aa3M54qwjFju8Gf_1pI--HN1b8MlsR_xSKdwBmbw7B77kdir2I7eIlWlrmj3HDk
Message-ID: <CAO9r8zNbeEEP=kbqMZkW9CC+FZr4SHaKC5xoGwxZj6=mR1yP2A@mail.gmail.com>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:41=E2=80=AFPM Sean Christopherson <seanjc@google.=
com> wrote:
>
> On Wed, Dec 16, 2026, Yosry Ahmed wrote:
> > > > IIUC, you want svm_leave_nested() to be reworked to synthesize a
> > > > nested #VMEXIT as the stable backported fix *and* a prerequisite to
> > > > the rest of the series (the nSVM) portion, and you'll grap patches
> > > > 2-12 in the meantime. Did I get that right?
> > >
> > > Ya.  Unless you don't think it needs to be a prereq for the nSVM part=
 of this
> > > series?  Honest question.  I haven't spent any meaningful time trying=
 to understand
> > > the implications, I just assumed that it's a hard prereq since it's p=
atch 1.
> >
> > I don't think there is a dependency, I put this as patch #1 as it's a
> > stable backport, to make it easy to grab separately.
> >
> > The bug fixed by this patch is that we don't do any pending flushes
> > for L1 if we force exit L2.
> >
> > Without this series: L1 and L2 share the same ASID, so the missed TLB
> > flush may cause L1 to reuse L2's TLB entries.
> >
> > With this series: L1 and L2 do not share the ASID, the only flush that
> > might be pending for L1 when force leaving L2 is flushing L1's ASID
> > due to L1 using FLUSH_ALL_ASID on a nested VMRUN. This is a much
> > better problem than L1 reusing L2's ASID, especially that I don't
> > think any hypervisor would actually set FLUSH_ALL_ASID in the VMCB to
> > flush its own ASID.
> >
> > So I think the effect of the bug is narrower with the nSVM part of the
> > series, if anything.
>
> What about "KVM: nSVM: Always switch VMCB before leaving guest mode" thou=
gh?
> That's what caught my eye.  Hmm, and to some extent, "KVM: nSVM: Service
> local TLB flushes before nested transitions", specifically the need to al=
so
> do svm_set_nested_state() there.  I'm not just worried about functional a=
nd
> correctness dependencies, but also the resulting cognitive load of trying
> to review and reason about the nSVM changes knowing that the underlying c=
ode
> is flawed.

I think both these patches are orthogonal to this fix, but yeah I am
not necessarily disagreeing with the cognitive load part. I will look
into the svm_leave_nested() cleanup before I respin this series, and
unless I find bigger questions to answer I will try to do the cleanup
before respinning nSVM TLB stuff, or do both in parallel and call out
the dependency.

> I agree that from a correctness/safety perspective, using separate ASIDs =
for
> L1 vs. L2 is a big win.
>
> Regardless, I definitely think it makes sense to grab 2-12 "soon", and th=
en
> do the nSVM stuff on top.

Yeah that would make my life a bit easier, thanks!
