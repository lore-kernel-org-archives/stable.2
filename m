Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827965;
	b=wpsXUGQL+7NLoPs+FyHGbnWT0tv71dQZVKcINHW1kz2/iB7nkKrAIr6XWFD+dEkEHlZG
	 DfybbvYQprE7U8Q6ox7PybVgiCqXtlEN76ix8oFQDNQsv3F8wx5Y/cNGqDIO1QfLmYsed
	 fa2rvzChfdrom8o7XwKW9K9/Ac8wHnAKrPGPJaSrpc9+g33cSaa9g0yODeinoD1DFXbCp
	 f4wI6n+AtayTJho0Oid7RNC8PyHAqDDNXcVyOaR8Uep/hLFuxk9cXxoYfwiQaZ6FvtYCo
	 Hska2wQ50BPg5lcjW8B4XS5+AiHLTf5VcTUjWkgbAiTakbntfh06QtU+6wjzTDiAM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=3rDOxCd2rHAC64HtLWFkJFxLjmZzVon7cIjSYPFD5Wc=;
	b=Q5J8mwGV/3PSTAKd5Jm52iE2z11WCCF0qOHF1Vk2Dmul5j1/gKi/A33at10dZmEk6k5p
	 CrL6y3cwj2r8OcK4t72DEjMNdY6y0MWJlnbgRNHTIMG4MhqCLPnBI8/z8VUJwubNg+c5Z
	 A08KUO64wlUeFy1u38gh6TrmjeZg5uWRqZw/7NqZkHTtClRmgtvh70IqLedI1GhFdjzsq
	 SGsWUs/UHv1h0I5/pVG/Tvd0TROLLDQxtuOSmN/aiPpSOcINaolS+q8KCCyS1pm4iWCx7
	 EdN35S9DSWzPHZ+AFGDkw4Sslr5h7F9hQl15/Sd8M9nTKSx6Juju2nKRb2YX7iYn3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nZ5qnyAx;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC8B606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nZ5qnyAx
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so995573a91.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796827964; x=1797432764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3rDOxCd2rHAC64HtLWFkJFxLjmZzVon7cIjSYPFD5Wc=;
        b=nZ5qnyAxpeco7I4KsT9sbWZ4KieS4ErVDnE3MAfJSNnwZ0F2Ku3f1RJQmUao9kav/s
         s/aKFHndx+HTX+9suOB9XTxsWOO4o4JfZEU6QDfsPUfBsxnV1jd97sH5SHAAu0cHH9fM
         DcQHPyYn/e/GKbPZeYvjPFh0xX2d65iSwEbW17iWVFScC6yGc8tgFHsYB8L36rxZXthS
         dBTrU4NvvWsBuvG0BQvkeR8wPYdmr2d0WDdTsppxsTs2f8AfUYOr8K2bUEvtI78InQiz
         A+PdSQEUwYUWCo87UVwpn5lRgyWht6vqL31t1MebYsWSfNdQlhJ6OYgUHLJqsXxbAqd5
         n1Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827964; x=1797432764;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rDOxCd2rHAC64HtLWFkJFxLjmZzVon7cIjSYPFD5Wc=;
        b=b/4Pg+mNPF4dw82PjJhJbLtD0qSavETRrrv0I8A9g+BKZwZLnb5Y4kALcP5pbQ7tPQ
         4p+LatbBBO0/TnnohIg4P2CZGC+Vo+XatLJ208qkW3pKyj1uNl9Kq/NT0m3X2QTU/qAZ
         fhr+2DTxckZEgXNsuPPtH4o2jF5XinSHnmjYwLzGkQY7bPe0Eljv7yi4Sa4vnPTKZFIc
         yfpKU7Hu9B7vwpIHNDFSq+xmHNa2jjmrLW+OIs3uvjRjlIjYQKDqiGyNoLHJXtwh77RQ
         PyhLJbwwRrcYpKjPrdOu46hfM8ZsMn9W3MkwM4wq1um3rJwOwVrpenhrYZzQLQYxNzQ5
         qOiw==
X-Forwarded-Encrypted: i=1; AL+hErF7+fr3apjS2WnyepD0IRrSH/CLmpg8m1bmdgfKOR5RLWP6AHXsT9dHJURp+szv32SHLsvrrvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOO7TjiJQ2QbpgpfyU5WQXhxi0+cuBjbnGbhwUqLgWpNHhqZDG
	lXshAnVo88Phi4MCQ80B5ig1TNO3vot4+HRDhZMZVgJevmV43IlBnf9ESvlTriB1nRYmAPh51w0
	ssNNJew==
X-Received: from pjbgm5.prod.google.com ([2002:a17:90b:1005:b0:3b4:f698:72c4])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:57ed:b0:3aa:6b5d:9fe4
 with SMTP id 98e67ed59e1d1-3b86f36ff80mr3014041a91.12.1796827963682; Wed, 09
 Dec 2026 06:52:43 -0800 (PST)
Date: Wed, 9 Dec 2026 06:52:42 -0800
In-Reply-To: <pg5doltrdhj45rsp2m4s6dnxjar4cz4i2yw2zsx5zxlkbhbrbo@pcxyzlxpjmru>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260713180153.2728382-1-yosry@kernel.org> <20260713180153.2728382-2-yosry@kernel.org>
 <CALMp9eRhWq+MXj8zax8hS48eZVE031kctfa=SC1ngT31iBtC5w@mail.gmail.com>
 <CAO9r8zPe0ONLFaL+ZLM4qs=8EeUzd+Gn+vzsOxryga3SsK4e7w@mail.gmail.com>
 <CAO9r8zOrCMqBSnxqxnqj1M1Mmr5wMU0H9uVeNuOYKLwhvQA0Sg@mail.gmail.com>
 <ampnK2k6oL79wCzV@google.com> <pg5doltrdhj45rsp2m4s6dnxjar4cz4i2yw2zsx5zxlkbhbrbo@pcxyzlxpjmru>
Message-ID: <axlrOlWc8FdNKXr6@seanjc-mac.roam.internal>
Subject: Re: [PATCH v3 1/2] KVM: x86: Check EFER validity on KVM_SET_SREGS*
From: Sean Christopherson <seanjc@google.com>
To: Michael Roth <michael.roth@amd.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Jim Mattson <jmattson@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, thomas.lendacky@amd.com, kraxel@redhat.com, 
	joerg.roedel@amd.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026, Michael Roth wrote:
> On Wed, Jul 29, 2026 at 01:48:43PM -0700, Sean Christopherson wrote:
> > On Wed, Jul 29, 2026, Yosry Ahmed wrote:
> > > On Wed, Jul 29, 2026 at 9:52=E2=80=AFAM Yosry Ahmed <yosry@kernel.org=
> wrote:
> > > >
> > > > On Tue, Jul 28, 2026 at 9:53=E2=80=AFPM Jim Mattson <jmattson@googl=
e.com> wrote:
> > > > >
> > > > > On Mon, Jul 13, 2026 at 11:04=E2=80=AFAM Yosry Ahmed <yosry@kerne=
l.org> wrote:
> > > > > >
> > > > > > When handling userspace SREGS writes, check the validity of EFE=
R (i.e.
> > > > > > allowed bits) before writing the new value of EFER through the
> > > > > > per-vendor set_efer callbacks. This prevents userspace from wri=
ting
> > > > > > bogus values (e.g. EFER.SVME=3D1 with nested=3D0).
> > > > > >
> > > > > > Note: on KVM_SET_MSRS, KVM only checks EFER validity in terms o=
f KVM
> > > > > > caps, not guest caps, so it is possible to set EFER bits that a=
re
> > > > > > supported by KVM but not by the guest CPUID. Potentially allowi=
ng
> > > > > > userspace to set msrs before CPUID.
> > > > > >
> > > > > > However, for KVM_SET_SREGS*, check the validity of the set bits=
 against
> > > > > > both KVM and guest caps. This is consistent with other validity=
 checks
> > > > > > (e.g. for CR4) that check validity against guest caps, which al=
ready
> > > > > > imposes the need to set CPUID before SREGS.
> > > > >
> > > > > Where is the requirement to set CPUID before SREGS documented, as=
ide
> > > > > from this commit message?
> >=20
> > It's not, because it's not a true requirement.  And for me, this isn't =
about
> > whether or not KVM has a documented rule, it's about how likely it is t=
hat this
> > change will break userspace.  And for that, Yosry's statement is perfec=
t: the
> > risk of breaking userspace is tiny, because unless userspace is getting=
 creative,
> > it already needs to set CPUID before loading SREGS.
>=20
> Unfortunately, this sort of breaks userspace when using IGVM files for SN=
P
> guests, because IGVM by design is intended to produce the same measuremen=
ts
> as what KVM/firmware will produce, and since all SVM guests require SVME,

No they don't.  Hardware requires SVME to be set in *hardware*, and KVM tak=
es
care of that.  If IGVM is trying to mimic that, then IGVM is broken.

[We discussed this in PUCK, and generally agreed that the IGVM spec is flaw=
ed,
 but that's largely a moot point since we need to avoid breaking userspace.=
]

> it encodes that into the IGVM file, which will generally result in those
> bits getting passed on to KVM via KVM_SET_SREGS. For SNP, we don't
> support nested virt, so the CPUID is purposely not set, and that results
> QEMU failing on kernels that contain this patch.
>
> So on the userspace side our options are to:
>=20
> a) Keep the bits unset in the IGVM files, and update expected measurement=
s to
>    assume it will be set by the hypervisor instead. This will require
>    updates to a number of projects.
> b) Keep the IGVM as-is so the expected measurements can be produced the
>    same way they are today, but update VMMs to ignore/mask the EFER.SVME
>    value and let KVM handle it internally
>=20
> I'm not sure we can avoid the userspace changes since this is out in the
> wild,

I thought IGVM wasn't yet fully supported by KVM?  If userspace needs to be
updated to get a stable, predicatable measurement anyways, why can't it han=
dle
EFER.SVME as well?

https://lore.kernel.org/all/20261208140420.2517613-1-joro@8bytes.org

> but since it is tagged for stable would it be worth introducing a
> follow-up patch on the kernel side to whitelist the SNP case, since it
> isn't really an invalid usage of EFER.SVME=3D1?

It's 100% an invalid usage of EFER.SVME=3D1, it just happens to be sanction=
ed by
the architecture itself.  There's a joke in here about this having a lot of
similarities to the current state of the US government.

Anyways, if we need to fudge around this in KVM, then I very strongly prefe=
r to
strip EFER.SVME on the way in, because I don't want EFER.SVME to be set in
vcpu->arch.efer as that gates all of the nested code.  I.e. allowing EFER.S=
VME
to be set willy nilly is a security issue waiting to happen.

E.g. if this only needs to be done for SNP:

diff --git arch/x86/kvm/regs.c arch/x86/kvm/regs.c
index 3621f1a47d37..89082350602a 100644
--- arch/x86/kvm/regs.c
+++ arch/x86/kvm/regs.c
@@ -580,6 +580,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, st=
ruct kvm_sregs *sregs,
        int idx;
        struct desc_ptr dt;

+       if (vcpu->kvm->arch.vm_type =3D=3D KVM_X86_SNP_VM)
+               sregs->efer &=3D ~EFER_SVME;
+
        if (!kvm_is_valid_sregs(vcpu, sregs))
                return -EINVAL;

or if we want to smother everything for stable@


diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 3621f1a47d37..08bce30371e6 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -580,6 +580,9 @@ static int __set_sregs_common(struct kvm_vcpu *vcpu, st=
ruct kvm_sregs *sregs,
 	int idx;
 	struct desc_ptr dt;

+	if (!guest_cpu_cap_has(vcpu, X86_FEATURE_SVM))
+		sregs->efer &=3D ~EFER_SVME;
+
 	if (!kvm_is_valid_sregs(vcpu, sregs))
 		return -EINVAL;

We could quirk either one of those as well if we want to make it abundantly
clear this is a hack.

> That would reduce the chances of other VMMs/projects running into similar
> issues.
