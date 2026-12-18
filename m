Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623004;
	b=t5xScFljOIAZJnMrVIZ40UX3Czo0uyNpzobU2ntI97dvTAn21t1NcBTqY9KnQNaT4led
	 xqjk8ibWkWQGPFyC4CfFl6u9rFskGdRd6oD7C8tpXFV/nr3UOhRSdshcjO2nWjMqAGpiD
	 haX3vH/VQTEuGvX5agsAIYLYCy0rIMx2huRu4M1Noh1te2lrguhla3ZNOtU7JZDV8o+4F
	 i86jQuEHWxGjv7iT79aNsnNG5Z9yxjRveQXB0dyp3DTphPrixOySb/lemlh8r2ZvJCch7
	 /xxxBajGRVvGpNts4EhK7wiDKPbvgqWGhaE004XiacAACuZS5cQ7QhdqNJb9TDp61kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623004;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=16+8LCeIYhepXOxrnPEAUwZe93KzIEgInoViAO/4tSI=;
	b=YxwvZIyf1c4PUzL1HMdKgZUi098RqumnVKYcUn7/ZgB4KIruBWgT1YMIlsdiXTdJTJO/
	 l6CBOpciD2n7I3kCq6xxunrDN/9eX64S1o/gbAknKzZ7bFUIe1qgCSZtA0UJjcIDbUYGX
	 N+8y4U/UshXTnkri8nmNDZ+icDeFv/TkjwZcp7XSQSQp/Qf856asMFCd1gc9dCsrRJl1w
	 2BWG6wqivsl6m46Be0U4og+VT3021bfYsv5IaGaFdJISLeVbdMVyVFYJVfxaAikdJKxXA
	 N2UvV+ykFr1n+QWHikB8XaFR3soT3CH2TzW+aiAVUpAU33V5U9l4h0EYJrcJ+zKCeeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Dlq2pNgp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BF6606A32D;
	Fri, 18 Dec 2026 19:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Dlq2pNgp
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 30E67205BCF;
	Fri, 18 Dec 2026 20:43:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797622996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=16+8LCeIYhepXOxrnPEAUwZe93KzIEgInoViAO/4tSI=;
	b=Dlq2pNgpun8uFf7YkT0R9kH3myrcSn01Fsew35tmxv0YMG7PcS4f5NbOy7fwyXTBcwlQsJ
	aGYnjA9Q528SeduhGs17isTzNRGNqUibR48+2pSfWHNEwdcqnBE+Rs99T7qrUYqkT94MOE
	VmhxITjaU9zBl6/l023AA4PI/SbL4r2mVAh9j0oyBR3BqkSOPGKuTvON91oRE6KfwHiEdQ
	H0jVC+WA6nmXLZ9HKDr3rWIkghUQSPiI/xrODFAg1MEkTqRjwLtZOJPUTZYwzM4xqCIGvA
	2wzAZqyRX1n30lM4IrWPAHaN2cCVDI/y5qHL5gzfyAcOcTz77w9WJ1EJiQojRQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797622996; a=rsa-sha256;
	cv=none;
	b=LQunFUzCTzrCxXl0DAL52RZ3PNBDqL1YOG1PlQIrvmXsldTboba53Lz/Kx9YbxDSUu5NOT
	5jgniMjyy0EZzLc4DRYRWsDw4NyP6njYMEh98hfxWFJuycG0zY+qlmoN+YB9qZWA42XLly
	NO6QJRbh4p/xZuULYvRJuTLs+jz4E3eWRUJc0BEK8yd7tz1XC/YgkzDuH41VLUX5svjTo0
	WrG93dfXEt7SG2QiEbvyIuqQLE9Abi4etFVV9N49aDyV9jEfZIWDsr4IU30W57Sh2oUTQo
	Votzz5PxrAydcrUpT9M9F5XwugT5KdwMxp4hh8nhC23A9DFIo5nTTUXFsiv5gg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797622996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=16+8LCeIYhepXOxrnPEAUwZe93KzIEgInoViAO/4tSI=;
	b=GEzcv8t/LwIDdg2OF5CrWi488y0m7gJ0M0hCIP67EEgJwb6RcF1n0kRPWjpNBQynnDvOQq
	CReo4hD0pN8kUNlkY0bfobms+wlyb66FzF9U4kRTyrrDXeTAfYb87vZT5C8HWgb1I3kjKy
	W10CeE7GI4VTZudBFjkilrnvmm6hOy0w9x69fNBCz/UVyKBLDjID+t2nJl3/wHJdNVuK0H
	pSsPyqZdESYQfTXnjiBaAxY3BEbuIFKvfoxwVLFqHeXE0OoA+Lz44AHsqyIWDtNYQz9WFN
	6sPZyJ85a9/2+wg1CDpfTBHpO9eJHhjWxywA91Bg0ngtr5vRkB8cYv0SkIDtMQ==
Date: Fri, 18 Dec 2026 20:43:15 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
Message-ID: <20261218-married-alligator-of-kindness-05341c-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
 <20261218143146.824403-2-mkl@pengutronix.de>
 <179761110537.382735.413853240680488253@kernel.org>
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
	protocol="application/pgp-signature"; boundary="xbxaqsj6me4se2ix"
Content-Disposition: inline
In-Reply-To: <179761110537.382735.413853240680488253@kernel.org>


--xbxaqsj6me4se2ix
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 1/8] can: bittiming: register_candev(): reject
 unusable bit-timing constants
MIME-Version: 1.0

On 18.12.2026 16:25:05, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.

No fixes in:
- patch #4/#5: convert getsockopt_iter
- patch #6: documentation clarification
- patch #7: add new feature to CAN_BCM

Fixes found by LLM, not reported by user:
- patches #1...#3: prevent 32 bit math overflow
- patch #8: fix statistics update in CAN_GW

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--xbxaqsj6me4se2ix
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCayWM0QAKCRDMOmT6rpmt
0j+AAQDPirEdy9U18btrWt6opl6ZhMSEeQG7bpQy1euCyWbZOgD/T7mwH6h/MjXN
owdd1l8mVnbrMeo3OyQ+lafAAS2PUw0=
=nv3c
-----END PGP SIGNATURE-----

--xbxaqsj6me4se2ix--
