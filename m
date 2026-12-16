Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457612;
	b=sUkpvOC8yTAeM23KTs4Orq3A6Qt+QdUvPjPJWmoBUfdMgXC3wSPo5u3PsfhhfRytq4eq
	 PHgLL8WxBWukti/qO92TekLGLZ1pyRf6e/UWxY5pbGuznjuuK08kCoU18kbKlfxPXumJ1
	 0yA5EUg+oePVcHuNqEgOhoxxZnTNvthBzg7jMvCppMNj63T6IZWVZUPNBeiFa6sVupPMN
	 ntOI/TP/ZRv046OTHjyUqJraHaYp1URyUAbVnEbhtBX9emRRC2munAYQIdXjy2IPHs7ik
	 HXgHthCasown2RbtoOobMDDc2Qvm+1SCXN7JLVTgK6HgHDO6bgly8pEoKq8Zt8tcy4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=K9+XvaLanTld9JEo9w5JRxFvLX2MeVZwRzRg4JAJ+kE=;
	b=LfInNv7By+/62TT7a9vuHIvAhUHrc0ewY0ti4TYQuNkN+D0gxPquWp3D/UdOUplE0+VA
	 Abi/+yUXEq1l0ZwATCW9jtPV8WxtAFPCIYfXyLrpvvrXUH9EpJsnSGKb6Huh4jWuNKTNU
	 s4VEkFgjQwW4+dXT5yDOAFf+VRDA/pOCRkuyWt1/pTYWd/P6ukYM6ZldR5/jyB56QWYD3
	 6MbAYnuSMyQJO+r40ByVM5EbW6yYjCoxJdLdmJvfofhWvH19E7RTU4Vgeyzeld61mUlGv
	 S+mCk6YEUhAA97OHsDQWm+LvAMh6T3TRWxBp9QePdvc+XP2Qkx/gyI4abTuMqRoTqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KluUrc5M;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC931606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC931606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KluUrc5M
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so570455ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797457611; x=1798062411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K9+XvaLanTld9JEo9w5JRxFvLX2MeVZwRzRg4JAJ+kE=;
        b=KluUrc5Mo2ciBHP7zIydMTlj2vpuCo7wOwOnuQcPnyjXYaEa7spvrq5vY5PHU2KxGt
         l29dfgz01P6HHqiaOEoBlydvGNpn49ph1vbgZlANnijguzAC4CeiZ3LpLiOfxV9T5ksc
         OcKMssAxxCcRndSYgWCQtz/mhazBuHksq6x2Ww0c+3sAsDvsxbExocR1QtvakqaMDwm1
         RCkpK6SmhhQ0pDFSoCth+VOSH0JYsptxeF/pUcLATu/l02tL/W3l/6J8Zwlnrl2SZ+/0
         ISjGSueBXidAlREA8+mZTeYfEzTVACVFQZ85eBHbynReL1h7A182e+55z+XDBPDoBtyp
         rHng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457611; x=1798062411;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9+XvaLanTld9JEo9w5JRxFvLX2MeVZwRzRg4JAJ+kE=;
        b=JHCZ2wHfjhiEQPzp2sF3W2LcMMnxcpTgk2sEJSSbY0btWYflVP7pT1wh0vFy/vHQgN
         FCy01YH2kphKAMiHe8aTTQoaAtfjyHg2+i4YeFNQf1Mb42YQWVUJFOG2ZeQOi6/6Tm6f
         1ZguQsBP7ThcEuAiazLX0OXW715GeCtk3zrtPbVHOpiT5gftdojPOn9jc7fBdR2d5B5i
         xV0THfKr5OlqrCtkfORA0CdMw7YLDTbmxW0tqZPUIh3IWwI5/feXM/QrsrQ2gsBxLoBB
         LGathguY2JnE/IHb/mLctG6UzyWKJO/0LKrXhQ+YOJo76w/96OCemYAbOcYNCwTNjlUc
         Dd5A==
X-Forwarded-Encrypted: i=1; AL+hErFmgnj9ZdzFg4ZNSRJ5anDQwOh0r6p5dsiFHQcl2VKQPbV0A1x486G2hc1nqh1bjkKxkNPcSvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFwbeKPsq6obPgpb8ZXaOWBskiw55aUtwpGwoKYmaYkH7O0pa+
	g9+GwK0PWoXTb3CTOseOU5NGXAhrnmc2feosy7kBd8xQ33GIhkS2qgt9ZSI8IFMDTW6Oio6O+jK
	O3SFPyw==
X-Received: from pga14.prod.google.com ([2002:a05:6a02:4f8e:b0:ce1:5921:fc59])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6372:45a4:b0:41e:2dc:26b8
 with SMTP id adf61e73a8af0-428303f7218mr4362756637.40.1797457610839; Wed, 16
 Dec 2026 13:46:50 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:49 -0800
In-Reply-To: <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
Message-ID: <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026, Yosry Ahmed wrote:
> On Wed, Dec 16, 2026 at 1:23=E2=80=AFPM Sean Christopherson <seanjc@googl=
e.com> wrote:
> >
> > On Wed, Dec 09, 2026, Yosry Ahmed wrote:
> > > KVM flushes the TLB on nested VM-Enter and nested VM-Exit, but not wh=
en
> > > forcefully leaving nested. In this case, L2 TLB entries can leak into
> > > L1. Flush the TLB after forcefully exiting L2, similar to nested
> > > VM-Exits.
> > >
> > > Note that vmx_leave_nested() handles this correctly, as it reuses
> > > nested_vmx_vmexit(), which handles the necessary TLB flushes on an L2=
 ->
> > > L1 transition.
> >
> > I would very strongly prefer to have svm_leave_nested() synthesize a ne=
sted #VMEXIT,
> > and yes, send that to stable@.  As Sashiko pointed out[*] (and I'm pret=
ty sure I've
> > pointed out the same TSC issues), there are more flaws lurking, probabl=
y far more
> > than we realize.
> >
> > AFAICT, this doesn't have a hard dependency until the nSVM portion of t=
he series,
> > so I'm thinking I'll grab these shortly after the 7.5 merge window:
> >
> >   KVM: nSVM: Drop svm->nested.initialized
> >   KVM: SVM: Only flush the fallback ASID when used by a different vCPU
> >   KVM: SVM: Use a static ASID per vCPU
> >   KVM: SEV: Explicitly initialize the per vCPU ASID on SEV VM migration
> >   KVM: SEV: Expose sev_get_asid() outside of sev.c
> >   KVM: SEV: Do ASID initialization at VMCB initialization
> >   KVM: SVM: Fallback to flush everything if FLUSHBYASID is not availabl=
e
> >   KVM: SVM: Add helpers to set/clear ASID flush in VMCB
> >   KVM: x86/mmu: Support specifying reserved TLB tags
> >   KVM: VMX: Generalize VPID allocation to be vendor-neutral
> >   KVM: SVM: Document number of ASIDs CPUID setting
> >
> > and then let you iterate on the nSVM side of things.  Or I may post a n=
ew version
> > of just the above patches in order to pre-resolve conflicts with "Alway=
s target L1
> > when handling steal-time PV TLB flushes" (which is what got me looking =
at this).
>=20
> IIUC, you want svm_leave_nested() to be reworked to synthesize a
> nested #VMEXIT as the stable backported fix *and* a prerequisite to
> the rest of the series (the nSVM) portion, and you'll grap patches
> 2-12 in the meantime. Did I get that right?

Ya.  Unless you don't think it needs to be a prereq for the nSVM part of th=
is
series?  Honest question.  I haven't spent any meaningful time trying to un=
derstand
the implications, I just assumed that it's a hard prereq since it's patch 1=
.
