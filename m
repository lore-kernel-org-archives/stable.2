Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376985;
	b=B6L2cTmnpesXQDuKGrwfcFCmm9smd5uXPXbyJnV96fwJj5fyryD3ZT+oG0HsgKCaySBT
	 1cpVjFSJTZ2w5b3zcYfeY7/2ue840/y2opMeAl60ftvf7QU/I2nMNCyrkNCoT27TKp+TR
	 a51idkZ6GGNqmN4y03Cn+b9ny4+SMpytzYfTc4xwaAaY+NR9fazJgqcLu1IRglZ/mErMd
	 sGvEzD4oYADMNXN7I7/boPo7xahwenFgWL/JW5wqtj6Su/3X/Mo3y8fG1laYWqGYVvvKB
	 UIO6QSzHvMGYcuzgyryoSzbOxQzFj/4ypT1kSkAAnQk7FL/jguKPghf7aV6KFIPWfFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
	b=3r0bCvIWy3RpdGnpJaII9Jxeq/T+YLQ5GOf41AL8POV4qzDMOQYf4QEghfa4Eux5UKS0
	 h4tqRk1PCYO8xZ9/Z+TpIMEeDGNzXFiazyGI5diTgsAEOdCXSvDGTU7Q1qrkL/HzIt3tn
	 klRp4zfLohJImIVtvT5XgwmwuBGymAjOj8PiG2qWqG7hzRwlwIMUFQX9TgzRaXWieLkqJ
	 enpf2Bn2ZIkxWodI/k0I7nFXxoivrNnuqY27LjyuqNjIQ9L770SQ+HW6xWuGqryJLQLOi
	 aOb5eIkhiV/4Uht52qsKKdQ6Tr0GkBFh7/KhFzfwzPQIutvjSvQ1Z3nrW5UzXZHJabA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2vjbipa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62685606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62685606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2vjbipa
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71aea92f666so402318eaf.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 01:36:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376984; cv=none;
        d=google.com; s=arc-20260327;
        b=GCMtPRKsVOEk3O5fBrq+3/ZOlPn3cg+u0PmOQE6eeRVtUq7B35AmoU3FDm2P8e6sSK
         zsRDERaTfoYyzKuzbKgWYPWtP4vIi4WgPVZNAd07BI/XnfOZcvAHoeqikRoQiqOQ1PKD
         5OC0wyg6rd3wbQJFVs83j2iuswDFVQ9Q4esFsZLY3MQQig91is+8pKsxAKAl9bkEGZh4
         U/i18SH0LnrLTyuti1T4z1sjoJdSdV/c4JODpqmTmDMX4AS2hJk3e5pk0ldTZCvzUZfW
         o/WqxE+rBYYf0z2oTzzzWfDWFr5V3GTXbDc418vFNFSO3E4wyTKEUmkABqR55lNR+04Y
         tcqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
        fh=AMFuvo7q886LcTm7ZVW+wQVxaSmTew+l5E10NmWt8bc=;
        b=iNBWNvQKz3s73iQ9mJy7e+EdNYFIXGudThuc7daLTQ6kJaap0v5UNjGcvbviWyiCh9
         ABDnwpVF8dOh2KKcE10zsqCVTGYLyreKEzplh08CNDlkTnEZXhO5V7I8WcaONEy1QRGT
         FlgJRuihC2PzR6/Ig8Ds7UZtmSYaZ58ovhOHh7/DlPRiORmOQEPuG/noiZUaznqiDjg3
         n/DEkvK6VSQsv7jhCOAyKZFAh5gP7erWubwO5GQMwXKF+vDD0BTzmJcyO0dBTT2g1Tv2
         aBzKjRQK6F0pgQUTKQyRt6tqAIqLPaXwfAxpXqOiTDU6Kv81JI5Dqdr0GzkV6G2EwO9I
         AOaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376984; x=1796981784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
        b=v2vjbipaQuTIVQzWwRPODzOLuvUN27G+MvAwWDqOB63bzSnRvLYZyh7ZIvVTNEKC6q
         wEahevVuxLMSEDfxCBg/59b/fOPoffuY8tw8Sf+iK9IjW3YiKb1xEbqYARqAuMSx1RC5
         wEepkJZRwKVlN6X4yHBa8QH8CxRodTDB/6r3ifyKn7CK4wp37Zi4q7SkS1EvczMdlzk3
         VQ1ZsJKJW5zSp4uaHBSDt+Lfw9Gmj4I9rHmqfpqyBAS8XhOGOPYoI5XesbBxRNEPRlnY
         A8HLgQ2MN8N+MUW1GYGbLopMWkukRVSoO8Cj+kamr3Gi84+XkBBwu2eL6WBZSm3wNE2Q
         RA/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376984; x=1796981784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEoUxwoU/edz7sfmEFG078gxwI5loKR5hwEQoFYfRR0=;
        b=DE12RBWv7BXoRXl1nxnekOe8bXEEyarWQA/4ME74hApowwacYKgn8yn8T6lt2BO8NM
         26a1QWm5lSRRrBkjHeSzH+LVOb80+F+Gn77Flk6Aty8MByAIBj00nNhGGFqzA36S5qAb
         ZRLGPSgvNpqlkYVL3ZoaerzWRarJ62DXT6fSWKfVQ1b9Jl7x3orAVGeCNytxMzs1pKlr
         Xll0LgogwKa8F+vOKeD2FwXMf8cTisanSyy2ccsXR8HWMohQ2p8nBQUN5mEpyB+b9nuP
         iCtSWrJ/le90KdkDAVXoYSzygCLKjyqIsBqvnBva5ERYa/O8opymECvfU/JwvUBTtYEi
         GNeg==
X-Forwarded-Encrypted: i=1; AL+hErGwjF3vQgp3VlFo6GfWSJUTtaJaOGo/X7lSad9gQphatYCiyKDqN7ENI5bk4788lol41CPFcro=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xfyUlvyQWxbh9PTI02gb/sEFafRufZiQP24zfIDJMgFhXqaFw
	zwwPiHIZqlnxC0u4xWnXCGl4xRpKFxjGsS++d1sZd7aep4io7GJHEWz6IM1nTO3fZHX7LmMUHZ8
	PnfSnGUi1GfRq4e+WNzjeQXNr0+ilwfA=
X-Gm-Gg: AZFdTZeRPHdMog8b1SGkA3qy7xOyjNZUjk0+4uBRPOdWaDaARF2aKW7uOjQ/Edh+0iZ
	U4I9oC5HL/5Wwp7Abodx/RiGia8MRzrxd9QK/mVlVvL0rulnFf+YU12u01wAxiKhyx06RA+tpzk
	UXnb9aDPwvt5Y+Q7cxWnJETMtGt7EvGA/n5LgC5OjJuXGjqAuqbvrluLRystZmvASKJq8FmEbNv
	xLHOEQqdHlEgyoCbg1ESr/2SFd1CAzEIjXQaxNoZDd0etQvgr7ERn+PPmmX5g2h2SMcaKeyjnlZ
	tCbBqXkUf2tDtac0AqMSEtI76KueuAHmwxpZaAFSp0DtbiJwy5PBnvFyIf6ZeRhSo+YyChsTMNY
	oXmdbj9jHWOgw0jpijHH1JpWhltz2WNl12nqO3KJTspFJSpXe8oDhiV6BwiKsVy1WRR05Ugg/oY
	AMZkDV1jWJGyTwpYM1
X-Received: by 2002:a05:6820:f035:b0:718:968a:75f5 with SMTP id
 006d021491bc7-71bf2079dcdmr1163460eaf.52.1796376984329; Fri, 04 Dec 2026
 01:36:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com>
In-Reply-To: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Fri, 4 Dec 2026 10:36:13 +0100
X-Gm-Features: Aa3M54p71ImWqEr1QIp-chEj84BuFsRDB1dgtAm2a2Yfb03FHadiiSH1gX6xfm0
Message-ID: <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com>
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for
 real chanctx drivers
To: synicalkid@gmail.com
Cc: lucid_duck@justthetip.ca, linux-wireless@vger.kernel.org, 
	johannes@sipsolutions.net, fjhhz1997@gmail.com, stable@vger.kernel.org, 
	Brite <brite.airgeddon@gmail.com>, Lorenzo Bianconi <lorenzo@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, it's been quite a while since we last discussed the
deauthentication issues affecting MediaTek chipsets following the
switch to `chanctx`. As a reminder, the issue only occurred when using
VIFs.

I happened to revisit this issue this morning and ran some tests
(kernel 7.2.11) to see whether there had been any progress, but it
seems that nothing has changed. The issue was fixed on the 2.4 GHz
band, but it still persists on 5 GHz. Deauthentication does not work
in an Evil Twin scenario when using VIFs with a MediaTek chipset on
the 5 GHz band (let's say channel 36 to rule out any DFS-related
issues).

Are there any plans to address this, or is there anyone I could talk
to who might be interested in investigating it?

For the time being, I'm still using xpz3's custom 7.0.0 kernel, where
deauthentication works perfectly on 5 GHz thanks to his "dirty" patch.
As I recall, it was a "hack" to work around an issue where a variable
was unexpectedly NULL.

I also remember that the proper solution discussed at the time was to
fix the `chanctx` implementation within the driver so that the
variable wouldn't be NULL in the first place. Is that correct?

I also recall that nobody with actual programming expertise (rather
than AI-driven development) was interested in fixing it at the time.

Is there anyone who might have some time to look into it now? I'm
assuming that the simple variable "hack", although effective, is still
not considered an acceptable solution by your team.

Honestly, I'm pretty sure no one will reply to this email, and I don't
expect anyone to want to take this on. Still, it's a pity that some of
the best Wi-Fi chipsets aren't working properly when it's already late
2026 and we're heading into 2027.

Thanks and regards.
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El mi=C3=A9, 1 jul 2026 a las 7:47, <synicalkid@gmail.com> escribi=C3=B3:
>
> Tested v4 logic (applied as v3 diff, functionally identical for the
> real-chanctx path) on bare metal =E2=80=94 no VM, no hypervisor.
>
> Setup:
> - Host: MacBook Air (kali-rolling, kernel 6.19.14+kali-amd64)
> - Adapter: Alfa AWUS036AXML =E2=80=94 MT7921U USB (0e8d:7961), mt7921u dr=
iver
> - phy1: wlan1 (monitor) + wlan2 (managed, connected to 2.4 GHz AP on same=
 phy)
> - mac80211.ko built from linux-source-6.19, v4 patch applied, loaded via =
insmod
>
> Test:
> Injected 802.11 beacon frames from wlan1 (monitor) while wlan2 held
> the sole chanctx on phy1. Used scapy sendp() + concurrent sniff() on
> the same interface.
>
> Result: 3/3 injected frames received back on wlan1. No crash, no kernel
> warning, dmesg clean throughout.
>
> The managed+monitor coexistence case on bare-metal MT7921U USB is
> stable with this patch.
>
> Tested-by: Glitch <synicalkid@gmail.com>
