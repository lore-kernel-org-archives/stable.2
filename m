Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070900;
	b=2z+mcxojkr34LHRajvkYvSX38x4J3Bx/fnWqs8dGgN8QhsD7iEEQ1OBzhbmtCMO92K0n
	 8E6iXWq3iaTRGF90ryCzIWJha5B8/zXEf2Szr0kjxUukebf9CPunBSGv4EO4sfcKfRfbK
	 9sNLmXZ3J2HYD9mkzRcto8jSxQQ7JkyvBiAWRoP7NalGDNwjWgvJoyFkE80wqSDpPGaZX
	 ylmz4wKd1MAEDLHoCv0XF6pS4d1yot1qNmNSOfN1JvpV+rIqftG0O6yRPU3t7ZwSccomu
	 WGTCcRNJevFFkNa0+gT4mfmUySudcoLJaIIDYCBDXG+L9En5d3vTEn8e1fkLxLwuQnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070900;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xy+PEKqQSWRp1DiQmVNdI9UBiF7hAKM2trwKUwt9jJA=;
	b=I7T0Kz4nCcrCSA3TMA5zQKZqud5xQYq3GJHxS5cEaeucGSdi8//xMOSvF2DupeXjFvau
	 KlakHH22yqAA2IklU+/M7n9pSML/kWHc1QwEQvF9jbp17rmwujr3a7/A8Z+uWxE8Wahae
	 uGx8/PWxRwRW5YrMhhvfqG3JNhIg831c0EgB867C8oP+fC4kKhHYfkx/Lywnyrg+TFTrK
	 8TC6SEtCmEDEyGZ4I7r4A68sg6io+PMArn6O5yV/4DDjMx8hcUejz3HZpQvil/jojUCJl
	 BRbNfpCmAtTaINUmhPfn30s23l8s/aSiT/6OfI8GYewvn6C2JZF6MZRnhSt0FcnX+vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SaJ4GTlN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE44606A325;
	Mon, 30 Nov 2026 20:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE44606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=SaJ4GTlN
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5313A2020B9;
	Mon, 30 Nov 2026 21:34:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796070887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xy+PEKqQSWRp1DiQmVNdI9UBiF7hAKM2trwKUwt9jJA=;
	b=SaJ4GTlNw6c6dE+v7TlHIsw6/dOWXdj9elV51VXIzHUQ7P53mMQczJl36pv5Ts7KXOw3w+
	07vahghhLABEaYtiWfJ4VrpucBflNlULvjwXCS18YYH1bMzQCaA0IM/CSVO7CyoHm7EbW9
	Tkb7/ZhTOQ5DX3Rofz7FpMKxn7+FXqLUNeorWxprlWkmqPb8aabm6LMLjnsfpa3wvSr+2G
	TYBwuBZCJkrX+QJcuFHne3hhP9qCnFbkDbl1TsouoHlCAhx8Fl+ArlATAu/ddq6RnIAG7h
	01e3cjyxq6VTNbUL4PJCp3vxubuKIRpAorDk3WWpzugBUzhxW6svHr0XXOH2Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796070887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xy+PEKqQSWRp1DiQmVNdI9UBiF7hAKM2trwKUwt9jJA=;
	b=UEwW+kof0VLkhrfuAR7pQ/+fc+HJxT9tiWVzmGmMD/wmxm+elQlvoSaFwAgxCg6ukrk3yq
	f5zLuwaMjSDPuD4uuXOndf83fUhMVoY1yUV3Pq0Pnah62fPXmyBfRG8R0pw9XoX6y4iQh5
	nn007d9bY/xEPqHrlIi+ootWdbJpCxTdFvtKW2gng/wFmBYuaQOQEuovdgfhaZ7AbyVnEG
	BuLlwXI4nmQ7LpfqA9W8q74j34nXQySpRo8LfJBbp7rubXd8oygit6SaWYTrnxRlJcmRrD
	OM6PhWEJSRdpNGxpJncOpSw/oJDTaE69rKD8nSXN+op2YUfAL+4mx9/HJBa5GA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796070887; a=rsa-sha256;
	cv=none;
	b=bkV3kO1j2k++YI9ePRGl5p0ECTEMHldc+o7tG2jjU1+zvC3DyeXYnwkl4fyAK3PY/P9VGI
	+Mx4mdM5gp2niLErOhU0fqlzZdF85Vu1Do/hOk5KntJusnJCR1E7gLPQfvWDE1yg1DrJoz
	FKVq4a3ZflhOanEd2dUhbwvS+o2v7e4hsNDYrQVcxmPKc4ajrLQd1sA721cji4aioTaAVT
	EJNij5v5Xmf9XxeD60qNksoVKj4ZisPyIyWfBb0bi50iYo4uGAreYpqTQLVD8862aa90xo
	eCJBr1g8njzAX9pbnuoZCv92k3isXlJGwLBAnruUa0U9/l0tE9oTXHVWTf3lMw==
Date: Mon, 30 Nov 2026 21:34:47 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, kernel@pengutronix.de, stable@vger.kernel.org
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
Message-ID: <20261130-controversial-beaver-of-business-c8dc99-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
 <20261130092003.1946901-2-mkl@pengutronix.de>
 <179603061245.3305.11118471376964921928@kernel.org>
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
	protocol="application/pgp-signature"; boundary="hvod266ydbn63wq2"
Content-Disposition: inline
In-Reply-To: <179603061245.3305.11118471376964921928@kernel.org>


--hvod266ydbn63wq2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
MIME-Version: 1.0

On 30.11.2026 09:23:32, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

As stated in the cover letter all these issues have been found by LLM
(sashiko/clashiko), they have not been reported by users.

Patch #1 closes a race condition.
Patch #2...#3 improve the control flow in OOM situations
Patch #5 fixes an issue with different timestamp configurations per
channel (none of the known gs_usb-compatible firmware versions exhibit
this problem)
Patch #6 switches on context analysis.
Patch #7 improves error handling (a function may fail in upcoming patches)
Patch #8 improve error messages
Patch #9 consider wrong channel as firmware glitch (none of the known
gs_usb-compatible firmware versions exhibit this problem)

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--hvod266ydbn63wq2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw3d5AAKCRDMOmT6rpmt
0ofUAP43XO9qq6HOLqzEtmmIlebKmaBkDMGxejtFv7TvF9awAgEArvYrB39+3E9y
rH0olFNUX4Lj+wQJLSx+cLiLoOsNZAo=
=kT/6
-----END PGP SIGNATURE-----

--hvod266ydbn63wq2--
