Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188624;
	b=LOcztbu+qdkLFRtqCkVTQliiGPI4Z52paoM40EcXz+zcIB1IdbyQ4y3GEh/+XCq63JoZ
	 qRMOV5QNgwWvl9lD4+bbO5il1KufrTFzBkyd6yh4ykc3nXawBPqD1Qa/+O82nsGGpCx5x
	 35WguxbeaqRoHuYC0OkypWKRbOUOkNBQtaTzy5QpWEpQBSwkKRHCA29d5JwX20dOsJn9Z
	 67M7nXcy/NDgnN4ICUXkZwMO2Q5XNJB8Q7UQutU0dHSF4ONbX6mSRLDmOx628xHggnyOR
	 tviFBVd4LslmtyPqdlawDCpSYf+WyX7H6ccTWr1eVdZWODEAcyJH8nZHsQPHvFSfVVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188624;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kmgD6jyUlPj2PFvD3/+oogqxWdC0GgQFyfHVMwwVz8Y=;
	b=qiZk5s2XP5bjJEbtT9aYLmorbbfh2UNsm5WJX0KFKFcvSuTx+HF6PhwSya7sGiAIAS2q
	 aWo90GyeYegFhRRf1mP/YA5y8fxhrAh9rVuL56PYHEgfqRZ1yRPQ2pBEETPfGe05tw+62
	 oq3OG6osUDciW9F60welAv5TVV9fdWNW2EHPxbjThtp4OPp5pJZ5+4WkQDeVv0pYKdy1K
	 uYNX/FU25ilAaads2uo9KeZyFP+amgUDLslLzBwJi+skmksyegaAxUD0E+O6Si/wdIPIB
	 HAfE90gdLYSm89MEnli4S0CABWOwzZKFl2K2GYvMdA5aLuRIHdPZdpeibzRkZ7OvpIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvkIF5Yy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E98606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 05:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvkIF5Yy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5CD1F00896
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 05:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796188624;
	bh=kmgD6jyUlPj2PFvD3/+oogqxWdC0GgQFyfHVMwwVz8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LvkIF5Yytkem5zTYhn+mvHyc6wnpg1Mf4J+kshAzeyb8uNOg8k/x/k/82o7qHdqhy
	 H3qIeRI9/ajHLPzZvabA2m5qQ7baweanfiRzN9E7s3uxbdJf3Et0Zi5XaLhSncdR71
	 JA8IgYI2V/DGAiyokdNu4upmBz0yIKhHQeA7uckxLFlm7aTN2p02+v4kusC/2gQZam
	 QZtEa4hBauAaZQOSaxre7rEhWLiLKrBaoQOBP+jc498A7NqU+kLV4LTdKSCjGC0zfe
	 909U9lM4Ixjn2ZZnHmStj4qKjArMQF6/tKcT4SyxPaMR0AYGRXtrDq0A+10J+LAnVJ
	 L6QygbbsPtlnw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51d158acc6so808755666b.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 21:17:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFi/6U7tMqchsRkS0dpwGrkb61kdFDDUdZDNJZ4eijB8pRXFSqvv2ZvJJ0CP5UroNq+19n7ylw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/sZAN7EaHK2if2Xf38YBs3F4FWDVixTKdQOQ7dHiLBpoTcllh
	I1JzLgRDuZhLDOTRcOGgLXL1XwHK8uvRsZlcZE1/m5xPj7QkL5vw1d2pzK/VmO0oq7nP0y02ZTO
	MOCCL1kH02nFBeKRq4q5PCpR4KjC3lxM=
X-Received: by 2002:a17:906:7c2:b0:c50:f0fe:438a with SMTP id
 a640c23a62f3a-c513a5e2526mr2641772066b.8.1796188623270; Tue, 01 Dec 2026
 21:17:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125182703.1694998-1-yosry@kernel.org> <20261125182703.1694998-3-yosry@kernel.org>
 <aw8AaM0HwfvUINaL@seanjc-mac.roam.internal> <aw8B4sRhtLpqM9mF@google.com> <aw9cgai0_KE3pV55@seanjc-mac.roam.internal>
In-Reply-To: <aw9cgai0_KE3pV55@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 21:16:51 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOznZstNRN5xQY2S+EcUXk-1_Btd4K5TWOztPh8iH6FMA@mail.gmail.com>
X-Gm-Features: Aa3M54oyi5_f4gKegteivGOrrvA5zaj2WDmRB-yAM4tWR8NaxPydTPpf2zwB31w
Message-ID: <CAO9r8zOznZstNRN5xQY2S+EcUXk-1_Btd4K5TWOztPh8iH6FMA@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: x86/pmu: Always defer PMU reprogramming on SVM
 nested transitions
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > I strongly prefer we fix the immediate SRCU issue and then do the more agressive
> > > cleanup.  I don't want to get into a game of whack-a-mole with stable@ backports,
> > > e.g. if it turns out there's a flaw with always deferring updates.
> >
> > Yeah I figured you might prefer this (and called it out in the cover
> > letter).
> >
> > >
> > > IIUC, it would be this?
> >
> > Actually what I had was more localized, in kvm_pmu_handle_event(). It's
> > consistent with kvm_pmu_trigger_event(), and avoids hiding other bugs.
>
> Well, kvm_pmu_trigger_event() is very different, as it's used from the fastpath
> run loop and we explicitly want to support that.  For kvm_pmu_handle_event(),
> its caller(s) really should acquire SCRU.
>
> I'm not opposed to a more precise fix, though if we go that route, I'd vote to
> make it *extremely* precise, e.g. put it in svm_leave_nested() or something.
>
> > I think we generally don't want to hold the SRCU read lock more than
> > needed?
>
> Eh, only if we care about letting flows run in parallel.  I suppose it's possible
> userspace would configure memslots and/or I/O buses concurrently with restoring
> vCPU state, but I doubt it's a high priority.
>
> > I can add this as patch #1 in the series for a stable fix, not sure if
> > you'd prefer that we keep it anyway or revert it later in the series:
>
> If we go with a precise fix, revert it.  If we smack all of KVM_SET_SREGS, leave
> it there.

I will take your KVM_SET_SREGS patch (and add your SoB), I tested it
and wrote a changelog for it.
