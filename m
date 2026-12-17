Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496654;
	b=saoxuqVpvC7KkyqdkDMoX11QIHAoW6H4V/uF6JPJl7qR7ijQHO0gPZ1jjpqtAgXLCqPJ
	 rA0GUkkj1Qmg+VjoEM+QYCfM/6O9XOmbSiCV+/QJzCemuxqxtkq8JfdJ3LfmlhSm1Bxcc
	 8kDceHvpwfF0GmuzEOSnquJ/wIuPKoASqtwuYoxMH8in3PhUU5+Zp4bVXuZVzdCUCzwHP
	 cpUdN8RWts5zT+BfLtvKQm1JI33NX2p003Bf5EJ+pGCP8LmQJ5uU2JkWkUiINq1HExHvS
	 fPNtMXkBYFufp0AA+iJ0qtD51SG2HwF0Lge1K2n+7DW4Qzl8GNzOyZvKE78hgaPRJ+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
	b=orl+6OWeT0pB7A5PF1FrfArucoWlnwCiwwb5p3MITNu+Daq7u0o0Vs5EUbbceCVSJ8zc
	 usIhzb3Oxqi25LhZ2WY7fgffyWjM4w885q2U/XVU411eJl9l1Fy8zrFDeJCCqcLANuYUa
	 Yy+Iii5RFaCjBaoZtxlIH1PPsqQnoriTfQ3eC7exjopEoA6QK5hg5tGSCpX6K1zN4W2r4
	 2OLrGkZX7ni6wHtNQ4UgzOxCLV+gpBTddhm6UVVHEEd+nQVJBCZko39oS0qwz6cIcdG41
	 5W6dSuSj0Sf/+hNuip80TF03iX7BXvKxsX+p3EhuY9jGuzXmXeS12LZljPub7z2P1xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JavjzIBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2216A606A337
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2216A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JavjzIBw
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a195718253so192415241.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797496653; cv=none;
        d=google.com; s=arc-20260327;
        b=iDb2zTRTqi1UG2pZ3gJ9i2+NZiUwWDRvXK39XukeSZhBizHle7fdeh4cueMyAmIif9
         MNMCzqhzqgjALBPfc9VXp/FVDdCU9uSkT708BIuso2HQNE5pRuwfMOgCW+6b+EV4d1Wa
         k8XE88S2hMpfo/apCQ81pcOz14lLvGKGMukPNAuXylYx6x97ZBrDBluCnvfyFgK7NaVL
         rwFeNloP+y3SkVrTLZ/RcoPK/v4+FV/xy7CQOzz02nkc0IjzZhMIKrQkL6XK+ltZCA7T
         +wcSB8h9ZjcuAj0lSR89F249R5H+uEbvNvGTJWy0dwSS32wwwW5vA9jezeS7nbxnEdq6
         PDcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        fh=sfSf2tTPHlSlF9Cok0h1CLYY/eNVmUGFDzi5yX3Rm/k=;
        b=YaYDvM1h699iwJNpDEQAvdPj0HsyaqQPxjU5B70lOmKwn4QVwPFVCh7m0fd7MnHgvr
         NNBjv/b5aLPR9ztQcVCd6AsA/c7kEG9El63i4FaTqHS8gPApgdfi1N6Sd/Pf9Q9mFxd/
         6OgjPGtVsKdM1ic0ZWK6HImirsRxQRIEWa0Lv3lurhdGTpLVPOFkSBVOklsDGCgjetM7
         yjLcB4j6PXsv37cgbQm/2I+Uc0J1XY3bS4XX1DtWjaxh6Qw4K9sg1KundaziHJyVqIv7
         XOrTkgb8cqNXMtsATPzWqUGlQ1qNs4vIJqB6sjKtMKVrlIbdTihiq3mO5y53QGUhS5Ye
         RODg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496653; x=1798101453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        b=JavjzIBwLBkh4KR/mvrt+0ScC6WwUCZ5LJc5/vJEPdMVpdx7qs2Qmc7RJQui0hv/pW
         stFaNAp6wjKWPNeC3/ufaB20JvCkovdwsIBqUBIasiqRXaRo/JFfIrqVEIZCAj8vRK5Q
         iNLH+wZVGKHrrybRgqY4oo0z83FyqbFrGSTvJgjRccLXstlgUBsyQJem8zDN0J0dsypP
         uWOwLYfJ8guWXHGrTo+NfTv8iiWC3ImMJOduIN1+iVzHRD2Ozn8O4mlUCwefONsjFkrK
         3DR4TdCWA0nfvdTWeueJb2OvGkCSJHgMjBy8efbg4fkDJZfps94nTNd2hoHQhQ7nhvxI
         IiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496653; x=1798101453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HMzU82KNcBUmhg/9zLoXj7VfSuwHQBTWE/2Of/IBvE=;
        b=IxoPQTzLk5KQCTrY3ACcAIKH47kQdliAjkB0G4iQAi75xlGZOIj7Pv+j9adtgl0ESX
         B3NIunxd7LADpRBB9RfnYOpn+jXC6q7JwsN6kb9iCq/1RhGTgJjWzHLxRg8dAhsRYer1
         Yp4v5YkFQMCRoB0433Woti3UwpybhHeDcj0aAwV1Hc2TYK1CDs+smVBON+/4gxEmCNay
         zwa7nX3DZzMtvWsypkXDmzhKQRtVGr1D5NCKtLmcC7IGXRDZSyZlSQTgQ9dk7fSIgEqJ
         apr7VSHt5I37DtrgFHKpSQ1J14jzqzr7W1TlLJyxqJPC5nZdR0o20aI/9bjW2Kj9NTld
         dLsA==
X-Forwarded-Encrypted: i=1; AL+hErHWCZNYUAZIJKEAcN96lAfo2ff6ngSH8AjSFQG/pgr5di3U+ifDss02YvjOaFf4OM9zBHGiqf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzF3IebzKm4zjc1RDfISRbllB05X3Ytp9gOV/C317zVqjiHEUi
	gtC8E+mCAUFv9/ITx8quXBNlRHE3Nlx9r42y/jabxK3on8pxvNt7/mB/SeP6i+AE3q1M3GjOD2M
	rTbYCV9CN97CoZbVlER/hb2e/KBzjjuCFmbzfw+g=
X-Gm-Gg: AZFdTZd/hHL0KjgEK6f6GEKVn5YCyLBGmW1H8sd4mKHK9itzOSYADko6OTu1NmW9Du0
	vZqMWnh8Bof767jNGcN21aOeYGYZDzqkpSUKGGUiLhiT8BVLd5Lvo6Uxxgim4vMzbUyaCW8hhRM
	Up1PiI/6vah5fuXbYYTrEyhq9AgtO+GH/+OLIYAR4beV32yHha7y1TDujWh/NVHuz/KtcWQs2uU
	KmksbBzQxdi5TN4FYdVpSywM1AwvwrQDUGIGn9nIRGJX3ug7RzbH1vAnhiP6AZPQhG+MzlWrio9
	yyrYVh+q1TjAIkWEZCO9TE4YTZ9sfR5246db2a4vFyk1qOGoiJkHcsVr0nn0VA9KB5RjNLWpUVi
	tcSmAuiCa6rkV7LBdHRfHsgNsKcDsDSnLagWBvWtwci2RjOgvxiqIx2tboWD/BMyyDq+8DNT1hi
	9PHq/uwHSIlksVrx5GKXrJ9jMgNwos/+L4p5RdD6r6Kiin04MDBillTFVGfi1fxRl8pQIi4IDli
	eL+hVJCS/kf1KX4MDOuvGjDloCjsSvOxiAdEBvvH3WVp/NPCvR6fhKiLvT4n1MVVBW8UDzYzA==
X-Received: by 2002:a05:6102:2926:b0:7cc:94e0:ad23 with SMTP id
 ada2fe7eead31-7dd6c50bc2dmr346882137.31.1797496652975; Thu, 17 Dec 2026
 00:37:32 -0800 (PST)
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
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
In-Reply-To: <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 01:37:22 -0700
X-Gm-Features: Aa3M54rGrZi6TgV6-Z2l_XPD6OkGPQKvoUhgm854_DErVjG9TeRqzEWaj-twZkE
Message-ID: <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Fei Shao <fshao@chromium.org>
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

On Thu, Dec 17, 2026 at 12:51=E2=80=AFAM Fei Shao <fshao@chromium.org> wrot=
e:
>
> On Thu, Dec 17, 2026 at 1:32=E2=80=AFAM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> >
> > On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > > > Yeah, frankly I'm just ignoring these as it seems like nothing is=
 being
> > > > > tested locally and they are using us for a CI service for some re=
ason.
> > > >
> > > > I have been testing with local sashiko runs as well, but it doesn't
> > > > seem to always match up well with the public version running on the
> > > > list, that could be due to different model configurations though.
> > >
> > > Perhaps, also due to not good enough testing?
> >
> > There are currently a very large amount of correctness issues that
> > sashiko and other tools flag in this subsystem, fixing them all at the
> > same time is obviously not feasible.
> >
> > I can easily find more bugs that need fixing, the hard part is finding
> > a good boundary for scoping fixes so that they are reviewable and
> > so that they don't trigger Sashiko for pre-existing issues that should
> > be addressed separately.
> >
> > > > > Perhaps a LLM gone rogue?
> > > >
> > > > You asked me to combine many of the patches into a single series wh=
ich
> > > > seems to have made the sashiko bot more prone to picking up additio=
nal
> > > > pre-existing issues in surrounding code. I had kept patches split u=
p before
> > > > to narrow the scope of the issues sashiko picks up.
> > >
> > > Putting things in a series shouldn't have messed with sashiko, as the
> > > underlying issue is still there.
> >
> > I looked into how Sashiko handles this. While it reviews each patch
> > individually, it uses the state of the tree before the entire series
> > as its baseline for determining whether an issue is pre-existing. So
> > in practice it actually does mess with sashiko in a very significant wa=
y
> > that's somewhat non-obvious.
> >
> > Sashiko has some rules to try and prevent flagging pre-existing
> > issues but AFAIU when I put patches in a series Sashiko then effectivel=
y
> > widens the scope of the regression analysis for each individual patch t=
o
> > effectively everything the entire series, even when the patches are not
> > particularly related. This may not seem like it should be a big differe=
nce
> > but in practice it is as Sashiko is so good at identifying bugs.
> >
> > This widening of the scope is particularly problematic here due to ther=
e
> > being many pre-existing issues in this subsystem and also many existing
> > issues even in other subsystems(i.e DMA subsystem) that then get
> > flagged when the regression analysis for each patch is actually being
> > done against the changes in the entire series.
> >
> > > The point is you are "churning" out patches faster than we can review
> > > them, which implies that you are not actually testing them and they a=
re
> > > being created by a llm, not a person :(
> >
> > Avoiding this is exactly why I was isolating patches as much as possibl=
e
> > and not putting many of them in a series originally. It's significantly=
 more
> > difficult to avoid Sashiko related churn when unrelated bug fixes are p=
ut
> > into a series due to how Sashiko works. It also greatly increases the
> > quantity of patches on the mailing list since I'm then re-spinning an e=
ntire
> > series even if I'm just fixing one issue in one specific patch.
> >
> > I actually was the one who added support to Sashiko for b4 dependency
> > resolution to make it easier to keep unrelated bug fixes more narrowly
> > scoped while still allowing for stacking of further changes that touch =
code
> > which has pre-existing bugs on top of smaller isolated independent fixe=
s.
> >
> > I don't know why you wanted me to combine the patches here into a serie=
s
> > when they didn't conflict and were addressing different correctness bug=
s.
> >
> > I had carefully designed my original fix scoping and patch splits to is=
olate
> > fixes and make them easier to review, combining them all like you asked
> > kind of broke a lot of that.
>
> Just my 2 cents.
>
> I don't think it's a binary choice between "sending 10+ individual
> patches" and "grouping them all into a single series". Scattered small
> patches are harder to track, while larger series are harder to review.

I mean, I was already using a mixed approach, maybe it was a bit
unusual so it got confusing?

What I did was when organizing the bug fixes I split out an initial pass of
non-conflicting fully independent fixes. That way these initial independent
fixes don't need b4 dependency references or stacking in a series with
each other.

Then for more complex changes I used patch series with b4 dependency
references to stack larger series of fixes on top of the more isolated
individual fixes where stacking or specific ordering is required.

> There can be a balance, for example by grouping them into 3-4 smaller
> series where the patches are more closely related, and sending one
> series every few days (or even once a week) to avoid flooding people's
> inboxes. That also gives some time to fully test each series on real
> hardware in between, so maintainers can be more confident the changes
> won't break existing devices.

I thought testing is usually easier if the changes are more isolated from
each other and independent. I didn't want to imply a dependency or
ordering between patches when none existed. Like isn't it best to avoid
confounding variables?

> Humans are not LLMs and have smaller context windows and less time.

That's one reason I was trying to keep fixes more isolated.

I find more isolated fixes easier to review in general, although there are
many cases where a series makes more sense due to dependencies.

> What we can do is help maintainers review and apply patches more
> efficiently. Making their lives easier also means your patches are
> more likely to be accepted sooner, which is a win-win.

I'm just really confused why isolating independent fixes isn't the easiest
to review for maintainers. It kind of sounds to me like there's a patch
management tooling limitation for some maintainers that I'm maybe not
aware of that makes handling isolated patches more difficult?

>
> Regards,
> Fei
