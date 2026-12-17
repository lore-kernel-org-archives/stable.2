Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510337;
	b=RG+dff6EVyqMID+H58AX9OSaNYxJo5BOGyO2GQ85DsERT5RopOoPpmlTNPEz4tu/Co7J
	 sFFJaKwDQzY2y/5W4oCkxcFS5jxBEzpRY0gqakFL6OJ/T+t4B99wVMRfznTUlfcltuCJX
	 XXrq0c/o1XsLF+mBYjMTyiU3ajeBfRQNvY7AyCSOZ0sjen7BaTfGGX8sDMOsCy/vQlw63
	 CQ3pP5tpENgrokMZxN0TIg9Qy2fonjPpAm2+XG+MFxAeGd8VlQxC1tSqkwdBCa73jmgCX
	 hTUNpEHl2PO0om1GI3ARZbXRuKG/4u8cyWdS5siCn8hYxlOuPYxi7LOpaq/e8/TVu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=BzIUV7e/HKw469jcJbKLzOpiQrbNWsdAZ6uJGvf/10g=;
	b=eAihzi26cdevSJPmdSRWcoGRwKAQ4Z8H6TT19chrJeFr+M1fSA+7kgHxMQOcGCjTaCgT
	 A0vGb7CLyylWbGf1eMjz9gdfsQDF88jAVS/p08RF3NGx8d8bGDV33hrXXjyHJXMtSUWvU
	 CPRkv3jqKU6CuRJT4CgJlAzVLBiP8yk6v3VEtjtUEZ5kBxrnfMuwuWrLqIZ3WJ9swaasy
	 p+SWh2pSFL3e+vNJbTh4eNReCY1+3KIxyr+48TZ0l90mLENwvuX372c6We3OzYUKal0Cr
	 28elxUWl+xEcMhFF14OZvJWDPbhQgmAkMtFR6ZyBYs6WvmcYbVLjkkNW7d7HcOnq+Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FhGSxDk0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC3D606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC3D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FhGSxDk0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso112708f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510335; x=1798115135; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BzIUV7e/HKw469jcJbKLzOpiQrbNWsdAZ6uJGvf/10g=;
        b=FhGSxDk0SnUsHDToXZHLmWSe0u69/qmCX04mpC1PA6PAHV2CbDWeZc/PdkqE56vL7M
         Q/0XYF6eVxgZTzDI6eggPlRvs4Z6Y6q/qWvGBaHILz3FWengsgRN6cYaEvtrMvhauww2
         nikS8INf/I96cBQ4jAkixKb1t5vPJNraC4p0hUdFzfW3+29stYxMnzwv7qBSzA3EfCWR
         heEyQSJ+Tw194wkvC/c4bR5HQ8vA0Y4WpjSmayuHn0mczIVEHPbsACmC0PKnLE9JOHcJ
         /kdR+6DQA7nKuIsOD7fBab3nQpmlrLNT7tuWnMJuYB6Gp4Nx+CCDsQwc9mio21bCyffT
         bEtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510335; x=1798115135;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BzIUV7e/HKw469jcJbKLzOpiQrbNWsdAZ6uJGvf/10g=;
        b=hY4w262/gBuFpmS8Oli/5p88vE2BHIM3dHkfAZtRfHGmLxp4mfOTTCzXjDkpXsi21V
         N8AHuiWAt5rcZzByes8cUa7C3rMK/dyWjGRWAxBzdDlNfh8T7FWurGNGB5R4JCiVuMU6
         M6X+kmqtBakvxOPFGrpYLLNPVczlCPXoyN+xdfkk3KDNM2vztUn0uoje5KhiSJZPLjIz
         XWhYYn+QuqKl6LPqrHiLH6kpMaRlLA8t3WiDCeEoLYsab4EAH4V8dKdS+d2YL2RysUc/
         D8R8BNQwYE3dwXOXhq3BkblYJIbrIFF3ZBqk1av1gxr0+cZi9KKhb77ut+giFNuQ8r4+
         wZzA==
X-Forwarded-Encrypted: i=1; AL+hErG0uZFcTiK7E7XaEWC2rgAh8c8jk4jjdjvmFXCcA3wxoJqHawoNjvapShZ1ZmUITAu9HJdRknk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhQTtcuWS42HOCr+my/wYvuPm9CJKCzqRJaDiXyHDR6glm8aye
	Px1WRSf7WWF8G4e8aB+C1amzoOk+BKB8QrGvvkmMGBYWOLbdjnJ3P//Qu9wJhEMg7TpdkxqdXA3
	T/kZVtsSkyA==
X-Gm-Gg: AZFdTZdBaH4q7QoQrVdj3LU9OkqW8hpkTBTA81vXFJo384Nmcb2fNPhOcfYmHT73rI7
	s+hhVC8R0ce+/3R50PHV5vbVFB/jgvh5qQan0gvrfhgkfK5BVtA3PWfarg/iZ8+cUEHesNUXn0K
	ns+DYSIoWHE/Qf4LRz/8wEIJMLJWjNMJNEUEJtVwVdmVYXso2rK2GPBfkDfXrrvhYWw12Jys/4w
	LA9T84zc1vDLcgRg/Tt5wY5sO5wh5W4kSZMKBxA2ZQB4YgivULP7qWAR2p1QwQ8u4/tLo0+BWje
	J7+OtBt80cEt8qO4oenM4SRjJOYHbhPyM/f+zKGyCDAdYL+SOKiH7uCP1QFbCHmrghu0iiaMzAU
	WwMtfZvbc9u56YF6pQbIcfLdGdjC3HJxP/WOYzzCGRPC1Ruu1QIwtffN0IvpuUo3qrqDJ9uSIoQ
	lr4iTnQkOiP4gr1HFJuDHYfP3cqViL//pw8z4fcmAgR1gmAPJeAh8y0mFafePL6cxBApHmMZPEh
	HeyFAsOZgFvk4LV4E67lN/0THlcQlVzlbijnHv/dmbIXluUMwYkep0TFeFi+0kWQPASP9fBxvJT
	6XEku3X9lO4hWEM3Ws7keV8Z1tgWAqke0PEcrcADyXAO+zTOIszo4gM=
X-Received: by 2002:a05:6000:2282:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4ec1d79c50dmr2507563f8f.20.1797510322234;
        Thu, 17 Dec 2026 04:25:22 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm1273402f8f.12.2026.12.17.04.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:25:21 -0800 (PST)
Message-ID: <e567c00a3821f864ad13b3c59bba4fa7c8d84d82.camel@linaro.org>
Subject: Re: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 12:26:01 +0000
In-Reply-To: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 01:31 +0800, Baiting Jiang wrote:
> In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update nod=
e
> parsing (allow -supply properties)") refactored s2mps11 to let the
> regulator core handle DT parsing, dropping rdata and of_regulator_match()=
.
> Because that refactoring is a large feature change unsuitable for stable
> backporting, this is a minimal stable-only fix for 6.18.y.
>=20
> In s2mps11_pmic_probe(), rdata is allocated with kcalloc() + __free(kfree=
)
> and passed to s2mps11_pmic_dt_parse() -> of_regulator_match().
> of_regulator_match() registers devm_of_regulator_put_matches(), which
> stores the raw matches pointer (rdata) without copying the array. However=
,
> __free(kfree) frees rdata as soon as s2mps11_pmic_probe() returns.
>=20
> When devres_release_all() later runs -- on probe failure or device
> unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
> array and calls of_node_put() on stale pointers, causing a slab
> use-after-free:
>=20
> =C2=A0 BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0=
x107/0x130
> =C2=A0 Read of size 8 at addr 000000006177a018 by task kworker/u4:1/16
>=20
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 devm_of_regulator_put_matches+0x107/0x130
> =C2=A0=C2=A0 devres_release_all+0x194/0x2b0
> =C2=A0=C2=A0 device_unbind_cleanup+0x1a/0x240
> =C2=A0=C2=A0 really_probe+0x4ac/0x720
>=20
> =C2=A0 Allocated by task 16:
> =C2=A0=C2=A0 __kmalloc_noprof+0x187/0x3e0
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x293/0xc20
> =C2=A0=C2=A0 platform_probe+0xaf/0x160
>=20
> =C2=A0 Freed by task 16:
> =C2=A0=C2=A0 kfree+0xe7/0x3d0
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x666/0xc20
> =C2=A0=C2=A0 platform_probe+0xaf/0x160
>=20
> This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
> ("regulator: max20086: fix invalid memory access").
>=20
> Fix this by allocating rdata with devm_kcalloc() instead of kcalloc() +
> __free(kfree) and dropping the unused <linux/cleanup.h> include. Because
> rdata is added to devres before of_regulator_match(), LIFO teardown
> ensures devm_of_regulator_put_matches() runs before rdata is freed.
>=20
> Reproduced and verified on 6.18.y under ARCH=3Dum with CONFIG_KASAN=3Dy o=
n
> both probe failure and normal device unbind paths.
>=20
> Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regula=
tor_match of_nodes")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
