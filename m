Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510563;
	b=aOjjULbbJk6Fo8maEpGiEhdo23x+R0dPVHfoB/w1k2AmJ9k6B9Od5f8pPL0pnSnRU+u2
	 XRkgrJmNTJlsIPBoGi6PV0hCOvx0Pk8Q49kG55+mJ0rFFCFylEtW68CFb+1/bIY17kYVe
	 Rf5QfEyyA+FW6hYqjkyNv+0UZ4+x+u3X33acU5DFWbP1mgWJ12EThdlYd0fGHKimjLBre
	 JaLNc15l0oyRDMHHUfJXd/evuecz0IdZ7qJfKfELOf7/L1bqxP7wMNVPFgZCScouT7yUk
	 mLcBC4wIOFYx/D0M/YnaLuzzy9nIPyVxJxJJPBrRUKMCrXDukH4uLdXkGg00XjlAqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dJc2rNNL44hOHIKsSRpsl6G45oeAHuhKQenYHm2gXiw=;
	b=Mzzu+dXFyZGBrGth6OMpbv6tWOTaWELIDrYRSYgy3lBCrRVsYnSO6yW83e26ioZsPABA
	 +/o+7JuMTpNX0ufyKch3FzApItvXGleUGJEFyotG6iw2NsH5X4gbCFRX6v9RSKESfOEwH
	 xlrvflzVqbhEkBrrpu7rJRB4+RGYANOu8OwA7CvkQe9Q47tLi0PS45wbPdUhN3oiA8sR+
	 L0Aqf4pnVIOLY5Bk47BINOQTJAPbLK6zxuFH/ZQWUDJDSjEz8ZoEKXlUGlXqdRGaqQNf4
	 uCNlgVahoHq+ccX4f/oXdC/KGT6OIF1j8Ff40jlfrGoeZfY6DLN9uVndiyGAVlMfC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gI2ekmwl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8B9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gI2ekmwl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd999df950so5610775e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797510561; x=1798115361; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dJc2rNNL44hOHIKsSRpsl6G45oeAHuhKQenYHm2gXiw=;
        b=gI2ekmwlX0lPeJxj8UlUPETM9pCD0LchO+gpSSbOr41zAD7iGj+IWd2t4mW8ezH+Yb
         RUkCu0M30lljOmwDh4oBppzM65gzo+W4BcA07A047+z3ND98W9W/uL/DYkMxXXVmK4Gb
         MdU0BjFnuaC0K0HmplFDpOM3akZrjyazEPgx6RB4JIqKDmHLI51pNZ/ls/Tf8Fe8x0td
         W+DQx/ktzOapFhxxCmNfoN04XQHTsELpV6H90ATxirsrwQbTEgeoETIyigau0bMyQ3f0
         V3NTgQ1NQIYj22hZVvxvYcDna0aFpEOzBsiZmO81H4uHOyMdJT/QpvqVTQLSTsTJ1ihA
         vkAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510561; x=1798115361;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJc2rNNL44hOHIKsSRpsl6G45oeAHuhKQenYHm2gXiw=;
        b=E3Ys2KQIk3CfwrBlZuJC0t/nwP5NVZ8jo7E6qQE6hwFRq1XTjgM7ROecP/jjU0oJap
         1MoFrFU600QvqXu505uT09tY4R40+a0LOTAQU9H5aFsG/1RJXrJMnJkf3RE03svFNXLL
         2lkuBFyfw0IgWB07+7Ps3PJHm5N8xJPeEyqbGj0rkgRzBY9kg/WqtNgcT8czEM9XuJy9
         brh+DPeFn8OvmsnWH6rNzztCBlw6GVTwb0YOwslc6enXIGW4YjlmkrBEUYmutbK99An5
         603d1p26n5i5K/uAjO47lmQFL2VYF/zd1HTdHU72TPKPv69e/2V+w1l/CEE8uk+lbja1
         boig==
X-Forwarded-Encrypted: i=1; AL+hErGgDfSIRYXuAORWsElJHpsZ57i09xZuG8a2yABe9tuHLlXTSntEnbdum/NKqvKBvmCZA6yLMfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2ZWQ0u55tAKY11JNw75sbpSQ90LWcFmuwa33D1RZn5n4StBo2
	EhlvdIyVvbHMKVPKUormZsGGcB0FBXEvTFuLcs2g3jF9xEivoB2zg6KVhZhDVzbBpBw=
X-Gm-Gg: AZFdTZfvXOnZcdPgHJzpW3B6XBqOfq6kY2edP2bfi+IZlhtlfPwX7pQlgqP2qIsXxBg
	3flENg5lHQDadqczmcCI0Wbnkexn8ykK7hB8oU6jJbixAItyOIvo99Y3cA0bzdbwRN5Ay/ktdaI
	73zoIl4toQu1B06LXhy5DBcJe8lkoYgeiBff8qbMytYZHI+mcM05zV5Jv7K5p2/NKayXowDhlBx
	+xf4C45omgN6Dda8ZQTkqiU87VOlO6bLLr/6fW3Zd04H1M3GnAaSKir5anXDVDc/lfRY6EIDHoM
	gDhO+V87F1MP0JkclMuMtLbH/v0ZW3teL1QiVQaFmyTl6i45HZgZfd245NTCL9Vu5/K5haTlyDv
	l3MccYn5oQEUtJOPCcChjIblTfXIYFo6PID7DETFZJJ1gpspvzYiMwIHIKiZ9TvdVyQS+Gjw14Y
	dZoucAGtdg17vHNIytVduMhkTSA2ZM6lhlXs7sn7YHPzPIy5q89pvVjuWpewW1x+oGeHak7Dwna
	QpMkStnL/ooQSFJ6/AH5BJHHCsuH8O7lxoMqZBGlRk2Vi2zAUP5PmfPf7VtiuLwlF1l/WfbXn4B
	KBaoeYSe0a2cxEzxH4pU14GddTRNiKXX9pRQOG37QQ0K1V5BR8RnFBCuWbQr/io7UjLp570UBY9
	h
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bd9e0ec4a3mr32996075e9.34.1797510561539;
        Thu, 17 Dec 2026 04:29:21 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm12629074f8f.22.2026.12.17.04.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:29:21 -0800 (PST)
Message-ID: <cbc53fd1e55ed05bcdb3f696461e7361d03ea7c4.camel@linaro.org>
Subject: Re: [PATCH 6.12.y] regulator: s2mps11: fix use-after-free in
 devm_of_regulator_put_matches()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>, stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>, linux-samsung-soc@vger.kernel.org
Date: Thu, 17 Dec 2026 12:30:01 +0000
In-Reply-To: <20261208173114.589411-2-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-2-jbt24@mails.tsinghua.edu.cn>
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
> backporting, this is a minimal stable-only fix for 6.12.y.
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
> use-after-free. Observed on 6.18.y (which shares the same kcalloc() +
> __free(kfree) probe implementation):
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
> The identical UAF was reproduced and verified fixed on 6.18.y under
> ARCH=3Dum with CONFIG_KASAN=3Dy on both probe failure and normal device
> unbind paths.
>=20
> Fixes: 13b3fde808ed ("regulator: core: Use devres for releasing of_regula=
tor_match of_nodes")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
