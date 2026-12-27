Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384471;
	b=ZogMw1LNLFyrkxq0qb3c/UTeOfrPt0Ha7RnR0lcg6kcIRjaXaN7PhZGJ+ikWE14TlURN
	 0S0ueOZJaSq4rvfnWCBduG/09mop1oVGfNYVWenJN/LqJx+9V9Yk7iu5tQvKGo9jBXR9l
	 gMGleM0cKZhBaPOXTimJOHo8TuFlg+U37IpuwQwZG/MX6GMeVMt3FRZ1biVcU3QLL36Xg
	 nbq6j1K5jsZxMhIP5O5F5VdYlk1ALSAcwQ9GF1K/ivupI8BicS9dtOd+M3Buk+TH55UD1
	 q+075jh8crPyaGd7UUK4mzq6JUPe/KAv4xyd0SE0NhqFKIQ43Czs0V2bcU+Kh13G/Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384471;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=13o1+SStM9IHNV7zkI9p0n+ZPlIaom9iifaiYdDvYyk=;
	b=a1AlUvCZYP4OOidJAmnE1csduVDRtbRqhwZqX6MZKy8Er28ZfPF2xSjAv1++lD3fqlnI
	 aAKMJInhwiBWKlZeVylOc1UISO7WmQrI0tpthFLgTGZ0TeKnQkjpIdvVUehupk1T9SItt
	 enD5Jn7P55eYLnFm9tQeIzMGQFuliK1dvjahlxDtF9YKODFSkePQZXh0VUtvHlzjW4ymU
	 uQFnW7gUsKseCG1H9hmLpp4Kpd+y9EOjhKC8NVUxw1KfagZsXcrexFJWZTEYK7+1VsTbY
	 aqajmFb7PID6alvpS9FKbBuwjNWVmg1/egMXxzQIpNjlsVa6Dqntf/9iwOBPGVSb0xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b="RaBr/GXK";
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCF0606A324
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCF0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=RaBr/GXK
DKIM2-Signature:  i=1; m=1; t=1798384468;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:X8MzDe9sDVE5g58hQYP/xTKL2NvO
   8p0NR3CwEj39ov6f9j7cUiqrFngqXRqki2V2LfMb95kRwxkGU3e+bibEpjn0ACVCY5kPIGjfpeU
   kHyDDfxUhFa6WRkInKfs3XYcCyU2daO5NgNOCic21y+aSDOtmNLVsU6AogYo2OeaNx/a5k897Q2
   1oGgeg/igV7FYFn0kdPbu783+BQR0aBzAxnzmDfm6VqZHemM6MwfIZUvvCIooKVZJa+9qXNgHHr
   j4alRjigo5GO0UnzqolwAGE693hUtgMHh1V5VNuFyw9c7VoDepHi9OPkTnUegKJF5N3MAfYQr0O
   1OQTWf5ahY3eKA==;
Message-Instance:  m=1;
 h=sha256:
   2xPFFe0OKH07fKVEAG0a0j9KCnTpU8Sy/Uz89JgXX+w=:
   /aFwlbq2k+wT+G4B01u5iVHNOcF1PIv0jjS6UE8wC6w=,
  sha512:
   08Q9izC2L4/07VPURYZcEwz1z9R5P1rCvNsKgWKyRayrMU6jmqW6/XfEL9ag+qbJ+Vv6wjqd41Eu3LqL1+ZKzA==:
   cRuC3VIsgo/bBDB/vFlSzrzjD25Ptvb33Om+p3hK2fzRdig7WjZTlW4LdDDPg2XCcPvhWtAekpvi5EVSZ/UPBQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798384429; x=1798989229; i=wahrenst@gmx.net;
	bh=13o1+SStM9IHNV7zkI9p0n+ZPlIaom9iifaiYdDvYyk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=RaBr/GXK1JGSJ/fvLCTvlWU470OIVsI+LrNGrHcudfGTYGDekxaXLHzM/qo+XC4y
	 H7wBW4hajrXWCIDLbGy1v+ULISn5tZeaYAJt91MRG8S0V6RYbhkv1RqCeSTKkKd2Z
	 FxZf1m7kv+Q1K02Hc22gLh3M0icMG4OCwTxchJMtt8XwSHMkzgD6gdH9A5lj4KhHb
	 N09MF5djxBStUv3uXkr2Vmd7imBS68ZtoEO3v/ayPzcAvn2roxa0kS6qbfSy0uFJK
	 SnWg8Lxw6SFmcN7AIgmimnV1OCCtqwb/XfQgF38TjO3BtNUUcEnln27MwL+svH8G/
	 ZN+qpNeR7bQo4rBBFg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1My32F-1yY1cg1eU3-00w85T; Sun, 27
 Dec 2026 16:13:49 +0100
Message-ID: <f1363f4a-6144-4af5-9d04-c45407dc7b21@gmx.net>
Date: Sun, 27 Dec 2026 16:13:48 +0100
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
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Gregor Herburger <gregor.herburger@linutronix.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev, Artem Martus <artemmartus2012@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>, Phil Elwell <phil@raspberrypi.com>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
 <azBmJwDKBRqGDbs7@monoceros> <azEZi38YEIVuAT5v@monoceros>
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
In-Reply-To: <azEZi38YEIVuAT5v@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JxAkU0S8BX+bngjmJzVtNv4VzdVsvlqW8hGzUFt6GB9AKmgPsuZ
 eXvqUdH9MYRDOFxa6ifNAuhQznM+hQ1GajJIg+Djyw65TOLrQTjubnyPUUb66tINa5yLiVx
 e96rBMf7epfO0ak/dahonOQa+97dF97xRWEu0/yL7fISTNPJsmQWX2BJeW5aMLHIilTW3Zx
 1sMrPzM0vBsl+wOIhDsig==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:mI565XIdF0g=;BjoEYDNqw4sOIqRbSHDzBE6UPjN
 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

Hi Uwe,
>> While the documentation suggests this would work, it doesn't.
> After some reports in this thread that os_check=3D0 help, I double check=
ed,
> and I still confirm I get
>
>   62.30 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
>   62.93 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm27=
12
>   62.93 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
>   62.45 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,=
bcm2712
>   62.52
>   62.53 The installed operating system (OS) does not indicate support fo=
r Raspberry Pi 5
>   62.60 Update the OS or set os_check=3D0 in config.txt to skip this che=
ck.
So it seems your os_check entry in the config.txt seems to be ignored.

Nevertheless there was a related issue [1], which has been fixed in the=20
EEPROM bootloader. Could you please tell your firmware version?

Best regards

[1] - https://github.com/raspberrypi/firmware/issues/2044


