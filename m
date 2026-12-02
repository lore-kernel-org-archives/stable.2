Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226782;
	b=IW9G9FNh6wly5KP5VUb9l2aFTDd7GPXSPUfJB0/amGqZRgXFoYiYh29CTelXiwNriZXG
	 1kLzi52NVn3cJMu/dyaEF8oudLHH3EEUpeiZnUewyuiimkVKnN02jAkeiktgYaNd3jI0t
	 wm864VR1soTd93KFpJ89X1VcxRn28bVNDiy4toF3/zgcvN8Pzr4HD5F2rEucyZdpVZg5L
	 FghMNPmJYvCJB+zpR1AfZjkCsl8X8qXYPEdmACRmaamz4bFv2PC7y+cxlKiIuV9WhWtik
	 Ch+gnGKakRLK8DqI3kH3t3/hvbuaJ9s9gfD8FH5nU88sb9Ejo6VCbp8FCimsWMbrlWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226782;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=JKcYlJMlL6/qCsfkAWghR51/IOcIRmGQcNcG6woApWk=;
	b=G7+Wgus4F2NAHGZn6tPpPba9LGPemg6OhNAFenygjQANmJqUzXRqOqSUleyzyhvX0HEt
	 VHyq5yVgtQPHHeKocac87hCiGHoYgaZZF1kVDcjSgKuJTp90dE1Bf76u32oVahrZ9nauC
	 Edii/3f3Tii1xw0JMzrk8NRWX9aFrfPCSiLIGPTX7bPZij6NV9SDzu9hdJHtjTZgIZ8ug
	 7gSqVNHxKX7849Gv+tHpw2iy2npSVsglsti3Enjf6jKNWA3oiKy1OK1W1uWMuPYLGAoC3
	 m3tJLX2xLc35ol+SGukzb6lxBawKzXukADROtTT2AofEdtqDIyDpcbUKPx2u9BxxAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=TGplEKzP;
	arc=none smtp.remote-ip=212.227.126.134
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32516606A327
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32516606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=TGplEKzP
DKIM2-Signature:  i=1; m=1; t=1796226779;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:og7KXFrrrVR0PU7aQ8cx8a36glJi
   f6DKILaf3h5uedAqwLwnKznADORC9wJKkAvLsKP/xlmeZBdNlzcaDJG4+eAGW5AcqUpJEpyHnHg
   cONu2RO3/WnyQB5CsWlJWJbmGfxYW3nGtP2edtxBz8dGgdESJedi00io/o3VtVli4KvkWGS+X1l
   paDH/mkgEgsWgStnQMZOEEEutOGVvxByDdDH8w2bCvetDCH2lo1mt+C8b8pOiMxu8j7sWpgvG5i
   HeeQAPO3TR4qVWLxrl+mo7fwU8QCtODtth1oAgoq6tVXno9JgI6XHyDJeQnWgkK9u/pr5K6rh/3
   5ObqlI+Vhba0Nw==;
Message-Instance:  m=1;
 h=sha256:
   01MEklpRCd/luLLT6xKLRclnlD6g5PuBmlehDu0rErA=:
   JKcYlJMlL6/qCsfkAWghR51/IOcIRmGQcNcG6woApWk=,
  sha512:
   +ax0/Ap0INQDK/un+VP/6AgMsnW2JCCEvJ0OFFIZMlVvCXXjzSyCdP5PuAsI3QUqxl2BE6JznofcDXKn82x0Pw==:
   IH4+1oOO3v35wZRZe24MzSh/LIlstXKxPYf76t+WWjXVPrJRS4bHL5iHszeqjMIzIL1Y9mkw1Y2A8u6Cp3N+fw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1796226761; x=1796831561; i=linux-dev@morknet.de;
	bh=JKcYlJMlL6/qCsfkAWghR51/IOcIRmGQcNcG6woApWk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TGplEKzPAL1ixC2wOrmKQnAZvkDAM/CR7y9LSV7IYVg988s/FUHeXRmYCss7jK1f
	 pynZrY4yEcevORx5TnMmDoFykoKwbsYWqLrIabyTQECJZryd2V8GwMrGhrOaHBGKB
	 r3Z27qEecBaDQ27A7WzlGESeNh1iCBIkDgiRtoiG8EmbLbd8ULvAui7cpB9LDDGzo
	 GHBH5mtXPs3icfsNj2+Dd3FBsx06GPGrRa9nep2+5xqEmL4NX9WGrXLGUgv/Hdem9
	 2CMI2UktiFdWrbN5z85q4msYV7tEhiWPAM4ipsbNkRQF0ToNqRXSIyWCGImXwfkWc
	 V0+Ktlf2wIWzdeeTJA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1M8Syu-1xUMn32dIe-00FrFO; Wed, 02
 Dec 2026 16:52:41 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B2FqeTc1020007
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Wed, 2 Dec 2026 16:52:40 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6B2FqeIG1024409
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Wed, 2 Dec 2026 16:52:40 +0100
Message-ID: <0679839b-d603-49a3-a065-9f16f1bbaffd@morknet.de>
Date: Wed, 2 Dec 2026 16:52:40 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] input: amikbd: fix scancode to key code conversion
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>,
        linux-m68k@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201164021.1170152-1-linux-dev@morknet.de>
 <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
Content-Language: en-US
From: "Steffen A. Mork" <linux-dev@morknet.de>
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
In-Reply-To: <99f5d4890e592841187d73efeb7f4fa5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.4 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:66lRA5NP/jP2heTusbxW3twDhEpbdBMNlVNwC56qF5osNoFMntH
 2tJiF6QaujCVQ6gyP6iML1gBRLCpP5OEYqQse/s4zVJYoc0QKB5DVYHbZasCTckjBUwBEUR
 i1YgV7+MLW4Jey5/2XFAt9GaXtbo57um/KfYj4SFnMDUSHeNcTj8gS8L3dj3b9PFRJjO5aC
 cfio4H/ZyTwxWQhxQwu6g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:HBgPpSEi7Oo=;zAZUb+9XXzWWIbAeKUcLk9c2kA/
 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

Am 01.12.26 um 23:10 schrieb Dmitry Torokhov:
> Hi Steffen,
Hi Dmitry,

> Commit 5fa28ea42f28 was an intentional change in 2006 to keep 2.4 Amiga
> console keymaps working, and Roman Zippel pushed back against switching
> to standard Linux keycodes when this came up again in 2007:
>=20
> https://lore.kernel.org/r/d120d5000705031217h64db0644qb1e8bc8d8af6e78c@m=
ail.gmail.com
>=20
> It has been the driver's behavior for 20 years now and changing it will
> break setups still using existing Amiga keymaps. Unless Geert wants this
> change, we should leave the driver alone.
>=20
IMO we should rethink the 20 year old behaviour since there is no
scancode mapping in evdev and X11. So X and espacially xterm is unusable
with the actual amikbd.c

> Thanks.
>=20
=2D-=20
Steffen
