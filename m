Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798477448;
	b=dMGwS+AXaDsDagM+wimce17grZaDxfZA6qe7MnwX3jtkiagBEcjJTrzNjnGPvANpQgj8
	 PD50+KF5wD0M0ijL4nGziwZa1jzhx3NiuAZ8EGsmwzlzSYZTtslEcwYGlqiXg00uOoD8I
	 wyaAtdxktuT1zNOJTlZqR5bbjt4MMC0ujTpyltP6jPadWjVWhkPihoYVyi0qj+n6gE065
	 gQZPhDScHb023yn7FEYUTDvH3d9yx/D8jSK+y1aNLvBJI+8dLqOx10lxn0jFUTb+rt6AH
	 jKLloYO1V3L79+wf0DvrOzAYRcYxG+kQyN88sQpbuauTIlGzwksaXYHmTr1HlsubTxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477448;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=jsPa0nNDLeDgwW7NCwNWi+8nRbPor+LmQPmY7LFd+Hk=;
	b=bBLUOv6wN1AQOJwwYSln+urhQ4jcGouM/dLLft3VJESxaBlB+KtnmLjOBaEm00GJzK5W
	 CMAnfsm2ICyydu8hXqRwA1b0bYa3DLRMZjw1AXcKK93crNaDw3rK623zMm+LxD1cDd8ct
	 x7m6h5B/wybkamUoXOgiBmgNkkSteoBPR0WIvL8w7lf2xah40OcxQK51oh1lmOII9Zu3n
	 BLdOM4dbrRiXdON+WWPJCiHg1daBuFjLgELHQ2mLV26v1pQPogbdCEmumrbOJcg2Rdh1G
	 +AewniFfHqd93Hlq/77ZWSjqR9HezfqEsGEJ4jMO0iPEsRXbzJMzvrma7IF4Vb3K+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Q4V9z5S1;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4A5606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Q4V9z5S1
DKIM2-Signature:  i=1; m=1; t=1798477445;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:fKVgmyko3WhkP03X5WqXgIOxqcna
   vwFvCsOn5Rn8oTt/2zrMCJDWKE4za9oPXV6WBCE7utIU+V8WRDOqMJynm3arVtDS0Lr5uJLh4QF
   f1iN2XSjgOevfenkE/I0Cxm2yq5TmzIuHvnnCUftBKeP7rK3IelSTqd/SBLKXaTK0Zl/DGBZUgv
   fredUKL+5RLp9tTeMuMLapYc19RZg4PxIIpt0fAs6ggrzYsRX5NaeJhbzevpl5u1Aq1Ahg43pj5
   Cl7XAGo9Qqa2PcMwbK1lRnVpWmz+jPNgLGDtblyxjZSy5WV0XT6KwDZtNEJCy06isenoNFILoEd
   1kOdr0WykfeKSg==;
Message-Instance:  m=1;
 h=sha256:
   aZFbOnBalqE6qtPiCqR6WB1QIrkGwI+W6YAD7qSLIkI=:
   HXYhAL1qNn3zex3gmFYShTXgUC48ztCXRFMCnHb8y6E=,
  sha512:
   hdkXLk2v3fdyTJRaJvyad2gZDloza5abG+oKDJoxM42weVhbhJ0M76ZIRMkI08cXTSnI6GaFGrFgxlO4JoNnng==:
   oHYQpUbOO4kYVvJss/x+D5Lk28pnq0FONOrn3sJcj0GxFlsYP3HvA0chnpXUVNcsVl+GLxiTyzIu4cqdzG+Zrg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798477422; x=1799082222; i=wahrenst@gmx.net;
	bh=jsPa0nNDLeDgwW7NCwNWi+8nRbPor+LmQPmY7LFd+Hk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Q4V9z5S1JWpMevrkA+5ugCOYAgDt4mYHGh4ZUpV1Um+6So6k1bn+gYGRIMlG0/UA
	 5qEMBn8gTJXoyioZrZHu5eMLI0Ri/oCeVJZfqUN/WBbSdREwYB9tDeWJ5adGW5uN5
	 pcVBdv2yl5bJgOENKumPLWw8gU9m5AbZKzBV3siw5lLQxMX42fJiAO7FxgHhFlN/O
	 hXSH0PIme345SnjCS7zNSXXUAYYmIPWlI8Si63pUt7C4fsxyFzHaDO4XDguEomuxu
	 /GZO3/FBnUja24Wh+9QPVxFBzDwDWgXAdG7268cAYyT+XpmFR8hkMAFPE1vs4QUGP
	 8hKVdsF5eydy3i8QIA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N95eJ-1yMany3jYV-0175ik; Mon, 28
 Dec 2026 18:03:42 +0100
Message-ID: <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
Date: Mon, 28 Dec 2026 18:03:40 +0100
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
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Artem Martus <artemmartus2012@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org,
 Peter Robinson <pbrobinson@gmail.com>
References: <20261227142537.2488276-2-ukleinek@debian.org>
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
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3VNVc/C9Mt76QjB8IDuqBhBfjHteIyJKyWtNvimu+lcRFkVlI/2
 eaNFdAAAse2z2HhA2l6I2MVXYJuYatJ/xmZs9o5+fYvUaaoZSTBb8k+YpzccyVQoUyz7B4r
 tOvxa8XLDiBf2KD4RiKtRVoI6bPp3BVFfVIh/qoq6dxit4fK6/bshieM+i8W3bWl1th94Ue
 TGzhEjg1IOstcmDjcal5Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:xuW+UCgP17k=;pIj1nBPBDaqjka5PLT0dFH6c0Uq
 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

[Add Peter]

Am 27.12.26 um 15:25 schrieb Uwe Kleine-K=C3=B6nig:
> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
>
> 	...
> 	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> 	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm27=
12
> 	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> 	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,=
bcm2712
> 	 88.87
> 	 88.88 The installed operating system (OS) does not indicate support fo=
r Raspberry Pi 5
> 	 88.95 Update the OS or set os_check=3D0 in config.txt to skip this che=
ck.
>
> and then fails to boot. While some people report that os_check=3D0 makes
> the machine boot, it doesn't for me. Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.
>
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compa=
tible")
> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
> Cc: stable@vger.kernel.org
> Signed-off-by: Uwe Kleine-K=C3=B6nig <ukleinek@debian.org>
> ---
Maybe the commit log needs a little update, after your EEPROM update.

Eitherway I'm happy with the approach:
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

Thanks
