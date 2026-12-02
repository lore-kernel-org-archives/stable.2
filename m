Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195049;
	b=bP0DiIvX7wPy87SmDkVrvlSbjIXvDbCFypHfEAZmUME5KqSUVZAJCCm5yNvuHy1EhlTu
	 qmKcBdIwnsb43OEIaXSA/CFqpg2PZweXnY7y8A+sQYq7kYTnddrd3pUe0WR4D4XDIE1pN
	 tVzb22Fwyl87uydJo8zDghymbdtNmKYU6jBm+sdNUlYRHCwaJbhdL8uq9dwqhM/7xp1AK
	 1ocm8xt87VNrSkTsUTxW/O0PpZgJHgLSaDKXWFsSGJB2DJcDSYh7x/70yWvUMfFRGVUYd
	 qo/ftn9LHfs3ZaISP3/WFgd8Z4XrJvWKDaIq37VxfDptluTB1sgciRnMbQDeEfDFgww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195049;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jYGEnPA7oTCMxuYBF1q+ozItU4wOVuwVDZhEASJyZcs=;
	b=u1VoH6mGiETmG4nqfD/aQaK+rxgsWLy3+qyX8sJFWSA6HHVPQHZm7g1NXr95n167lXRQ
	 r4PMxJ/9tXKAk4necrPWRy9vesQw/bobbM+g+6vo9HWh3Z5cH5tnAvqIoxHKBSqw4YdNo
	 ANeM3sh4E+iPOe7X+aiwLnF74AejggzsYWyBQQE+g1Lv39uI2O5CY0N1qZ1saGGPG2LXH
	 Vx+0OG3qjdPkbNCuiGF4Epw93XWOXWHIFcsuDZQn6QtRw/93WzCZBdjyH7PkkEiBM7Xja
	 EAkcBhbB4S+xs+hEZGSGXx/FwcYLRpljKVuC/qh+26JBEHa6wE9CjU7xexflbPtNqkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eELxJxle;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BEE606A31A;
	Wed,  2 Dec 2026 07:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eELxJxle
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CC934201865;
	Wed, 02 Dec 2026 08:04:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796195045;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jYGEnPA7oTCMxuYBF1q+ozItU4wOVuwVDZhEASJyZcs=;
	b=eELxJxle8Exh/BTi4Ktk9RibF71hLOz4Kyk0Gi4jZCH+IKn2EWEY2MM2ylaHGAiLOKYLB6
	Q80ZxUGBriD1cjgF+UpOcePTDJ/xDf1Z/upq4tOc90NnJfC7d2f7pAy9ZZCt+BQq/n4R50
	tlrlk5+pysJLeOSBEc6nwYS7Pqi5x9TH4Uj911W502M5auKrEa3/jnDUtrbR7AFry/o5W+
	w785nn/sS6+WzxnAWe3iTJbZT5f0jRa8s/8vfDXE3shbGru+xMfULlgCHHYXDANvhrr+qu
	dQmLjjltXET75Z+KutkqyrX+kmnIao2gXByjstyxYC40OVrFlWdfXGepEoeinQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796195045;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jYGEnPA7oTCMxuYBF1q+ozItU4wOVuwVDZhEASJyZcs=;
	b=QL255O70jqW5BvcVSMRiRCfcRnlkeXqZypEUj7U3rsaEUWpfDujgU6eeg+mFsooCyuOWxs
	laOaH5kW70tTMIMpXv5HcwqYuhXrQLMSXBJFh9CSEqFKnY5xnH91zCwj55WGD7mQ3pFQhz
	CImoHQsPSrPivCt4Ed70asNMBQ8t/u9Qi35sCzEy/42/SM6ALjZP8EqhPjNbo6fwIUe13R
	VI/RiFjfSRby/w7nbdzetkWcNRh0KuCYXfn/8hTLcreOqAFip/UVOwyk/V/OrA3O+5IdmI
	nB3PccNH5fwyhHpKAiE1Qp7JrhcqBH8tu210wQ/1G4uLyecJVha3FhC9IXf7Rg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796195045; a=rsa-sha256;
	cv=none;
	b=I5/sbtDChI0xfvI/NrkDWzrVIaRQAQQxJvhyWkvYuMr/lIbdv8k/XnkobWtLTF7ZFf1L5o
	9vTpjpFIsyDRGUJDW41E+jJa5P3e7W0OmEN0FCb/javIDy0rJ5XB5vdMvWYrnvPQ8rCnX/
	Ski+cq05/u3qC5RNnQJUf5jpjljuaAHiWHdaZUF+vDDO5UwHa5l9xX/JJrj3iG3BQIr+Rm
	hD5+iTUFwLjuHJrM4cUvPTy7wxwhL7Ns9nFz7A/yzffhLOibkKBRfxhDskfzepNlbfFrym
	r92/GyiEhMHXCRrnxJ3XyGoaxvfmhiBR4DR/vYHh0zFQXH77dcSpRRCsKGwqtw==
Date: Wed, 2 Dec 2026 08:04:04 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, socketcan@hartkopp.net, wg@grandegger.com, 
	davem@davemloft.net, kernel@pengutronix.de, linux-can@vger.kernel.org, 
	ssureshmsd7@gmail.com, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, 
	byu@xidian.edu.cn, wencheng@xidian.edu.cn, kuba@kernel.org
Subject: Re: [PATCH can-next v2 1/4] can: bittiming: fix divide-by-zero in
 can_calc_bittiming()
Message-ID: <20261202-efficient-dragonfly-of-grandeur-084af2-mkl@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v2-1-36e8a0275923@pengutronix.de>
 <179617365740.3142.9703576724478254959@kernel.org>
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
	protocol="application/pgp-signature"; boundary="4lcney4yuas6yzqz"
Content-Disposition: inline
In-Reply-To: <179617365740.3142.9703576724478254959@kernel.org>


--4lcney4yuas6yzqz
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v2 1/4] can: bittiming: fix divide-by-zero in
 can_calc_bittiming()
MIME-Version: 1.0

On 02.12.2026 01:07:37, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The commit message misstates where priv->bitrate_max comes from.

will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--4lcney4yuas6yzqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw/C4QAKCRDMOmT6rpmt
0iZYAQC7TisfJa+WTExW2nJmi6jqXLYhWKIh5roPXbMApu3aeQEAqcWaTKjU9/1A
sWwZiRmyJkytJiHxQOfhw0/uc8RbkwA=
=huaD
-----END PGP SIGNATURE-----

--4lcney4yuas6yzqz--
