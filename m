Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796189273;
	b=LufN+2Hvf6oxNKXdtywsSzcanja1mWmn9Xuu2plW+lFSBWvqJ4cZadBgoB67RW1toIPq
	 CA/TCTgkUKFl9SU9iufNvj5tl8IzaVVUCDqerJHmiYhYMAiKAb9LlMkoT49B5VjXs0KqB
	 xJTGgGqUQdqVHwr+EUVeF3gBVnJBCSi5ZMhKQ51qv85zPXxAO58+6PKAIn5OuRDLuQOzx
	 eBMlZMyePy2iiL4wT9zJ40xWmE5GfVny1kR7R3DTmsQdWbvnnvI0AG081dck+y25Lc1sP
	 mfRjtvJ3PTqDzfoTPo0KrJtvk0PE7Yx5iYXNT5wrTD3gwS2OS0Wgs+f7HNfAYaa+Mhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
	b=jN2deBrIEW2IttaiLpVnh1SxPOJOVouegqe4cINmnNpHOwsDbquwwOxx4pKaQDTKv6gm
	 oMRB/SNXe7+37g7oecxhNRCTxU0DysXNKRqm545U9ayaBfIVMyqTTvdqTk8zgCsOfoy33
	 CLzq0ARMfQqtT/S0Nl4LcKeNiGFYi8LIeqt1n0PZFRNza+OHhfZvmNUBWntCn2eN9AxcH
	 uo3W9YMcN/H3WB7PF4mhztHfIfsu8BxOOdWrpYlc0Un5IxFNbdFgvYjSoRPtzGp4frlPf
	 iTfFtRGa5M9RIugJ1UcLQMqZSBh3Ba1xeOCM/eacDwhlvKkH3ztMyEza8TQ5kdlB28w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tailscale.com;
	spf=pass smtp.mailfrom=tailscale.com;
	dkim=pass header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=UOUrc33i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD858606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 05:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD858606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tailscale.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tailscale.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=UOUrc33i
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6b1afdf5196so5034098eaf.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 21:27:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796189272; cv=none;
        d=google.com; s=arc-20260327;
        b=gPtpx6X0sr1SOOHPw2RVEATqMnMSHzrLSqe+gNB2kXz79Qh5/Bknb4v1g/K4hym4ry
         H2+H6bOI9m9PwrWWslFRgJUZrRaTWLGPvRJ/m38Mbfjqp9dAxsc5ECyBNIihP32KKXAC
         hqJ/eTIEm979rWGVAYOOKM881FJXU2GUL/IHqj75vIN45Dng4NdP5a/pqXyoIEYD9374
         k7uK/9dwJd2leC+nTTCscJ0X5nLHrYY5ii+lJ1s1O6DaKtfdwLm4ApTHgdO6EUDO+iAs
         Kw9LwHD4wzYGn898YacfUz2OtD50OUlUR53a+Gd867/QZQLwoVMlM38SypwRn7bQTOB8
         s0dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        fh=WwiJUYZKkpverH2MmF6fctoRnEw3xRpIDyz/Q+Dpito=;
        b=UuLLvu5iMF9pD1sTNZtefpgRJGApKSh8E2lQu/GRrm+hESUnyfHHKKZg8M+VtBeUkJ
         GmIw5aEF0FQ2UpSH/GyQgvlvP4DtlSwTPnYKg4hEeDlGrCFCWx/F88X6m1WrkV4ukJjt
         k/POTa/Vcl+TsXcYT46GBSMoPD2hNylnA4qk/DUxOLcDnsN3BL66V38mdCU5nDrJTH3b
         wfgb29P9JacS7aMAerodYfsXTIq/1DQzPRRbuiqhZiCk1TYTE9RNr2WrArFlYWX6Almp
         cxQxIR/olsGd144etzY70VI7FATA56Zxz8wZAO3CWQRSWDpIRHLTVUBX6W4cT2QGjhHD
         iVRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tailscale.com; s=google; t=1796189272; x=1796794072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        b=UOUrc33iPrNnTLE8mfvcoSsSmNM6zuWVtcks1AZvYW9i5wP7FH9nG3xUvWru+Xr0ek
         GjmhbA9S6wkbYcU11ZrjVdVbmqGvy5pVFgQkvlKNOjOkUkrNWYa3kqCyMcOFQCHUbh7H
         KP22KUfZjeD/xexR2s+6loEgrklsBQt5koB0RtnMJHzhEhfMso5DlkwkgzJ0h6OovYCB
         m9NWpNoJQOk5+8azJY4JZ+pq8+clwOEr5QxBVsSHhiAyT3s1hWG9Lqxc+dKqj9bWNr/B
         9YbTjMCIZDUL1y6tqP1DrjN/8eu0VE8CwCYm7G1nZgh7/GofRO9KKDyuFHVYyYMWfDpr
         SyqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189272; x=1796794072;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        b=CY8JnEsYbXbxhkuxCKGQ/tpl2RHoKkWotcpcBLqU33JRHZBjOZ9lLhZGLXatnDMYuq
         D/syR91H3Op4j6ENxdIVh9g5MpWohfQgxmCQFobS5UD2u/k3HYkJzGQX4usbMIASnRwG
         IU8jvdUa6exPJt1qtiLELat1zxYnJzn5CUuNlD18PK5enPJIguFzcTsYCkaGXbkCfh0M
         gGWby4lKC1LTmg+h4swqPJe9gRHYXS6X0cWeQekd5wOYnH77FhIZMm1Cf5mgXWHjLuLI
         M32YEsSd/+YeyUNZqDwYNdBpEX28jHeKG1ToYVYdJ/Vgk43ANayYijtap2oMZbN6VTeg
         drXg==
X-Forwarded-Encrypted: i=1; AL+hErEvl93pDlV90jIzpjhwB8zuCAJeBNwPPt2nS6vn9ZiMY4pzE6U9QnaxsFnIMtf4q1G7OW9vR7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PxOa5xmnL3vqazK2UXvsRI+63HaK3tu3vhxVntS6iEKMiqufB
	YKLLV910mSIRcafPxaCQUmA8wN1cONI0T8eBPXcMtWPnGlz75161MAQKjd5Xxzqojz6JEWryxzQ
	Q4Wf7T655PWhNjCzn9c4f8ApNByBXYAH2Aj7QiK7NuQ==
X-Gm-Gg: AZFdTZf1NonRukFw1kLQRMkDI1umeHnBX5v+4CbUJIy64yJk1oi4gYtQou1xaH4xlaZ
	UkLEIwZcM762h6BgG75hFvGLxbk6Uy+nBldZ23fWBlo2cMFVXfxq/Y1mukn9+kvGsjlJUMZcu4I
	IwP9WpZbLp3V/hofZusFCiHvcakll5ceoCMLTDTi2Yrs2y6vL968Bgmadlx8GyXHK8wEMkhTC3G
	wAI49Lv/0UmZm/RYdZ1d+mrsHHyEwPZmazfA1BCoX0Bbvl36kmTAqie9ZmEdEBV1z2BjMPwO4JI
	xsZjsKXteCF9Y8BL5Jpp48pSYrwnYQ4M+KVE8mb1p77qRngLi71QTtfBjc+uDjFPQ9p6M3JaEf0
	8cL8awNzMc7xRJYUXMuwjJSssvieTQ+uihz/Kp2ZxAHAR9a36vqU2d0RckFEK8rhuotvR
X-Received: by 2002:a05:6820:1c93:b0:71b:ad61:fa56 with SMTP id
 006d021491bc7-71bad61feaemr10431458eaf.78.1796189271646; Tue, 01 Dec 2026
 21:27:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-bradfitz-kvm_lpi_active-v1-1-9ff28176bf66@tailscale.com>
 <86y0agx9om.wl-maz@kernel.org> <CAMkNuKA0ogr-1pkL8Zg+cS_pwsF37mL=He7V-XowhvtUpWL5DA@mail.gmail.com>
In-Reply-To: <CAMkNuKA0ogr-1pkL8Zg+cS_pwsF37mL=He7V-XowhvtUpWL5DA@mail.gmail.com>
From: Brad Fitzpatrick <bradfitz@tailscale.com>
Date: Tue, 1 Dec 2026 21:27:40 -0800
X-Gm-Features: Aa3M54pIHtLydnuFGygP1m6eqDN14Ubnbt717P0y9bgr5ICX3p9s2l0zEVGBcE0
Message-ID: <CAMkNuKBqUQfxujoOxJ5VEUCmJx8km5YyX1jFVJoDQswr2Gju1g@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: GICv3: Keep active LPIs in the LRs
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:15=E2=80=AFPM Brad Fitzpatrick <bradfitz@tailscal=
e.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45=E2=80=AFAM Marc Zyngier <maz@kernel.org> wr=
ote:
> >
> > Hi Brad,
> >
> > On Thu, 26 Nov 2026 01:42:04 +0000,
> > Brad Fitzpatrick via B4 Relay <devnull+bradfitz.tailscale.com@kernel.or=
g> wrote:
> > >
> > > From: Brad Fitzpatrick <bradfitz@tailscale.com>
> > >
> > > Since commit 73c9726975af ("KVM: arm64: GICv3: Drop LPI active state
> > > when folding LRs"), the active state of a virtual LPI is discarded on
> > > every exit. If the guest has acknowledged an LPI but not yet EOI'd it
> > > when an exit happens, the LPI is then pruned from the ap_list, and th=
e
> > > guest's subsequent EOI targets an INTID that is not in any LR. KVM th=
en
> > > relies on the virtual CPU interface performing the priority drop
> > > regardless.
> > >
> > > That doesn't hold for Apple's emulated GICv3 interface, as exposed by
> > > macOS Virtualization.framework to a Linux guest running with nested
> > > virtualization (M3 and later, e.g. "tart run --nested"). There, an EO=
I
> > > of a vLPI that has no LR leaves the corresponding ICH_AP1R0_EL2 bit s=
et.
> > > The running priority of the vCPU stays at the LPI's priority forever,
> > > and since Linux uses the same priority for all of its interrupts,
> > > nothing is ever delivered to that vCPU again. The nested guest's CPU
> > > spins on WFI, with KVM seeing pending interrupts and waking it up ove=
r
> > > and over (about 30k WFI exits per second), while the guest itself
> > > reports a hard lockup on that CPU. With a 2-vCPU Debian guest, this
> > > happens within the first minute of boot, every time.
> >
> > [...]
> >
> > This is a known bug on Apple HW running MacOS, which has been reported
> > a number of times to Apple (both directly and through hypervisor
> > vendors), and resulted in a deafening silence.

To close this thread, I heard from contacts at Apple that it's fixed
in macOS 27.2, which I've confirmed (in macOS 27.2.1). The tests in
https://github.com/bradfitz/pve-on-macos-nested-virt-fix now pass. I
now see VM firmware version 2167.0.0.0.0. And Proxmox (Debian) boots
under macOS and started a nested Linux guest as well now.

(with same proxmox versions that failed prior)

Sorry for the distraction!

- Brad
