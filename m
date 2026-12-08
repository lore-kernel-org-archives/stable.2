Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735318;
	b=aBvTAMcg7U5z23c7Rw+uMcV1p8B7hEsR7CoA3DAMye3Ans9tW6gWR39U1AbHUN+/cr6W
	 rIL4GVtclX9x3x+M0XLExneu/zspwDraEOPEJQLGoWOpp7YSxcfpxGlfgGtSh9YBUEI8u
	 wtLr9FLktc2UYJFEWc4l9QU3CVWOg1eBQb44a2rYKrzQmxfYyYza+2IpZKPoUZ4ZNy9gU
	 oht4+sq7mdVybi3VK0sPDWJCtj51uVjR+DkNtm1aZ+Uv08Mz9lknRGHc/g519r30L2SCi
	 0FEIUCjlOxYui3Guyps/KyYLnaabDUP9TnrSJa9CTx8pnUPmaTvFif6GDq4fC78dP4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=WHoooxbCWUYUiNOY8f4A357j9yZpAdgjVkpJn7aOjsc=;
	b=Vf1qjQRHgPG82z+DnndWd9IXG0qvMbi1tE0mx+E8AhLVDywdoh+YK4S4aPZsdTpQ7q77
	 cVq/xh2ZIilOAVK1EsrwzoqzdGgDsfdJkbpjmbDYCaUMQL4r7F4wl1upLpJMWBfOaEQtf
	 T1LeegPo/qFqcPd5LjH5BKDl0c9Sqwrpd9v0SCDtM/Vw+C86Eb4HoDq3ujCSe925daGjP
	 +qAGShtjg5YG9giPpBc/gp2eFjLFZ65p8tSIgi7e9Zypl/94JohJ+E5vkcBsEdEMGEKrj
	 Q6mOKju3oVZeJYddgzRmFbQ8aEBuBr51YGZ/FlFzFGbimOido5ibD5rXg7mggW3Kqzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GqctifiR;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E90606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E90606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GqctifiR
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552751333so340905866b.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796735316; x=1797340116; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WHoooxbCWUYUiNOY8f4A357j9yZpAdgjVkpJn7aOjsc=;
        b=GqctifiRfP6y2u7V70NiWdOYRNUwgCqWos5h//R1vrAV6guU2Gpqwyqhsn7x9gS6Lv
         ifUNcKtR8Z9/zjl1me7wsEDywdCZEP1kV06nr803AnoRRbjYwVSdsYRQfbM6OqKHxgtE
         NGeSgumR44tByae1z8b7M4Xmc7KpSVcC7GXv7Br2id1OFi9fGOkD6576SHkiP0/I1BXw
         i2OZTbe3ctFnfA7r3FgaYf+giT8h9g3hc29JBDXrm2ycKlQ1fB1MpfXsSVN+/IxZnVuv
         OPYJZ5BZwg1e0YSC9RW5pSAKj75VdvJDODtX24A8kXVcuHXZqu47w+MQv6eUhUcP320a
         r9Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735316; x=1797340116;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WHoooxbCWUYUiNOY8f4A357j9yZpAdgjVkpJn7aOjsc=;
        b=iXVAYBkTeoaBEtKTtnE8upiqA0Sal474+hlLMPrkCQcF0uYnypdwdcRVBhamhLBX8L
         JxjUEjw4yNXaZbZIa1KTbzoZFZDAtE6QLTQ2GdDEVK8Y+DgjUYR6MG3i5viG0AMyP251
         d3SmUccoyGWUBbZytGvWWvCQGzZz+gwK/riIDfpF3Uzyefttslxtw6cCO3hfzJz9kHNw
         6q1ClcrwGljpPccUBrMsw3Ozw7zAMQMmsBrYZaNro3AfgQrWwO60qalUeT0IbQCUUJvY
         pLaUiroQvgd2W8WWOECkJ23HK+byeR/gFiLu857rjY5NQ24JDuL7fmZ1qsjRJcFm4nPf
         yJKg==
X-Forwarded-Encrypted: i=1; AL+hErFLQ3tC+0U9zu8d3oNNjfQw/cOdzEjKh+JMb8abquzY149o8WAp32jnRH3HlJs78jEhIjW8NIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3X/2ruAH8TkJzV8mN+m/fw7y9qObiOt4UdHY8nH246ZcG8wJQ
	TtfQipO/IRloC+eSujQWHYf9Ui4414275X2DhhrKWi8+2bO9gCxVUpaRbkP8rHk15nw=
X-Gm-Gg: AZFdTZe/+nQqrhU8VT1jBd7bNOPtkrLZT6OpVxB0kE9gvKxcC1AaIcc25bY/CMHnKSJ
	RgBDC18VFQYV9BzKNB7LlJdZUzYuiHadguwcIzr2AKnUFJtBtcA9OXe0mNhWM8jpzKphBcHtRXR
	4Lgzovu8NtsUeKj/rlbzGLsDK/QM7ClOAlRtP8QZXU8Y8P0RANOIgQ8JUfCtG7WFhAIFkI4pDtr
	vNFN1VfOHNVGiS8IDB7hdLPtictmZ3nl4UU/ELrmvbKm5iwf7wPqSg09Zt8TCEZdxuLaPEho+e3
	eLG9n8rRu3VogV3dsvsrtaRzMAr2JWAynhJCEQxOyIa39sTNVBgHkHdcnNkQcD5iK8VIdt2yk1g
	K4sSdzM1OQDnjgAebei8izF9y0xC5v2fcenhl5LgdmtCkjwXJuIQM+lFdgpqy4vKKo3XNFaqVlv
	lR9qc/tEy4aoRizA+DsauTBlHku/OMKJOOb3RjCHNGtxfVjSseIObFDDO0oYrZoyUYu1mnt0hfK
	LPCkakaa7NiZM/A+wMdqelUoStxo5zFEJiqsgY+tlk1Q1XsLdQCFO3/4KVX67/XWNF1MWLFOzZN
	PZrxJhiOWLjDZAeTTzgf9miuupaq873cHGUUhPV+po59WaWwa4zCl6A0lawn/qugSbmtF/fErSy
	zorcMII2SAy8o38BUxk3I/4RaElg8edXmgREV8EPA8KVyVa53PA==
X-Received: by 2002:a17:906:794f:b0:c51:de44:dcdf with SMTP id a640c23a62f3a-c526269dbbcmr878382366b.43.1796735316349;
        Tue, 08 Dec 2026 05:08:36 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559029615esm8587166b.71.2026.12.08.05.08.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:08:36 -0800 (PST)
Message-ID: <34da4815-0817-41b5-853b-b826193a8c21@suse.com>
Date: Tue, 8 Dec 2026 14:08:35 +0100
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
Subject: Re: [PATCH] xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit
 domids
To: Lunfan.Zhang@citrix.com, Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, stable@vger.kernel.org
References: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------BgGBVgCqiX2d7xEU1cdGjeqL"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------BgGBVgCqiX2d7xEU1cdGjeqL
Content-Type: multipart/mixed; boundary="------------5GgJ6hAM7jEWx5KnaicA2Mr0";
 protected-headers="v1"; hp="clear"
Message-ID: <34da4815-0817-41b5-853b-b826193a8c21@suse.com>
Date: Tue, 8 Dec 2026 14:08:35 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/xenbus: make XEN_BUS_ID_SIZE large enough for 5-digit
 domids
To: Lunfan.Zhang@citrix.com, Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, stable@vger.kernel.org
References: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261208-xenbus-bus-id-size-v1-1-3569ee6e0f02@citrix.com>

--------------5GgJ6hAM7jEWx5KnaicA2Mr0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDguMTIuMjYgMDg6NTgsIEx1bmZhbiBaaGFuZyB2aWEgQjQgUmVsYXkgd3JvdGU6DQo+
IEZyb206IEx1bmZhbiBaaGFuZyA8THVuZmFuLlpoYW5nQGNpdHJpeC5jb20+DQo+IA0KPiBB
IGJhY2tlbmQgZGV2aWNlIGlzIG5hbWVkIDx0eXBlPi08ZnJvbnRlbmQgZG9taWQ+LTxkZXZp
ZD4sIGFuZA0KPiBiYWNrZW5kX2J1c19pZCgpIHJldHVybnMgLUVOT1NQQyB3aGVuIHRoZSBu
YW1lIGRvZXMgbm90IGZpdCBpbg0KPiBYRU5fQlVTX0lEX1NJWkUgKDIwIGJ5dGVzIGluY2x1
ZGluZyB0aGUgTlVMKS4gVGhlIGRldmljZSBpcyB0aGVuIG5vdA0KPiBjcmVhdGVkLCB3aXRo
b3V0IGFueSBtZXNzYWdlLCBzbyBubyB1ZXZlbnQgaXMgc2VudCwgdGhlIGhvdHBsdWcgc2Ny
aXB0cw0KPiBuZXZlciBydW4gYW5kIHRoZSB0b29sc3RhY2sgdGltZXMgb3V0IHdhaXRpbmcg
Zm9yIHRoZSBkZXZpY2UuDQo+IA0KPiBFeHRlbmRlZCBibG9jayBkZXZpY2UgbnVtYmVycyAo
eHZkcSBhbmQgYWJvdmUsIGUuZy4gMjY4NDM5NTUyKSB0YWtlDQo+IDkgZGlnaXRzLCBhbmQg
ZG9taWRzIGdvIHVwIHRvIDMyNzUxLiBXaXRoIGEgNC1jaGFyYWN0ZXIgYmFja2VuZCB0eXBl
DQo+IHN1Y2ggYXMgInZiZDMiLCB1c2VkIGJ5IHRvb2xzdGFja3MgdGhhdCBydW4gYmxrdGFw
MyBpbiB1c2VyIHNwYWNlLCB0aGUNCj4gbmFtZSAidmJkMy0xMDAwMC0yNjg0Mzk1NTIiIG5l
ZWRzIDIxIGJ5dGVzLiBTbyBvbmNlIHRoZSBkb21pZCByZWFjaGVzDQo+IDEwMDAwLCBldmVy
eSBkaXNrIGZyb20gdGhlIDE3dGggb24gZmFpbHMgdG8gYXR0YWNoLiBEb21pZHMgYXJlIGhh
bmRlZA0KPiBvdXQgaW5jcmVtZW50YWxseSwgc28gYSBsb25nLXJ1bm5pbmcgaG9zdCBnZXRz
IHRoZXJlLg0KPiANCj4gUmFpc2UgdGhlIHNpemUgdG8gMzIsIHdoaWNoIGZpdHMgYSB0eXBl
IG9mIHVwIHRvIDE0IGNoYXJhY3RlcnMgd2l0aCBhbnkNCj4gZG9taWQgYW5kIGEgMTAtZGln
aXQgZGV2aWQuIFRoZSBtYWNybyBpcyBwcml2YXRlIHRvIHhlbmJ1cyBhbmQgb25seQ0KPiBz
aXplcyBvbi1zdGFjayBidWZmZXJzLg0KPiANCj4gRml4ZXM6IGRmNjYwMjUxZWI1MyAoInhl
bjogYWRkIGJhY2tlbmQgZHJpdmVyIHN1cHBvcnQiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBMdW5mYW4gWmhhbmcgPEx1bmZhbi5aaGFuZ0Bj
aXRyaXguY29tPg0KUmV2aWV3ZWQtYnk6IEp1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNv
bT4NCg0KDQpKdWVyZ2VuDQo=

--------------5GgJ6hAM7jEWx5KnaicA2Mr0--

--------------BgGBVgCqiX2d7xEU1cdGjeqL
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsYAVMFAwAAAAAACgkQsN6d1ii/Ey/L
EwgAn5eCxjgsUJ3X6fctbQ5v3Dj+8SQS6+7EgEeqAW2156tieoOtlpPNJfJ8M3rxjFWHPpf5Q3+K
pjgKBEoAva+wK9Rb6wTil1MHZnB35pHHeHH+B2vgle93eiqAkBwqUNYImG7y1Iy7Scu8l05gPHwI
0Jk+1tqeXG6XReS4rBajrLljzvZD67zIlSN9LtpfZfQaXkw2eCkCAZ3KY3CS1KbvgyUWayLTjZw5
84Yj3UPu7j9TN7P1Js5I5zZL5nD6XMBOJKrDLpF2VJxxwL4jkczhUh0wU93At5yqnlAw7b4aJgUi
l31a2033LV7JA6UEiY7F0qQfxBbzpet0iShnNvbSGQ==
=0woj
-----END PGP SIGNATURE-----

--------------BgGBVgCqiX2d7xEU1cdGjeqL--
