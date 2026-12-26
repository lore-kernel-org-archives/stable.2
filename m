Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274708;
	b=yuQ/nHICyEIg0zzuOPT3uv6jPncyCPH6IEd7LgkzA9PZPRleuwJ/IfuV1xtqoU5viwES
	 hAFFIK4K5R37uSOvXYiVL3J7bmbmrkd0eA2iJfoG7TtcY9YZiVKT8/kT4D++233NF3Hm6
	 /De52QceK2Mo6h4DvXzfPDiQAOgPbdTmMQdxrNE/qHvJ04mlulNfS9FjOSURYWCAyjjZt
	 GazxtImZdRdeFFL6S6DpAoAQ2OdaJw/p35Qr+7BTL9sysi6nP4FjRJn8cMNjVmLsFbi6h
	 ChiNHVSR6L21Dk+WOijVxAzdDIfA42B6yJWFMoLNDS+r4J7zSqLPoUymnZx82LgQHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274708;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=iYUbPtrsMS2K3YCggR9cKl5d4FvRqPgkwnovCiJ20Dg=;
	b=SRJD9r/+mpE7k1DPm6wFncUuzleRMnGZC1KN66GgAngEWjPbB9P7RtlpOITOgSXBo02z
	 PnqR4YhK2Sp+PXL5pcZDCDmloHNei3nrfxeeYargRiM+wCzUodC2qb+gNr5Kj3fNHiZsD
	 icBdma23/3kNIlTPem1/T50RHs0EVjoGSC+nCCiDI1ExWFzFFWWo0FvZrPj3GpeyhP+jD
	 Yaojx8iQScDG/FuLNRNFCex15bJCBmTI2Wx72HQXOXQhKJxLc0yy2gKH6xkafhm+J0/JQ
	 K/YyWi2R1XOaadk44OHvbSKpB/2n9elsVWpH63U1ljqUG7lvSLkkelAI6RJDEa70i2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=AUTMVq1v;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269A4606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=AUTMVq1v
DKIM2-Signature:  i=1; m=1; t=1798274705;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:g5vO7Sj02RFhB5StzbH88BfstyXv
   YW+ogixzHiEZP0f78GbUphCSlDVw7SIIAU4u7lesDtq+fw/aorAV1vYe83GHhzTBe3SrxeB5Wzb
   DJYc+ll7lBdgJKas2u5GQdXWw+deVelZL2yxF3C/kSejIlxkkbaGPkaGgg+WdYllV2miRCYelRj
   a3fcG2edpGX+PBNOL4Lr4KV/zT6eiIlHEh1BKCvzxEgks7cQfJagmQIXW0X4at4xMSWVq7iTh+S
   0FeAbUaMIQKjBPxkq1NCEle/GJBU4EwEGj8me6xS+K0zF9J7CI6bdB33msHwT0EP9hyY8R0XOLM
   wThZrar4fbzngQ==;
Message-Instance:  m=1;
 h=sha256:
   1BcNuKZ9cdgrWZcivZPE+IlCZZZQm9DDAZtgVgoLrhc=:
   CjSmV+fUn9YJaLZ23aeYCB9mhuHhgLysQ7+toEZdsd8=,
  sha512:
   T25Xnwlu0xXo4KhkkGeL0/WX1J8fonHQ+SedLMD+Az92HDUUnwNzWJ8OHUVVUgLymy6/si2sLK30nCMOXQR6eA==:
   u9uA3ekwOucwbNHRLvzNQaBLWVaIJFHju6H6BBdePEWY9SH6pF57uHp6NUFHy70r3FEWEb+52VZzCItX+Li3xQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798274675; x=1798879475; i=wahrenst@gmx.net;
	bh=iYUbPtrsMS2K3YCggR9cKl5d4FvRqPgkwnovCiJ20Dg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=AUTMVq1vYCC/skOhIX7/Tqsb1ub8eP60AQj+VD3B7uIvEmc/M4Wg7W5054AWagqS
	 oMzAnsJlrqQ/9Q3xOmoJxTr3W8J1+TjsvqWCoo969Ymt+ntG1MzctdKbvk+wr0wim
	 NQGJuSw4dNh1sjopGFYROFzktqOjFM8Nrl4cx8fZdJVDDcCqCvtIebonSs+xpWzBN
	 gxve2RrDzKXMJVv744j25x8p/43ExZAQwKeF4Dg6hAMdue2h4nLcZPjmGWivYd0v3
	 wYoSpNHQIDw3gjOfQcgD57lAQRice5lfKtTdhtHIXTCxo1st1rDfcvqVMtHwzvvui
	 ckZ6Jyem7uqVrqjJ7Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MRTNF-1y1uVj2qAf-00OjA0; Sat, 26
 Dec 2026 09:44:34 +0100
Message-ID: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
Date: Sat, 26 Dec 2026 09:44:33 +0100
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
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <ay5oircIf0RCLGqV@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ahShV+CR5Kvt8y12QT6Hx9+SNZF1QWxGP1UI9JQMcBL7cvDS204
 6Aqaj8tyGiE/ZWOxv0UkX1oNjb5AZ7IGOhN7JamTqPRTCVfz2Cf1GaJQRBwBOOjjCXrTwAd
 dVO0DK4Cf6fpk9QkUSGaOZ11xUVrLjMMCUB3nRNaU7FuYqlm5bjsNEC0KXYf5sHeXFiytXE
 YpO6GuZ9fhzf2uQAkWdYw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Ckj1NSodAL8=;272dmQEWBDMFgocHHLe0Zlq2uZ1
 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
 X/KQctZYndNh3vgjIAGZE1EpSAnlfm6hWMrQg==

Hi Uwe,

[add Artem & Peter]

Am 25.12.26 um 14:06 schrieb Uwe Kleine-K=C3=B6nig:
> Hello,
>
> On Mon, Aug 10, 2026 at 01:46:34PM +0200, Gregor Herburger wrote:
>> The bcm2712 found on the Raspberry Pi 5 is available in the d Stepping
>> and in a c Stepping. There are two separate dts files. The
>> bcm2712-rpi-5-b.dts for the c Stepping and the bcm2712-d-rpi-5-b.dts fo=
r
>> the d Stepping. The d stepping does not set its own compatible/model
>> string but uses "raspberrypi,5-model-b" through its include.
>>
>> These two steppings are not compatible. Booting with the wrong dtb file
>> causes a crash at boot.
>>
>> Add a compatibles string "raspberrypi,5-model-b-d0" together with a
>> "bcm2712-d0" string to allow us to distinguish between those two
>> steppings.
>>
>> Fixes: 44839e2ac8ec ("arm64: dts: broadcom: Add DT for D-step version o=
f BCM2712")
>> Signed-off-by: Gregor Herburger <gregor.herburger@linutronix.de>
> This patch became v7.4-rc1~162^2~19^2~7 =3D ef76568f5191 ("arm64: dts:
> broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
> 7.3.x (as v7.3.6~2456 =3D e5038c8f5007 ("arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible"))
>
> With the new compatible string my rpi5 fails to boot, the bootrom emits:
>
> 	...
> 	115.27 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm27=
12
> 	115.28 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> 	115.88 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,=
bcm2712
>
> and then restarts, yielding a bootloop :-\
>
> Patching the dtb to use brcm,bcm2712 again makes the machine boot again.
>
> #regzbot introduced: ef76568f5191
>
> (Not sure if I'm supposed to also tell regzbot about e5038c8f5007??)
thanks for reporting to regressions.

Could you please check if os_check=3D0 as mention here [1] avoid the issue=
?

Do you use U-Boot?

I don't have access to a RPi 5 D0 board, could you please test if adding=
=20
the "brcm,bcm2712" (with os_check=3D1) as fallback also avoid the issue?

I want to understand, why Gregor needs "arm64: dts: broadcom:=20
bcm2712-d-rpi-5-b: add compatible" to fix a crash during boot.

Best regards

[1]=20
https://lore.kernel.org/linux-arm-kernel/20261214102017.132957-1-artemmart=
us2012@gmail.com/=20

>
> Best regards
> Uwe

