Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510597;
	b=oOuOMwbakvfiR/75QG9/YVvnXpSLo1Uh9f7Y00t9CPWg6P5P8wRWqeEcOGTio7cPch5h
	 N8FHEGAy0mmAtAJX83pn1Fm+W9AGA1JUIxH7Yth9HtQyLtBsDc0meQMCfIXMGa5bKPsVP
	 Rwc0tF1YNJus6S2IAsOmR5+5+8ZyXpYbBb7O0Jo0B13b4ykJeDw4QA07Wbz082Aj36Oqs
	 1nPxjAdluo0AJeFSspNCR4fXiEJKVbEka3V1Bdz7e33X0skK0r8rJFw1cpJuEJALGj4QB
	 m9s6/nxJ/oGLCvJ/Xmx366zx4W4Y0AVDJP+v95BkqC6+sLcMq/Nfs0EFLi3R+OvLWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8allVUslqyQvWs9zq3MA2fQnNwj6AfPe4jIxNHb508Y=;
	b=Rr31nTVrUP5pFw+brXI6g3bFZ1fqF0sdvNB2pYC2rBJtyVqQYOtWLKb/Y9hL5KTzCrit
	 38BLavhBRU7YNvYPGA+xasYRoLwj1qh9KW6VqFEKHU0FP/CEvqsX+hlefHqJ2iB2LJmMJ
	 6dTUSepGo0NFo2xeg5TiI8M8Pba/Ep6yx/hgV8xoH34sVZID7j2rh808gOc07pIPfWs5l
	 FE9BG7Q8TSbPmuWjCLikhXYsKXJX1Clly/FCx2O8INsGFNBIE6pyXPIcWsYESlFRJpiJS
	 06vI8dZF5p0qr2GCoVQEOU5K0YsZH1Nxc05jyRLZVpLfLkYRQhKi8bvJw0+5CZMwAQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XOFd8tFx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C71B606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C71B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XOFd8tFx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so337474f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510595; x=1798115395; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8allVUslqyQvWs9zq3MA2fQnNwj6AfPe4jIxNHb508Y=;
        b=XOFd8tFxY2IGrZmoCSn4TARxjYjehdJTjppJGmBTd4vWfNPwvMgoG4JID4WnTjWAIz
         rnM/p8RyUQC9tmYrQaIwSyhrcWXMU2OAGAB80XVoNTP8rndGYG2HfQlc9yIjnP9HvUho
         xeTF5lnYI5kZLX3OLSI1WOr90Tl6rE9XIe0ISYYV2GDiQjRIJCQmUE0hXWrZgZnmGEvN
         4w6EvDFST061UFww/7HU5sm0sXmEn1tGP2W4f1TaubEAmQkUMJuOcxI3wUsuSoBUKf6W
         pOgbZaAE0msQr25bQsu3nI6zgi4ErSFAowjQhzZK0nMBOeU7xkLoz+e5FxjuqUpKiLrm
         UR+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510595; x=1798115395;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8allVUslqyQvWs9zq3MA2fQnNwj6AfPe4jIxNHb508Y=;
        b=iMX0g5SERubMRSA0l1HYL/LYZujpOGCdKR9SuurcoQWKFddSApYX/pGDl91MHWBch+
         rkcHytH6Bqm0x0eUeNADZ6P+EaMgNi317lQH5EFWLxcHnbDeYe9oKxFDjvofmW41H7E7
         QMM4oUNZBBjAHAsTjPYvxfcjQL8Mi4sd3nNqMlDdkkb7O/EFRTB6uFhzuH37BLJ5S8Kn
         kQNUmFDkCNOpaFRgQGnjXMxC1qpdEVEF7XErFQxnSHxngEoKqhxoN+qwKAT3oZSiU4Jq
         zZyUjOI8WT0JAkPtHsIKC0Bnw0Ka1GlGDlQq5hVmC5s7P6E0mNmANuAqaq6DT5yi6GWp
         v/mw==
X-Forwarded-Encrypted: i=1; AL+hErEfw1F/M9ZqA1GWE9/5MNV2KY8m/y11keyy+BW6yIr27iwIPyRA+3fJ+WmI0Is4iVK9Qr18YIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5x2/CM7/SD0PylfrYq8jQTYc2Munxd5YGEpNw4DrkbvC2yqLB
	8nJNW8dcHYUnUtVr8XehemH//cngvnOpIscHs6aNKfD5RnbAp+ktm4WnS7jf5cp8A+5f4qFxQOX
	Ibx8O1FAplw==
X-Gm-Gg: AZFdTZfB7qBElUsSC8QARyLfo7iA0TZlCaeh08NupEbY+PqtACjEGxVOhi6z9bRQ0E/
	0tNjIFya7cU5xR0fyEpDh+/4QzApnXbepFdqXxFVjvfFngxeACLgZm2OjwgadyuO9Ykpwt+Wqks
	+hOQU4GEP8VwDbLp0HhB9vmfJ3ObXxAkneqw1dHzA4WLK+Xsdu5Wyo9Q/Mq32s6tUIRcNboj4Cv
	+1i8mc3klLeixZWT8+DTnSWpIpk5778ffbKVJ4MeWUOzYww7CK8F9t3cXs8Oo2wvVkqWwa1xW9y
	gaRZIlYUnk5x773DKe8aQw6cI+Yyu5aM1ZVXMP0CSX8ZaWJyytRMijZ/JPPIocSTs9l3LnFSWqD
	4e/PNdMJxBEfV/3wsbVzKhEyq1mpqCXjH+TVRCqpSWmjLSgz2OCNEnZNLnvYxSOWvTPv4BaQ+uC
	xdPMcs7wQLl9eUGAim6DCHLrY1x4rvAXzNNlaM5S0tQGKCSL7OU2fKoQIOMAtl+bbXR9/6i1BKJ
	ak97gua8fo8kbu0OdHOzK7OVEINAXvIxT16Qa9d20gqypw4EokOk3OcrWbuvJxsjeTbnU+H/+4z
	c3B4BmEOUmg+h2dpOWfmlDoAc9e8uOEDQ5IRaXRbEmJ/F4ypjFOO+X4=
X-Received: by 2002:a05:6000:1a8c:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ec1af37f29mr2869954f8f.1.1797510595419;
        Thu, 17 Dec 2026 04:29:55 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm1296769f8f.12.2026.12.17.04.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:29:55 -0800 (PST)
Message-ID: <1bdd69081f1f1e675dcf518a105d90e76c47b957.camel@linaro.org>
Subject: Re: [PATCH 6.1.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 12:30:35 +0000
In-Reply-To: <20261208173114.589411-4-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-4-jbt24@mails.tsinghua.edu.cn>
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
> backporting, this is a minimal stable-only fix for 6.1.y.
>=20
> In s2mps11_pmic_probe(), rdata is allocated with kcalloc(), passed to
> s2mps11_pmic_dt_parse() -> of_regulator_match(), and unconditionally free=
d
> via kfree(rdata) before returning. However, of_regulator_match() register=
s
> devm_of_regulator_put_matches(), which stores the raw matches pointer
> (rdata) without copying the array.
>=20
> When devres_release_all() later runs -- on probe failure or device
> unbind -- devm_of_regulator_put_matches() iterates over the freed rdata
> array and calls of_node_put() on stale pointers, causing a slab
> use-after-free. Observed on 6.6.y (whose s2mps11_pmic_probe() is identica=
l
> to 6.1.y):
>=20
> =C2=A0 BUG: KASAN: slab-use-after-free in devm_of_regulator_put_matches+0=
x67/0xa0
> =C2=A0 Read of size 8 at addr 000000008cd60018 by task kworker/u2:0/7
>=20
> =C2=A0 Call Trace:
> =C2=A0=C2=A0 devm_of_regulator_put_matches+0x67/0xa0
> =C2=A0=C2=A0 devres_release_all+0x132/0x1b0
> =C2=A0=C2=A0 device_unbind_cleanup+0x31/0xf0
> =C2=A0=C2=A0 really_probe+0x318/0x3a0
>=20
> =C2=A0 Allocated by task 7:
> =C2=A0=C2=A0 __kmalloc+0x6f/0xa0
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x218/0x630
> =C2=A0=C2=A0 platform_probe+0x7b/0xe0
>=20
> =C2=A0 Freed by task 7:
> =C2=A0=C2=A0 kfree+0x6b/0x90
> =C2=A0=C2=A0 s2mps11_pmic_probe+0x507/0x630
> =C2=A0=C2=A0 platform_probe+0x7b/0xe0
>=20
> This is the same lifetime bug fixed for max20086 in commit 6b0cd72757c6
> ("regulator: max20086: fix invalid memory access").
>=20
> Fix this by allocating rdata with devm_kcalloc() and dropping the explici=
t
> kfree(rdata) exit path. Because rdata is added to devres before
> of_regulator_match(), LIFO teardown ensures devm_of_regulator_put_matches=
()
> runs before rdata is freed.
>=20
> The identical UAF was reproduced and verified fixed on 6.6.y under
> ARCH=3Dum with CONFIG_KASAN=3Dy on both probe failure and normal device
> unbind paths.
>=20
> Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regula=
tor_match of_nodes")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
