Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446486;
	b=MBwymrHcuDRcUiFkHBXNFHLk5GHjRNU/2uI1IXuMohnu2IGJ81vlK2nWAWLzvCnH8/fg
	 pqSCHOe3QQCkcioETw15AJqiCIygxChrggZybLvHDCBMDjRz8ZijDdeImGlhYTTyr0Rtt
	 7h8YcxKwr+ueeQDzSQzwSYBDxG0sAuAZ3a9oRkT06+eZi6ZszWHnknM0HX35Wldjq/4Tj
	 Jk50fMKNuLW80DHInXVrFBw8NqXLuobUpjeJoSkE9yAlGiKcyFO+TPoSvmSjNdchO+T6b
	 if5AtSW3J1txx+z2Ipp8yo/7vqPnR8eoALiOkxSlaMLTLjmpw4DiapMMQeaHNm7B9bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
	b=vU01sFqfY3KmWGNoCIcmR9SboWLXuLPu4zP0lRXP8ysjUIu7uk1HGodL+ab8GBb1h/yH
	 l1Eiq4PhJjFVovL+bwoiVM5AbvImnZO/xEonp6QtgC5YDa/aHUw9EU+Tf41ziF/H7C6g/
	 Joza/5rgdb0R9sV7EOHnjmCd53y8nffE7y4W5pYLo+94iq5I1zwHuv5XmWf+zUu1kLZ/3
	 MnawIs2MFNj0a8PqyKxbsZxzg8oCl5p/k8wF3xhAo6zWCKtJaZgnuT3tDVFYA2QI9+XDJ
	 aYzaTAU9/rI3Vjk95t2ZRfavhvE5zDnlNHug7ZgHEGoiUn7DQwqciIaLOACOkk9ECIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVj+C0wK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AB1606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AB1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVj+C0wK
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so2937262c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446485; cv=none;
        d=google.com; s=arc-20260327;
        b=hzDzK2lJQx76nN7KdpAdHRJ4Pqhu/JHxuSYHOyaSioSPuzQrlGiJ5I49g69C/d5hRT
         A5onZyJgR76bGm9f8cko+7AJW8t4U0KZFVa0E/akpzs5g+Me+UyG0cFH3WEVQbJv3giy
         0qpzxBkA6NfYKG1zY8j4tMdHCjbxe8o9EPKM9YTGMLKxTHR4SprS3odUmpW8Lc3yFGSN
         jaGNv5KHgzoYBNEtIWPu5qwo+pE2A9RPgPiGiNy46YCVnHiZwxCZCElb1KTpRJAOTPFq
         DMa8vT70bNLKqwKIgn93O555iMNhWLmeEjtwY6ziHc6VDSZrSub4+n/TnsHRSopSssU9
         yWHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        fh=4ULdYcZSWSEmb5SdzGO5p5e/FCy3Ke6n1gAGDtQc+gM=;
        b=PbZM3bQJDwX58WC2YdkqwGPrJjURUDqiRhl9DFI9llHkJUGbPia5VQaMlYy6POcWyu
         yWd2fsLc8U9r0pUlbZVKHKt+Py6lVaP3ABEaCnewoF+D0odIsiDU2YvWXO4olkMicpl8
         a86WBLxZnu3prjwObp+sgO7/ECdW99Oe5khdCWJ+4FMSVzqGmdxDnldFnqY04YLbE+o1
         JVU4N+vDVFAKwrvyb3AjJw4MzVx6nUklAiVlakUxt7chUblbT+mWGJFzXUE4VGBExSHt
         qMmHzcFy5HJGjlMus3WXt2Y+c7yfsicNPLZDhx1WUTsM7NB3p/hd592h5WqccOyU46cj
         HDNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446485; x=1798051285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=cVj+C0wKt0NASVbFzJT8pHyt+qugqppnryEpoPqBO84JBd+tCDd5JDsojd2fgL3+Mg
         OZ8mJllCgfBE80P4iF0Yhxe7MLreznfjjVDo4uVbAsj0YNRShY6WNtO2RZKhJuQkFbHn
         T0YdqRCrMU4oh3ormyEgMnPoHqeL4kVtsNGOiAr71qLoXDRtvd/+C0taSZ7BsdE9K+ZZ
         MeVbtmHod9xEPVSx1TxafaarEeLnTGwr2Z9cOrN53+6qS/7BDgY6N035jgZHdFsDZIxf
         S5hmE0ziPGYPmh+wSTKSh0S/hR6vjnAbjuTa6upxOzbyF7n8IP/nr1ePrUAl7wyoSqVX
         96GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446485; x=1798051285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=QMEtmsPgb4844p1To8yqCGAYYNdou6ydeQ0JoaKEWGjVApfGsAJmxZ6KOYNg7A5Uhu
         613nNEOmG2V2xlPjMKEw0U2NpXgoao95ejHuaQd9C0vMQ8pOD8YDvK7jLR6YtFTkogH8
         vM+dfB0M2+hSsb33Q0rDH/m7lSw38/NMDSOdjx6npWS45HQwVxv1XTnzp13bnUgUYI6i
         OdPOJuCoXudgAsguf1vdr89i3/yRXevgrqdMHDGQK3ulVKSTaBSPBtgfpMTN3CCKXRtj
         GJ99z2MSi+CDJ8Gww4M02sIZsYo7jCDoTtPdIoqJCmel2xwND3/ezFhPTTc68qSrEcuA
         7n6g==
X-Forwarded-Encrypted: i=1; AL+hErHW6QzcKJVQBurXOQta9xHzxXLHh3gkBO0oGm+vh8LSY6z2m0mM7nd/mdqB3PPCjB+dHrz+FP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0rHWTrk70v0D4N8rhXuYtU1LK3tirJIZXox8+BLqN9eU60Bqc
	P1CKtixCyS+XJh2PBAigTQ3/1YDuTP+Yzwsw4EELPR8fgRmpK70QYXXmW4YqTVvr9mfMW3tXufK
	SEEpxRi4pKaNLcatc4/UAqf4v1hlgfuc=
X-Gm-Gg: AZFdTZd60zwTz71UXHYNeMzcXTRRfgwafgyof7qNncga6fTXV9k4uQXnLrJYQIgjcDk
	WUKbbVLAbTRRah7ba73FA3tHGkyFBfWGlVUR/JqVN3cjmMJss4R5MXXZjQ0s1iUxA4P8JMbW606
	apuKBaaiTsMAkjig6vsLmfg1Loy642JcqnJBepMbDE3kAb8mGq6jFhA+v7NS3GXGi9TRClmheAF
	R84ivBrvgure1rrmvz/GSlZ8+D2ccKB4eTefLgZDSgLz1xvsCPCoVm7sVnIsDmM7PnI2B20376v
	FariLtD4jeSx5Vi9lnno6lxCzwnf4l4CG3rpnZIbP4Rm/igXil0IcdNtvQ4MharVGGF9CxPwvs9
	tk2w+bfhhUz2VHcPFTl1dEVAZYm0CA9jyzKQFN1BsqolReNmc+kEUPtackIS9Wiv+FC9mB+qEpb
	gkuGdBtQTlVUrIdsM=
X-Received: by 2002:a05:7022:282:10b0:1b6:2f95:597c with SMTP id
 a92af1059eb24-1b8ec2c5beemr3032670c88.21.1797446484597; Wed, 16 Dec 2026
 10:41:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com> <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
In-Reply-To: <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
From: R H <rhaag71@gmail.com>
Date: Wed, 16 Dec 2026 13:41:13 -0500
X-Gm-Features: Aa3M54pn-AGwj7oR4BaMveWSG116KGELR4I4YMMlCHNjuhbqlBSF7bn2vwaohDg
Message-ID: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: christian.poetzsch@kernkonzept.com, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Rafael,

I can confirm that the USB power regression is resolved on my ThinkPad
T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).

Physical acceptance testing included:

Booting on AC and battery power.
USB flash drive and external hard drive enumeration.
USB hot-plug following AC disconnection and reconnection.
Suspend and resume on both AC and battery power.
Lid-open wakeup.
Hibernation and restoration on both AC and battery power.

All passed. External USB power and enumeration are functioning normal
now, and no related kernel errors were observed.

Thanks to all of you for resolving the issue. I appreciate the time
and the hard work that goes into it.

Rob
DIM8 Labs

On Tue, Dec 8, 2026 at 2:25=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Tue, Dec 8, 2026 at 6:23=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
> >
> > Hi Rafael,
> >
> > I collected the requested diagnostic log on the ThinkPad T470p running
> > 6.12.121+deb13-amd64 with the following kernel parameters:
> >
> > dyndbg=3D"file device_pm.c +p; file glue.c +p" log_buf_len=3D16M
> >
> > I verified that dynamic debugging was enabled for both source files
> > through /proc/dynamic_debug/control.
> >
> > Additional testing produced the following results:
> >
> > - Boot on AC power: external USB nonfunctional.
> > - Disconnect AC power: no change.
> > - Warm reboot on battery power: external USB nonfunctional.
> > - Connect AC adapter with USB flash drive inserted: no change.
> > - Disconnect AC adapter again: no change.
> >
> > Both USB root hubs and the internal USB devices remain visible
> > throughout testing. External devices fail to enumerate, and an
> > external LaCie drive shows no indication of receiving power.
> >
> > Unlike the reported T480 behavior, the failure is present immediately
> > following a battery-powered warm reboot on this T470p. I have not yet
> > tested a completely cold boot on battery power.
> >
> > The attached compressed dmesg log contains the complete boot log with
> > the requested debugging enabled, along with test markers identifying
> > the AC power transitions and USB tests.
> >
> > External USB functionality is restored when booting kernel 6.12.118.
> >
> > Please let me know if additional diagnostics or patch testing would be =
helpful.
>
> Thanks for the information!
>
> I think I understand the problem, please see:
>
> https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCa=
Rw7ptF=3De1zyFQ@mail.gmail.com/
>
> and my recommendation is to drop the problematic commits from 6.12.y
> because they turn out to depend on other changes not present there.
>
> Thanks!
