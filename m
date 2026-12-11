Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021067;
	b=POMv/trr8O4uRnjR3T2Ew9I839m9AdhxPRf9anizXjNLLUYGEuLuJl9L45ka28SSmat4
	 ecMgD46P/D35pagF8dVm7HIUjYypOnVzzR+2UC5sUWd4IV9AyBPeyz2QHFboB7UctEN5T
	 grhRik//LPXa063tMQCHge2AuIM1eVdOxBVDCvKOxgGabiwFjchiWqwPg2B2aauRNU7Ai
	 j25BkAYyh+YncZQ7YgbWt5dQJcw8UJbrCSFmnI6/6hRsNfxyIrD+El9Eq4ILRUHhr/uxl
	 FGi4PWu0CHTn7bbd9+NyIZKuv5nkH/Ypy0N4HDx83YEDdtJloXyUpbrYVbI6jgyjrog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
	b=wXi/MOVYnlSrs2rRh5AryGrlaNrJmOausHrueuZ1AQYtT4asK8/gj6gCaroY9ndzMCOQ
	 IViigG6lo6jGevgTUNeAc/+rCJsStCW5rzFEjfrWIW6R85VuIOm2rv2Jvv9PzjKOWsRFK
	 Nfl/2qMOpyiMVC6bEG5hXy0aLMEgqAFnZ/XH3dnUH9UX0m2epGt6kRB85uqm9ZM+SSPEh
	 UInp1X7uaD+5xTCoCsNRedC9UxLXiyFq4hKwqyTS3bwiAmVNZubYvwci5o0eBSdEx9f1W
	 w/nSijG93llsVgRqVFw4o1GKs9jYm8AK9yrGM/THsOacz3KjpiU1GvNDmnT7dCFtUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pyyGH/A+";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C76606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C76606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyyGH/A+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso14224985e9.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021066; x=1797625866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
        b=pyyGH/A+O+3kuoJD5W9nUTfgO60I8YgLVYXcXK9Z18Loz3c7KTEendAdiJqT61D5VA
         QnGNCg1U0UNyJ6FxO5bjtFgHMAkbHF0P30T+eLWFs7H+XJ4y0KfW8pFH3xm2MLgVmfFe
         RO2z1gjs9Nv+z0iEt2pjmLCOl+Js6NocIcOwgyUxgGyMrFQp6tC7Tkp5ZgxbkOjPmhtE
         dncs73WNaTbDr6Q0KFcdgp6RGWmoheaVrdFj1iWLUEW0yg6T3m9HaNW+i0uw9xbPTcHj
         p2STIwXyL1ouil83oIPqhtTnLAvkOUvHJRJ5TgAtrGBhei1u62tsHcp30mYCuiVEuA0D
         9w8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021066; x=1797625866;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
        b=VKhjIsHZ7t1cDTumpdd1nwasLyORoUH7FxqK9f7ntsIi2hzARYZowyJ+/0tjFQ2vk9
         JRmYZLb3e9EeQV/qyS4vSNXXlFkp2HSEw6TcFlqlB9/qy8oDzTZHuRcqCY+HUz82N5ij
         VcW4hwlRXeOZLTFmKdxPT99bbVgS4Xj6F/5B/pi3Y7PLg+FWEgCVqQaISFbn5E+5XBlw
         /Fer0nGOHu9qG0K3HMi90UgpPwK67YfdSInB5Q/KofB0jToezImbdcq2bsiN2ZB1JeSh
         x1JyuQzS0HDeT2grKFiElXhum7QTi+MMV/tAPefDKeIMtb5elSKHiN/cNtlDwvQ5cfL5
         nEbw==
X-Forwarded-Encrypted: i=1; AL+hErF8BKhONgPg1DAffTKYT8PsLS2fgiUKOEty/H3cbIh6hYM+RH8gvakwwgvi9FDjBYQ8V+1rs4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QkVOUQjZDiFjsDZAXNFlzSDtDTNYD2STiS372o0pG7Mq4M4qZ
	7FBpiTQ+PU8ipdQgXDBB1B9yHRoaoaPX4lzdo9nepDWr5qMEj3xsYrQf
X-Gm-Gg: AZFdTZc7Tg+zT4tp7dna38CBH5Ex0gEexjGQQOKa3HgqnAXTqu6196VIFk2DhbM2MdV
	iYk6G3mAb/VJt+TcWNc45F+mDlDq0vOk2uimVVtBDpkJaZRe7y7KvWNbilzp44QRRP/NAwnfQ2H
	pCKnQbeOqNjfNDdrZhJzTnLqrrzNzOaIOKedzMLQkKXIls9mjD1CmwjkgzDF2N/TxUM5b2IoJRM
	qWmLVuE3dt6q3yeupo13JGZmN+JtbZgmY8U4w1CSxHJRWcfTTegLp21qMvc1MCDT6duDDbooskh
	Xa+Va4Zk4iUD1mV+lNRlOX34xgZeoQaXKwygssXp7P0VIp9Wp/VVI59xz4cch1xXU/RZFlKXISm
	+UZwHJ9ZyLoHDLGX/NugyP+nc9YACyXT9xKrtUhuWW43XDiKAZMQ4czoDDcClx2avq4atHvEJt+
	RIRsSBJZTZVpfQ7fLtW/1CFFWEl1++lDX8URsTfIM/fep3EuFpK8jxXRVM8bJx7DjOyFTAOBVnJ
	/SlJcVK247rYLULvG1jtJ6vhSSMqcjjV5ySaxDl+hXX4PUHtBuUYydXXLEdN2JCjL6npL5RqoTy
	BMpc4Spy+siWyan1oJsIt4u6xBH5kR4xeeLiYX1tyI1kRiEOvpv9o01+m7I=
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc290e4118mr74572385e9.33.1797021065733;
        Fri, 11 Dec 2026 12:31:05 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm36867915e9.0.2026.12.11.12.31.03
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 12:31:05 -0800 (PST)
Date: Fri, 11 Dec 2026 21:31:14 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: Mario Limonciello <superm1@kernel.org>, mathias.nyman@intel.com,
 gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261211213114.749d5c95.michal.pecio@gmail.com>
In-Reply-To: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
	<20261210204623.0092a2a2.michal.pecio@gmail.com>
	<291bb21a-3a96-4587-a04d-56051da98343@kernel.org>
	<274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 18:39:50 +0100, Philipp Plocke wrote:
> I have now run these variants.=C2=A0 Test basis is v7.4-rc6 (not
> 6.12.121): a plain v7.4-rc6 build ("7.4.0-rc6-d4main") and v7.4-rc6
> plus your patch ("7.4.0-rc6-d4patch").=C2=A0 All VMs stopped, my local
> unbind workaround disabled, netconsole plus a 1 Hz ping monitor on
> another host for every run.=C2=A0 All runs shut down cleanly -- the
> netconsole log always ends with "systemd-shutdown[1]: Powering off.",
> no panic, no hang.
>=20
>  =C2=A0 Run=C2=A0 Kernel=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 Measure=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 Result
>  =C2=A0 ---=C2=A0 -----------------=C2=A0 ---------------------------- --=
--------------
>  =C2=A0 B0=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 none (reference)=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 warm start ~30 s
>  =C2=A0 A1=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 unbind 0000:01:00.0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 NO warm start
>  =C2=A0 A2=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 unbind 0000:06:00.3/4=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 B=C2=A0=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 wakeup disabled =
on all three=C2=A0 warm start ~30 s
>  =C2=A0 C1=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 none (your patch)=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 warm start =
~30 s
>  =C2=A0 C2=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 none (your patch, 2nd run)=
=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 D1=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 runtime PM off for 01=
:00.0=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 D2=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 runtime PM off for 01:00.0=
=C2=A0=C2=A0=C2=A0 warm start ~30 s
>=20
> The three controllers are 0000:01:00.0 (AMD 500 Series Chipset USB 3.1
> xHCI) and 0000:06:00.3/0000:06:00.4 (AMD Renoir/Cezanne USB 3.1 xHCI).
>=20
> So unbinding only the chipset controller 0000:01:00.0 is enough to
> get a clean, persistent power-off, while unbinding the APU controllers
> or disabling wakeup via sysfs changes nothing.=C2=A0 This points to the
> chipset controller, and the regular power/wakeup flag does not
> prevent the warm start.

Right, 01:00.0 must be the culprit. Still not sure why unbinding it
makes a difference. I thought that this was having a side effect od
disabling wakeup, but it seems to be something else.

> A udev rule on this machine sets power/control=3Dauto for all three xHCI
> controllers.=C2=A0 Setting 0000:01:00.0 to power/control=3Don (runtime PM
> off, controller active) for D1/D2 did not change the outcome.
>=20
>  > Also, if reverting 555040535119 or its backports helps, I suppose we
>  > could try clearing the OS_OWNED bit in xhci_shutdown() - see below. =20
>=20
> Reverting the stable backport 1ea683080998 on top of 6.12.120 gave a
> clean power-off in two independent runs.=C2=A0 With your patch on top of
> v7.4-rc6 (C1/C2, and D2) the warm start still happens.=C2=A0 In all patch=
ed
> runs it printed USBLEGSUP only for the two APU controllers:
>=20
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.4: USBLEGSUP 01000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.4: USBLEGSUP 00000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.3: USBLEGSUP 01000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.3: USBLEGSUP 00000401
>=20
> The chipset controller 0000:01:00.0 printed nothing, also in D2 where
> it was kept active.=C2=A0 I cannot tell whether 0000:01:00.0 has no USB
> legacy capability or whether xhci_shutdown() is not reached for it

I suspect that netconsole stops working due to the NIC receiving its
own shutdown call after 06:00.x but before 01:00.0. You could patch its
driver to do nothing on shutdown, or use a serial cable instead.

This xHCI chip must have legacy support capability, because otherwise
it wouldn't be affected by 555040535119. My patch seems to be working
as expected, so it likely works on 01:00.0 as well, but for whatever
reason clearing that bit at that time seems insufficient.

There is one quirk which puts the controller into D3hot on shutdown,
supposedly to fix spurious wakeups on some Intel systems. Does it make
a difference if you boot with xhci_hcd.quirks=3D0x40000 ?

Regards,
Michal
