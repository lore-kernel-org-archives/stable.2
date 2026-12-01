Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131110;
	b=MTEmsromoRSqxC+h/gMaK2kF7g0CBv51XVkdBKSnHJEC0GvrmkMmBRWnzkQ76B3rMAhr
	 y0/SK2ksh0Nq2cwRzb/3EDKYdb2qbszjLkfBNGyiWKkcrVPG9ozDG0tcvhALkxafvrvZt
	 CutfVEL3+nHLOuPBDLeYKZiPkMZqfsCIi47m2VX9mTh4Jze/pOVnO470F+XiPW5tLg4wY
	 ZrK50AuIo4QJsCc66jBfh/FxlHm/4A35UUHEp3+iw8rx7+uUj9TeABIp2AL+JoB0h9QlY
	 MjSUuCKUyqLcErqqH4FyEpSXDBEh3AI+C6plwcgy9P8HdSczNCkOalXU4HS9SGpshTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131110;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sO6PsS1ay116JNcYCsxa5iTHJ6ZMZUbg9azlOtDUo6Y=;
	b=aXS4xVH4zBowLdPJdvae7d7PzT+w/HXSk6ONvxfPFAVOOtEFYNNoMA7vzbhvAbdsD66Y
	 +DY4oi6VgP05YAuFTJF2SLx6bmPDwkiHiVuIBKMrovn1I5C9yV6GmD9wWUQay3LMHUPaN
	 n0ltNuoQQ0En4KFGPhZSmUn8ECi2mROqsqVMqArtA/1XKWrdvIz6beZCbOkzOH5Lp8CYq
	 XmMI6P+sfancuPsw8kzGtjG3FRwWzob1E/HqtF3T6HKvPjefzyflVtcCgIdJsXXMfp7fN
	 gH5QwAncPzfv/XgMKx7DaqRGHWf1QB+fKFJomssEZ9sxUht1mGITIzlbRVIHOaPI79Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ady7WGEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1A9606A31A;
	Tue,  1 Dec 2026 13:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ady7WGEI
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E6218201B44;
	Tue, 01 Dec 2026 14:18:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796131103;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sO6PsS1ay116JNcYCsxa5iTHJ6ZMZUbg9azlOtDUo6Y=;
	b=Ady7WGEIPOc9XngKIGpDnUQr8c3t3sFen8mEDCrpEA1RVh0QsIBOI3mYrsOz+fGrajrpgU
	jamdf8JNI8urd8EdlahFj3V3julIirpVm2YzgDC5TwdwDHq1yM8xSQc1kD2fWHLCyt5uQI
	EqaP26WnvBpGDp5qw9fKNOPLb/p2gIeHR3mW+K6neghpdUNRc7s0sX26OGCogg3yojm7D4
	JSgzlPKbvEKKnTqhDTidZE3k0Zlpp75HWUh2AiCNL3HYiPxBx/ET5FAYDLJIa/4tPZHqFP
	MhVHvQxoNcXuvmCyPOwfcVAmk9EWMPXT8RZTaLg+1Mb7DuS+1hE5YjdX8FK/tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796131103;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sO6PsS1ay116JNcYCsxa5iTHJ6ZMZUbg9azlOtDUo6Y=;
	b=DUygoKFDeT4uwsNerfESJ3GPZT/buDJ0XvNc6yG6QxJ4MEPD6ylCYDMkcuqdb8rEBroa0A
	6geAInmwZwG+PB3W9cG4oNIxK5NOJBVHOYiq7lgsKrxJu0fVbJi1b5G/G0EzOOhZskRTHc
	u3L5DOQkt9p/w0vJtWs/bzUWzpqwpTfuWGCdJSWyV2sdtq2Ty0GkBmkeZh3y7FKXqu2/+p
	uIIDyIhgELzn7nFvX1Pe9zH2tPQ3mXw1QyrwYGB+BTqO9YLBWa7ALQXsYHaNsGgkXyRqye
	cQfD8vDbImmy5iGQuyGQS6mRqsn5IH7Td/huNbxPl1vEdyogyMK0Pq8dxVzOrA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796131103; a=rsa-sha256;
	cv=none;
	b=FuM9RXNbvjCetw+DoKyQrOXWYlRsh5ewVGZWL/D+0H30kMM9XE/h6WbJkTcWzGRdaOpepY
	MaIgqS7zjhEp9zGePBNbzPU4ap3Ir8D6J49SjafzNpFPI2CM02Bl612aDzTqCYP0Tkyveu
	vuMY/Ammx4S8A24voZeal3VqNNxkmJ1WKbeBw0sqjNJKnJ/YPMvWvYJEuNBUf8J1pxtPUo
	0WCtnRh5KJrNxtBPej6mgnTMz04i8rwTlIEsSUkcRpgQ7IHu5BeQRunlo2XMgGtw0bRe9E
	0Yr9VgshJnOpaioKBOdIcAo3eADdg+WlZxSQ8G4bXQq6kVT8Lw9+x+D4EsNO0g==
Date: Tue, 1 Dec 2026 14:18:22 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, kernel@pengutronix.de, Vincent Mailhol <mailhol@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
Message-ID: <20261201-strict-meek-quail-7e45b8-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
 <20261201130450.2195418-2-mkl@pengutronix.de>
 <179613054668.3305.7948648498139485724@kernel.org>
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
	protocol="application/pgp-signature"; boundary="6ljbxenjqn2e6sev"
Content-Disposition: inline
In-Reply-To: <179613054668.3305.7948648498139485724@kernel.org>


--6ljbxenjqn2e6sev
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
MIME-Version: 1.0

On 01.12.2026 13:09:06, netdev-bot+sinfo@kernel.org wrote:
> Hi!
>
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

--6ljbxenjqn2e6sev
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw7JHAAKCRDMOmT6rpmt
0uV4AQDHb65BUQJYMmMlHmNiOk+JYSJNCojdR4VYf8baV2xJXQEA0FLsdMtFtjHs
GhLgRKRAO+LhpkMUJljji9XMkHyT5QI=
=NH7q
-----END PGP SIGNATURE-----

--6ljbxenjqn2e6sev--
