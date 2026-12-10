Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928953;
	b=iwhUZkQrxXxxyfzBmpNwuYRVaqPfzXrqdxck9QZSdrgVDmNhxUkYUp2yfSFMDMC/CzYs
	 o/ycIuXsoFLUTPrVNGwjtOhOeIb53TPPHS+4J4eVhMG2+9zz9wDRNgPD2T4f1clX+Psl2
	 egQXF5RSaLA+lEsknFSDh60TWVqd8t47f+9Drcy71aHjBlsiyaLrrrFcAvucFbYURNd5z
	 IheXISlrQE0TyvjEsjgFMoSDbf5MLHPqh4GoxOGM5ONVhBL/CZrhix6P039byjeP/II8I
	 plzDBsnVOVzL4C+K8w2og9nDzceR7Gb2Iac8wGRhirl1K6vSayP73VOGZSJhWSYo5nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928953;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=icTqaNNXSYpgRKZBnfUrgdBSc5tkKl0xd4DHY0t5U5o=;
	b=qVufpRyUpHMVFuTDV/jryKUBOHzMdigRnzAktfNLaBS4Y4cK5mfqXuUEG74RludbpOKW
	 NujIEaLYpQLCqFcvgQ/i2wNvJBwaow8/GdptGA+8QRQkxAKjq6Cm4BxtO8dghCCRmTh5N
	 IQ/AifrQNjbsGP+QRUcgOMG9zjzNHqDFfxPdWN7S1N7QK/SymPWZelnk38nbrqiCk0R36
	 E9PFS6oyE/icaM/wdV7UiiUajCRDGXv/8UZ3zs4psfTpeKyq4rCTSeX6dtK6lVnz3p/o0
	 Ubxp9O7nozltToun7ZVQtHkx5SMXizxhG03tBGuT05RFpNa5MpQyYU5EB1spDANxzwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzFi5hrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480D1606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzFi5hrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5AA21F00936
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928952;
	bh=icTqaNNXSYpgRKZBnfUrgdBSc5tkKl0xd4DHY0t5U5o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WzFi5hrpU6EOOKAvGZAuL+Vbjah/siV4q9ekMICGiYdjn9j8QfjCsZ1ZZ+NWKmygl
	 8ihZ+sR7isYXfvrWji2L8YgXMj7JedX84ECxCSY/IXaQkIL35u2G18ZC1sFea5K2RE
	 4emB8PzF8DwdrlIV2mpGCALzLlcykBGW9Ua6W5gF5ZSLsxZ1yWo6JhxakrMKH5e/Mf
	 +MFZP05CvLp8mS86mOoE9zVOW/Qxx0AiqS2jmbQEUNwSTBdnjNtV+30KBQrbeMLVec
	 8XoOTVM24WTwjIy46pLcclEVDH2yI0TixXjlXcZB9vpsoZ7DIOp6t+GUqfJ7YGQNdV
	 grfs5j3Y6GAvA==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so73253a12.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:55:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGY/xTLoKRz5RbKVvPkdm6lXYRH82LR0yv36li7o2TJzGKrNpqY3Jj3CwPjRb1oeH6msA3yMkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLmZDlNOJUGOdXTJJCGUJW4Xe7qna3gAPf6PhLjGQWsI7louBQ
	NnW/gDkPSzREmuAnZUCN3lksQ1l828JWJ3vHWsbkdifQfZxfJebNzQ0XnOkFh84O2WD08CV/N+B
	nG/kpNh/P205xukL35zQmv7/O41kpB9Y=
X-Received: by 2002:a17:907:d1a:b0:c55:8c17:379c with SMTP id
 a640c23a62f3a-c55d0cfdcd4mr13565166b.2.1796928951922; Thu, 10 Dec 2026
 10:55:51 -0800 (PST)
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
 <CAO9r8zNpM31FuTdWgBFq-=dvn-ME_ShQoqKoedZocjZ79mrxyA@mail.gmail.com>
 <axrgvdtgxSQ7GGlj@seanjc-mac.roam.internal> <CAO9r8zNX-QgNr8=gRcXwzvTd2egDbDH=mFR5VEUqUXNzSoZvYA@mail.gmail.com>
 <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
In-Reply-To: <axrzv-nJrtZIxGQg@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:55:39 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMX4WEjYGQq9zFMmyv68vO6FYNUViwAbCPv+FPh17nNCQ@mail.gmail.com>
X-Gm-Features: Aa3M54r9mP73ucME0kDc2AEsOiMBj8OUfcHzeV3_lyM1YKEJp3wDL3NTatp5Jk8
Message-ID: <CAO9r8zMX4WEjYGQq9zFMmyv68vO6FYNUViwAbCPv+FPh17nNCQ@mail.gmail.com>
Subject: Re: [PATCH] KVM: SEV: Clear per-CPU ASID->VMCB tracking on vCPU free
 and VM migration
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Nathan Tempelman <natet@google.com>, 
	Peter Gonda <pgonda@google.com>, Marc Orr <marcorr@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:47=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
>
> On Thu, Dec 10, 2026, Yosry Ahmed wrote:
> > On Thu, Dec 10, 2026 at 9:26=E2=80=AFAM Sean Christopherson <seanjc@goo=
gle.com> wrote:
> > > > at me for how awful I am for clearing sev_vmcbs[] redundantly for
> > > > every single vCPU being destroyed. I thought about it for a bit, an=
d
> > > > naturally made the decision that you wouldn't agree with (as usual)=
.
> > > >
> > > > It is an optimization, but it fixes a "regression" introduced by th=
is
> > > > patch, which is why I didn't add it separately. Previously
> > > > sev_asid_free() was called once per VM and cleared sev->vmcbs[asid]=
 on
> > > > all pCPUs.
> > >
> > > > Now, it's called on every vCPU destruction
> > >
> > > Why?  I don't understand why the fix isn't:
> >
> > I think there's a window where the VMCB is freed but sev_vmcbs[]
> > didn't clear the pointer yet, and if the freed page is re-allocated as
> > a VMCB it can miss an ASID flush in the meantime. This can only happen
> > if the ASID is the same, so potentially with mirroring or something
> > like that. Maybe VM#1 is mirrored by VM#2, VM#1 gets destroyed while
> > VM#2 is being mirrored again? I don't understand SEV enough to know
> > what is possible. I do it on vCPU freed because that's when the VMCB
> > is freed and can be reused.
> >
> > New mirrors should flush on the first VMRUN as last_vmentry_cpu =3D -1,
> > and new migrations should be handled by the new call in
> > sev_migrate_from(). So maybe it's safe to just do it once in
> > sev_vm_destroy().
>
> Oh.  I see.  The issue is that mirror VMs don't own the ASID and so the A=
SID
> (owned by the VM  being mirrored) can outlive vCPUs.  The flaw with hooki=
ng
> .vm_destroy() is that it runs after vCPUs are destroyed.
>
> Hook .vm_pre_destroy() and nuke the ASID there, problem solved.

I didn't know we had that, that's neat. I had convinced myself that
it's fine to leave them dangling between vCPU destruction and VM
destruction, but this much better. Thanks!
