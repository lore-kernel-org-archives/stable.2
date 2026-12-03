Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298131;
	b=HX6RWu9Acgkm1S4dAXt1Y6akiGjGf986PtpyN5nxgr+vzZNYVDypwRsikoJJMqcyuejH
	 21+l1oRaKk+KzbfFo5mSbAXDyhqFjcGKoYQn7+SWl4OLuiULXNASayyTcYdomjh+uWUxv
	 nFMCNYXkLurR5sjgkORjklyXF3QwV0lpYDMt3LFmPB4E+erRZepDgvMq70swTsb5FH/ld
	 RodLfd8Aq+F8NNcREh2n4bg+gzWczT6ueJvMQmYMYWACPsB+H242MxifJUBkaPqPA7SVu
	 BFLOUJ9tdtl3uML/m8v4TG+yOWnD1HZs094vIDlrY/VCtT9K20FCjcNRZaSGGg6hurw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298131;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nNw86f0FHiEE0bONuwJtub5+RVXBPgsNLoUpW2ERZ70=;
	b=jYsN+XcnYjnjL2wWn0x5TsDNIj1+BusDi3Rrj+3FF4zgJCGPrQW/sS7euHTiDopPqX/u
	 WZEu3ZMyYtVemsIToOCevWWTPMzIrBoVF8wh0J+rT1i6lkcol8dfUgbkg2nC3T7481DDY
	 lxKIWPDz/Ay9TGnzmPp2cv0LImCMDM70zr37RmXG1rx6/qsHEeW3j1L2Bv60VIvCIw8HE
	 bUghUIvoo9kSbmWDppchmR00KAogsFVq527rGqUSgQ4Rm9fJgbJWMIn8txr10mEucftUO
	 uJS/SoMoROeoTW2WAaWcu82NM+elSk1XJx50wETw5XAArNIse4KMOfthRs1iOFplErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSkQD5R+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3188B606A33C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSkQD5R+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CFB1F0089B
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298130;
	bh=nNw86f0FHiEE0bONuwJtub5+RVXBPgsNLoUpW2ERZ70=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jSkQD5R+4bQMUlNpQ0pJshIqxCQpQkyLV9xkAgTJAPvtUcizztT0lRXvTfrJxqagz
	 vji7H+OrC+1Mxb7jUtOEAWpiDq7AmvATgecvitnn3sZqjVMQ3QVpW1hFGdgFFcKY0y
	 k/okVnEX03sCsYStnR/tAnCMStiL1xn5vTPYCgz81RraN5xZX0XIIoHTUEd9ySaYpp
	 qsGIbZu/JXDGK0AnEVsDYfxqVAui3VHfLSzo95gZUwpMQ7l2pN/mQbM/ARgrY/hdLM
	 SR4NlhyXrrYDXwV4eTQSy+dOHtCLlgtWv8IZ4uIQ3GnwpVE3/rgvGtzmCtLpD8IgpG
	 ETpNQgnrAlKuw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3afeb9b1549so12228941fa.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 03:42:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMpL3WxxDXq5yvIoSBKI7mJB39oQNNEIPNpjeSW2WgdyFtJTsYRS84NOlJ8DfhXwqDGFmOOmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ycidBTaGMpFgDhQj1XtSYMjPVHaERFt0vKKv93179L0H+dB4s
	boGyPRAqreN1Kd0IsL/S4MLGQ2qdVPp1xxNuUNLQK4vhNr5Gz9bz9TVFgD52Md1pmnLFpSM1RLI
	QAQzVSpGNIBrxzPjgfrfue2FLOpwEILg=
X-Received: by 2002:a05:6512:2313:b0:5c1:a403:60f with SMTP id
 2adb3069b0e04-5c1bc802107mr14362204e87.39.1796298129182; Thu, 03 Dec 2026
 03:42:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGyO31sRCoq3LXVAM2fMbQR5HUv5X0_g+NMW3poOEVqc2h9=4g@mail.gmail.com>
 <2026-12-01-1-daily-reply-0028@kernel.org> <CAGyO31viq_3Eh1hq_4EEOL24WHZNomH8P=9HojzSoJbVdpBZGA@mail.gmail.com>
 <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
In-Reply-To: <CAGyO31s6PVLZsAKZZVnAGEO43bYY9T6phmVizAz3_t3uiwK6fw@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 12:41:56 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gTmDTNnRTaqH_v=KQQwHZB7AP6scRCA2HTA=5CCZGgMw@mail.gmail.com>
X-Gm-Features: Aa3M54pG3fP4NmW7vpJvgDEmBZGmSVTzoPNL1uS5PcIk71l_IzdH9K1MnhF3Fxc
Message-ID: <CAJZ5v0gTmDTNnRTaqH_v=KQQwHZB7AP6scRCA2HTA=5CCZGgMw@mail.gmail.com>
Subject: Re: [REGRESSION] linux 7.3.6 adds +8.03s stall before start_kernel()
 / first printk on MSI Modern 15 H AI C1MG (worked in 7.3.5)
To: V SS KARTHIK <vsskartheek@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>, Greg KH <gregkh@linuxfoundation.org>, 
	linux-efi@vger.kernel.org, stable@vger.kernel.org, x86@kernel.org, 
	regressions@lists.linux.dev, rafael@kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:27=E2=80=AFAM V SS KARTHIK <vsskartheek@gmail.com>=
 wrote:
>
> Hi all,
> The full dmesg report is attached below.

Did you apply b91ad39f29ce on top of 7.3.6 as Sasha asked?

If so, please send a boot log from the same kernel with dyndbg=3D"file
device_pm.c +p" in the command line.

> On Wed, Dec 2, 2026 at 9:03=E2=80=AFPM V SS KARTHIK <vsskartheek@gmail.co=
m> wrote:
> >
> > Hi Sasha,
> > I will look into it
> >
> > Thanks
> > Karthik
> >
> > On Wed, Dec 2, 2026 at 7:19=E2=80=AFPM Sasha Levin <sashal@kernel.org> =
wrote:
> > >
> > > > git bisect between v7.3.5 and v7.3.6 points to:
> > > >
> > > >   d201427d0319 ("ACPI: scan: Stop calling acpi_bus_init_power() ear=
ly")
> > > >   (upstream 2f4ddf2bd1ba)
> > >
> > > b91ad39f29ce ("ACPI: PM: Avoid initializing power management for abse=
nt
> > > devices") is a fix for the commit you bisected to, and it is queued f=
or
> > > the next 7.3.y release. Could you test it on top of 7.3.6?
> > >
> > > If the delay is still there with it, please send the full dmesg of a
> > > boot with initcall_debug (the journal log doesn't show where the 8
> > > seconds go), and try mainline as well.
> > >
> > > Adding Rafael and linux-acpi.
> > >
> > > --
> > > Thanks,
> > > Sasha
