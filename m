Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260021;
	b=nfzW+jrFQbSVECagP7kuv0zSZjdWye+r/qsxUDwjEm/aVuKpoU199k03gsEyH5N8hIgw
	 W/guJ50gx0Xskhxw91raDceziBqxx7sbExiydK5N93/AftOXYu8Fwny3EkHtgkQSGps50
	 te1Sat7x+ZzJ3CJ3PzSUpd/fWYSQYSMHKpbIh3QZWbQUzB+tEm04ZJhyGY4Bdiw786TMO
	 EuBHxyjblXkNK1bJkQ3q+mJq6uhuqDgRG+1Rp5SWoegf+1XJFCsdvwmClVi96Alc5ofFo
	 f8AO/JCiWgyMdntSXVYJUD7vUKhAyZG46wgIoBWw1weUm4z9FeqPcmvE8S0dTxN/Rvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
	b=zKqQzsGqayC22p+Yg6FQ5J9vH6IYkRSFjylwLBlpA29p4Tsi0avrZiU2Fz/rLocuHuyO
	 /N+sROLzEFOQmFhqA1etY5OW7cf1h40CbI/Pc8QGFyd1YZQcOM/sxFxG/9dWQ3TODV124
	 Koxe3LeUag/d+U4o5FLLwsgWEk37eK+AQzoayHiv1PUEaSCjLxret5x6Qqh7mlmWD2bPU
	 4r6K4eWyY5PoCkZxaEgi3MV+NrEmxsVg9mPUUUV/b4CSotU1UixNLCvdyaaGVb8uj57Rt
	 wxVpwzEWjHGhpTTlnCRh2i5M06ah/xMciTXghitJAxljFmybCrhYBCovBB5TpXvDwHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+SLLUiy;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A094606A699
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A094606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+SLLUiy
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24975325e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797260019; x=1797864819; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=l+SLLUiy1nCHbOnnb1bl+X4l5NoGWlTrPCLelAsjyHx6hh/o6mZafSdnr6mAhca8Py
         Xlw9N5lP5hvDOoTgPAhRvRi4ndHbcZ/EcukIQeieVDBctxr11KytyqmykGlO/8sJiFqz
         lofZxtn3FfrVwtd2pgR0CU0aajIBodKXuIOYrU1w6EnmKpaIJpCceZ/w8Au5fcKGEJlq
         i8/jFvraYpnj+/JsmPfIo9KnjI51GEtbkZ8hWMr2gGG3DMVpVLKDfgYHhPnwNzwvEqIa
         d7zvUaytWSlrNPZ2PcUfoD85JmhZNKlUPryYbKh4IkA2xTum8LnlVOlcjjO6dX72FkSQ
         vBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260019; x=1797864819;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8CJT6Kw3ogeqcxfC3YO6gLIcl1K0Pizr/9/fL+kMwI=;
        b=JQnHbNSvQhgR7kWyRsTQNDNvag8lECZ0tdlFAFfOBdIdOuw8bncR6fd2QxHTOmeptm
         TERhVLnp9BjROgxwg0ZrcABFQj4jMXUR3Jqp1ShvLPjsATAJbRyy23kL5cEqffMfpzm9
         MyL6B286OQyLAjxYFRc7/BQ4ugt+mty+XhGTaTrg4akfIcYKVl9yBW2LqAfdwn67eNLi
         agWZfHX4HVudinq2iTxsMLiBVaZFsygBUAjKVEGWvPKPbiH7qwhTscRqKrIp7KPv2ywS
         lUTmziewgZmZoF2UFM53vIg9t4C3cFdLT/9JrL7r8E3+FQkv/aVMPjU+CWd2KBWQn0ZA
         EbTg==
X-Forwarded-Encrypted: i=1; AL+hErF2BZXBsNnuU11ec4/mHWGVCNVeubYNitAj5MwyYc3B0PBjuXLCctEnjqEt2OzX0LzxUl/g31w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FbM9yuSD+LqsovakY3xbYtV9KOM1j74Bye0o+ZO6m15+j7JrR
	REN5fG/30rCpjQXZ2Pl2imikKDaf+N5ZXLH7cIDQyLm7feO7i+W66651Fbtyb8HawMQ=
X-Gm-Gg: AZFdTZdH/1Y62ybGQJQCEcFVGsHE8DHVU27B6lCG7kK/ACQaeFsdM/EneMDiDdA1/U2
	zCY48xug4+UalETS5w2a2Hw7vM/D/Q9j57p2lIVuVyVw6TByt7o7jgCqi5o9ADMreG82SaOp+jR
	TaHpR5/PO7Sx/TMmrfIEngqNzhXVQofPr5wfDjXT4+v+r3mY1US56AqDVnTp3CRpurxcWJNkA09
	4w9O3NaN/d7GD5HgdzEBbSei3/mlBg2Qsk8oFrV9+HKwA3YfDg89g0fZbBIpDHPSYIX/oGzT0z8
	6seb3NyvCEeZklzEMK47DRLo8aIUUfhEO9KA/rutJMfqG5loY5gGrdHz/Moyi2bDyV9mtAVZ5sz
	3fhGCKQZh6Cx3wWniJt956nXx3y6JqsJt9V9DvJh3yhkO40GNDFiL9HE5+TwlugxfAXlNOusVJX
	o+qm39rHxsY8VY7n01znNGwyMdFBcr7IghlNUHlfoiYUYGlN53WoVPygz+WlByKhZWN8edp5q9O
	Q9NdnnVfP+deX7DVMFSLFinfDZu/CmNneyLGQa8UsLXhmFS53NVywvyFgLKJQ1BAWO8JFJwnRtP
	25an8JSvcIVvdXAMhBzmGZFeqBk8Z0qlzYXQYFZcSQ3Ocm4Lt3QpHjJ1
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr127258605e9.35.1797260018583;
        Mon, 14 Dec 2026 06:53:38 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm3902185e9.11.2026.12.14.06.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:53:34 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	linux-kernel@vger.kernel.org, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodms.org>, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Benjamin Larsson <benjamin.larsson@genexis.eu>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, stable@vger.kernel.org, mfd@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
Message-ID: <ayACBAA_RyujMvu7@monoceros>
References: <20261210074442.386124-1-shanshanzhang711@gmail.com>
 <20261211051729.542007-1-shanshanzhang711@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y7rlf3l6ifef2cit"
Content-Disposition: inline
In-Reply-To: <20261211051729.542007-1-shanshanzhang711@gmail.com>


--y7rlf3l6ifef2cit
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3] soc: airoha: Add EN7581 GPIO system controller
 provider
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 01:17:29PM +0800, ShanShanZhang wrote:
> The EN7581 GPIO system controller is described as a generic syscon.
> The pinctrl and PWM children fetch their shared regmap from the parent
> DT node. Child probe order therefore determines which driver creates
> the regmap.
>=20
> The pinctrl driver calls device_node_to_regmap() on its parent node.
> The IRQ core holds the raw interrupt descriptor lock and then calls
> the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
> and write helpers, so the access path is:
>=20
>   raw desc->lock
>     -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
>       -> regmap helpers
>         -> generic syscon regmap lock
>=20
> The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
> syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
> regmap only in the pinctrl probe is not robust: any child can create
> the generic regmap first, in which case
> of_syscon_register_regmap() fails with -EEXIST.
>=20
> Add a dedicated SoC provider driver and register a raw-spinlock regmap
> before the pinctrl and PWM platform drivers probe. Force its probe to
> be synchronous and select it from the EN7581 pinctrl so disabling the
> provider cannot silently restore the broken generic map. Restrict the
> driver to ARM64 Airoha platforms to avoid enabling it for unrelated
> 32-bit Airoha SoCs.
>=20
> Keep the generic syscon DT ABI by accepting any reg window of at least
> one 32-bit register and deriving max_register from its actual size
> instead of requiring exactly 0xc0 bytes.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
> Suggested-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Did I earn that Suggested-by: because I requested to not include
<linux/mod_devicetable.h> for v1? If so, that feels wrong. If it's
something different, I suggest to add a Link: footer to prove the claim
(and to remind me what I actually did suggest :-)

Best regards
Uwe

--y7rlf3l6ifef2cit
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgAusACgkQj4D7WH0S
/k6Txgf/VwuPpjvElIvx+iSes0piPfWzJaHBUOwdCVQy/NI3FgeVaQAQYHzRQOWx
mZ4bAtOoewEM+KcP0+VlSWWc2y17iZ8SGZpSGKi8DDw+kswvZHKNFFd3mFaExuyz
vhzkdWTZC3AakNsaotWGM/AW0EBTcJg2J7UsScWqcKkwZZQCLvecGfDZvORPfqds
21vorIlKLVP03lZj5PAmhtd1BeFXYf3wEkoVxycnVQjn2vfGF/aYSC/ef1GkLPlo
2ddSxKftd/PDekogoQZwQWHJB2blM2k95FYtiiDsBfmNxj46ZDEnvhjhvshgxHEh
v20B+DcKuxREYjbHdoCzdXd9shIV4Q==
=8rP2
-----END PGP SIGNATURE-----

--y7rlf3l6ifef2cit--
