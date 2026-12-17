Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493855;
	b=2AZSLVoY+mBQXclmyTGkk5tNsiY7qR80AdXU/b5MiWydqmNzZEux79RNMqSasXta3iKn
	 wJ1wC/I7j6lWaDWcrlSnw37drfgER6QedQFRKJOxqTRB6lrFwZa43GyyQtQd4U+3XCfGC
	 05JWV+DehGwnwW0araTkUqhLD7tIYKL7CbbJJXi7sxn3n5xEiXRTyVGaq90dbLyyC291C
	 31CTFfxn3OImHILArHjIbIZabGBBWCXM8x/6bJk6w40T4uajnoJyTHhW0cHTcMpi1ANQF
	 uW1qOlC0GUoKr3KIMq7N3az6qLoEAu2g30edbYRmV8SZGQHW4HcNv5psMHg2+nIDgVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
	b=4pxr387yRMe2nTojZ7NO0F7z8QuejqgYb8ke9mXMarWxYYrPUJ7OxIu8dZbfff+/HHbi
	 n0CAnTDGXpCmbmDNsTD5WOqrSg7pP1XC7O9jK8w2e0Cxkd5x/NzFwYRxZALF6wrLWfwTp
	 FE9dFgK55/fQIbhSvzYS0MaLSFv51FrFjOURKN28+M1iw5vnH6ZNwG2j+rQ9EEhHWxLqv
	 YGpq3Y8Ptc3w/N/p6j0RmrhgJIkL8rg5mcMH3lz15+JIlNSdbmIL3QaPtgkOQjIvlsiEt
	 75RcJqBfo9VXQ3zFhzL9Gpqco23zTCuaxW8o7bA62nHsGHgquJCmopdC8uPmAdwQfow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kBbrlzS7;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5367A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5367A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=kBbrlzS7
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4b28d7c729fso316543b6e.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493854; x=1798098654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=kBbrlzS7nF5xzhR2+0Se50ZLulsMM4PCqqJ9vFBNpcZ4D5U4gOG+hsXROUbFv2rwLb
         +7t3ll9LP+5A2dcKSZ/PDc4PGXXSC4+TRBHC7u6UkMX0bKmgj0fmH0XrnQrHx+R350ZT
         gd9WGbvlAIHNVZeNkmstRwk6085GPSh69tWuQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493854; x=1798098654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g0GB3g+4rhjRUNVMyf5sM8JTJ+Tza7amhNelTerQHZA=;
        b=PhtV13XhpomlWgy3lteTycmhcGGCtBNXaQb/F56xAvfgwtfpPqPykD2DRdqNPGI+yQ
         Plw09xnL8wc5I4xKfu6dYfDXUp0UPgi+ZUDWhFtPi0XeuNANm4t72F8g80cqis3AAOJL
         Pr/QAt9ngCRsRYiG8sx22GTap3pnIuNAPBzsUQJrJ7edAe8GNt1yovdYBoCWpIqxaNPX
         8yRLHvFIERIUr5tXuRqkMKbV3G+w3y5/UwKaYm9u6wJJ+3IoP0jblYDeGvkazMG8NENR
         /owjNLhJo2ZJr4XSd+2d1705Wr2PR+UPVmyXw9tBd4H0ntfqsGPvU7wQclPcu2pNY9zc
         EICg==
X-Forwarded-Encrypted: i=1; AL+hErHCOWfBYENzs9haF7eudSYJDUv5q3zvC/hJiLXTocBF+nz/plLJkmYhDIMxZBsEodTCq59slrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9I31vrVvLjjW5mdxS80azfhsDbRmi/X74GD/AmvBO0Rw4DFwF
	arLXehQviHQT5NC5Lrg7XMd74n0ni/434IBG6WqHqj8yPgN/UUF7d5AL/xMam4ZlqC0HflsCE8v
	Flqo=
X-Gm-Gg: AZFdTZfhv+pZ98oVU/QRKEZijznk3mUTV5NdLSqkKAlZ/OG5bqZdF+f5lGUp/5LQv3a
	T2v/kCPsEUlnFL7XbmRpivqvjmSYxNUDByJRyiSABPGBm3OxO1HtIPAeqdpze2SNTBxOGlhY1z+
	FA5uuipOvfyfpzSUOPWHcwtnKm4Jt7iovOIxdvtZY/uEw4XidelfN1r3reurMY8c8cAre3cwR2O
	OLNC7W6togG5kOjgAv29OQ3JcogsJVfYEq6sD9OwpYbkURGvUIm8GIWuoK/gG4GyA6e/Pxar15v
	rBawz2A/viXxcb1TcvGnxxRff2OGvM2yrCXvOGPE++Xe8v4xNb99z02+AqEcZcYZq9xkYU8Ul4P
	WVymaAYUZjYWOyW4RjXcj7BiyWYZ+3FeRMV/M9MzXIsha/cMIrxPx73AGLJTH3slLlZkLD1UsaU
	O5bjD+VrUD687AJUnrinERjemn/OpqSswJ40bChaJbnaakBHP3aqrE47WK9kVH9LCgibEcFTG30
	JV5QbWYdjONDuWLGG6UVSZxCaKqmdQujyzavGkHT4hJS1i0/ao64jT4qRv1OG+d6Nxt0GesRmBK
	jQecLiqhXpTVpTxbSbLCdx2zDlOH9e/uvttuGRLBZzbQ/FmX0chRvQ8nO0PZBydMhwA7kTn5nyw
	QqLkFbufsgDg=
X-Received: by 2002:a05:6808:150b:b0:57e:9c9d:d3d2 with SMTP id 5614622812f47-5826c55444fmr542609b6e.0.1797493854030;
        Wed, 16 Dec 2026 23:50:54 -0800 (PST)
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com. [209.85.160.49])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm6167639b6e.17.2026.12.16.23.50.53
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:50:53 -0800 (PST)
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-483a66818edso285837fac.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:50:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWHrcRIxp3tIJMOedrR8i8weHbu7LJy9ctNr/kDnWIw7gHM8HTL3B58VWrlTyIXPJzL7jO0gM=@vger.kernel.org
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr1229517eec.28.1797493482450; Wed, 16 Dec 2026
 23:44:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
In-Reply-To: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
From: Fei Shao <fshao@chromium.org>
Date: Thu, 17 Dec 2026 15:44:02 +0800
X-Gmail-Original-Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
X-Gm-Features: Aa3M54qSn26bqxpa9OVXhV6EhLF__TqSiQJW7LhDDdY3EJK99m3dIXllA4ODfco
Message-ID: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > Yeah, frankly I'm just ignoring these as it seems like nothing is b=
eing
> > > > tested locally and they are using us for a CI service for some reas=
on.
> > >
> > > I have been testing with local sashiko runs as well, but it doesn't
> > > seem to always match up well with the public version running on the
> > > list, that could be due to different model configurations though.
> >
> > Perhaps, also due to not good enough testing?
>
> There are currently a very large amount of correctness issues that
> sashiko and other tools flag in this subsystem, fixing them all at the
> same time is obviously not feasible.
>
> I can easily find more bugs that need fixing, the hard part is finding
> a good boundary for scoping fixes so that they are reviewable and
> so that they don't trigger Sashiko for pre-existing issues that should
> be addressed separately.
>
> > > > Perhaps a LLM gone rogue?
> > >
> > > You asked me to combine many of the patches into a single series whic=
h
> > > seems to have made the sashiko bot more prone to picking up additiona=
l
> > > pre-existing issues in surrounding code. I had kept patches split up =
before
> > > to narrow the scope of the issues sashiko picks up.
> >
> > Putting things in a series shouldn't have messed with sashiko, as the
> > underlying issue is still there.
>
> I looked into how Sashiko handles this. While it reviews each patch
> individually, it uses the state of the tree before the entire series
> as its baseline for determining whether an issue is pre-existing. So
> in practice it actually does mess with sashiko in a very significant way
> that's somewhat non-obvious.
>
> Sashiko has some rules to try and prevent flagging pre-existing
> issues but AFAIU when I put patches in a series Sashiko then effectively
> widens the scope of the regression analysis for each individual patch to
> effectively everything the entire series, even when the patches are not
> particularly related. This may not seem like it should be a big differenc=
e
> but in practice it is as Sashiko is so good at identifying bugs.
>
> This widening of the scope is particularly problematic here due to there
> being many pre-existing issues in this subsystem and also many existing
> issues even in other subsystems(i.e DMA subsystem) that then get
> flagged when the regression analysis for each patch is actually being
> done against the changes in the entire series.
>
> > The point is you are "churning" out patches faster than we can review
> > them, which implies that you are not actually testing them and they are
> > being created by a llm, not a person :(
>
> Avoiding this is exactly why I was isolating patches as much as possible
> and not putting many of them in a series originally. It's significantly m=
ore
> difficult to avoid Sashiko related churn when unrelated bug fixes are put
> into a series due to how Sashiko works. It also greatly increases the
> quantity of patches on the mailing list since I'm then re-spinning an ent=
ire
> series even if I'm just fixing one issue in one specific patch.
>
> I actually was the one who added support to Sashiko for b4 dependency
> resolution to make it easier to keep unrelated bug fixes more narrowly
> scoped while still allowing for stacking of further changes that touch co=
de
> which has pre-existing bugs on top of smaller isolated independent fixes.
>
> I don't know why you wanted me to combine the patches here into a series
> when they didn't conflict and were addressing different correctness bugs.
>
> I had carefully designed my original fix scoping and patch splits to isol=
ate
> fixes and make them easier to review, combining them all like you asked
> kind of broke a lot of that.

Just my 2 cents.

I don't think it's a binary choice between "sending 10+ individual
patches" and "grouping them all into a single series". Scattered small
patches are harder to track, while larger series are harder to review.
There can be a balance, for example by grouping them into 3-4 smaller
series where the patches are more closely related, and sending one
series every few days (or even once a week) to avoid flooding people's
inboxes. That also gives some time to fully test each series on real
hardware in between, so maintainers can be more confident the changes
won't break existing devices.

Humans are not LLMs and have smaller context windows and less time.
What we can do is help maintainers review and apply patches more
efficiently. Making their lives easier also means your patches are
more likely to be accepted sooner, which is a win-win.

Regards,
Fei
