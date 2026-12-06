Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593609;
	b=wWmdo7jHr4H0dh2uXqKP5fw0XOb9Uu/lQD9KFvCzvgi4TBVuPbWk5A6UaMugNx0BMnBY
	 IwPPnQAyqO4PADJ+Lt+I+jezYSQAjSP8Ou9EXXLwXwnHCOn45OQgM7HdYTrHOKY7/qY/b
	 qXJmG89mwPEufGiTn60MEBrS5vMAEwQ0EmSWVBxTyOGcj4k4OT9Y+PmNHkuEqe82qERof
	 0f25qNZemEsV39F0sN3EY5bKWgQ5IOKHEbh0SEi3PUpFsgMfXwBXG9l7QRfV2Qhihs5dB
	 BoNh5rnZD28L+cFKIgdVHuyBqxSDx+I0QqnqYFYmAU5rZCzknPzJ5uxRQkztQchYAlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593609;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=iENbAYKMr/Yo5s23Q0eO7kw1LHxT83JP+CeuE9Q7Z6A=;
	b=QHS9wJJDNH0+j42F8upB+SK8rglOuIIZtyVll/xnEkrTBWPeqMDtbY7Wa9LPtCjp14/N
	 WVJcUCDAfT41IsSpsXbF4vz4W1q/PKpdyaTe0uwMLXDDgFkzhSahMtMVmyM79u4ODXfNt
	 PkDs0KHifdXKAF/vQnW+jJ/Vb2n8i4t3WSljSRBp2SqIy6YWmn/aTQSuuHg4sAiHs78Wm
	 YmwsTVc+SWHJ4FuwbtHhpsanavcMTF2f3uYUc0FDjEzUmCInK8Th7VX3rn9+0QyrG/K1j
	 d0uUHJvHaamAGPu8/YdY4XGp3IPpj7pytC9/Ss0WOFYfjk3h6HT3oVXo5U24atUkjBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cQY6mcuQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2BB606A31F;
	Sun,  6 Dec 2026 21:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cQY6mcuQ
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 18EC320013C;
	Sun, 06 Dec 2026 22:46:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iENbAYKMr/Yo5s23Q0eO7kw1LHxT83JP+CeuE9Q7Z6A=;
	b=cQY6mcuQmiwcVZ8fy3hHKnZWCabW8TkwoUAibYMxNd2EFDEBLb2xN/PmcbYhkvR2cBaDKz
	rCjGGhfdx54jfTRHZfC1msKy37dhc6aCvFC9d+tkmG1aAnCRCtajRaPNH/evo++lDioBWN
	xzWIlUf7+KvSGx+eQG2xs5oR3Vlqz+h1JoqQl7U1qHGNODRkuMQyukEv0m+MiiaBDXRMQh
	6zcgbw+AjLsiFJ9ZoQr700WjOWGFqEF80QpivSmUbhtHwxTigEh4ewhnnBY0cx+SjmFCYm
	XoS2jBy3vb8Lk2NAH6WaJMrLr80omQ85ClIv3kbvCTOc08PvzFzoZbJdwd9jtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593607;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iENbAYKMr/Yo5s23Q0eO7kw1LHxT83JP+CeuE9Q7Z6A=;
	b=fiGdUY4gMlpSzjNiI+tuE4Ih1Ifa7ONEoIYYiFrzJsQzV+o0OlCiYwoYbRk+GRN9O6sai/
	9LXK48CE+mnhReOkcsIFe7+6SzZ3A0xVVP2HcDFKHkPuJNaawxGg4fOKRjQG9jUeOyGyPv
	a138MKgEC+qiZ7gij1uAVIkmQVxHnWJpAyxzLW9krM/C9sT7fwch+OnSYfx+djLQeRSQYl
	QTd8PuMnLFOzQ0aSdW03PcJNueptBxGGgMdoIVb2B/gt8KASvYqLeGvhhs8Iz9iRTAi/tr
	x3x2usPHLufNc2NnR3JWvuYvyYLKz/8vAYztCsvM2+G402XCbx86NrlGE+JrwQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796593607; a=rsa-sha256;
	cv=none;
	b=UFxY9lhFTjLVz9nMcM5EXXIjPa3+mKgEOSDlDLqjVxl/uugi94RPcJXK5HSl7CAAFHMPwU
	UnG5jMFdiT0A0xvJ6nCLSYK2KutsN8gV7IWXtiRZcGIjlxU3T+7WOP0/RnYQi0BvrlIm7U
	LfakKUEytuR6+cCJi/wO3VgqjYby3gR9V6brd1E6gTcBFVbhi7RQOxflUW1wE3JqalVfD9
	eYeNcriaeKuPZtHx98/rKl312xGJ07ff+TSoJP4dMavNBtQP6XrZkLhaPJ6Mks+LdoHu4U
	COqp3aVk8A3BhsmBiq5RtsyMQstfSwGA1iEVTOedVTop88NH2bmywZiZ93hRTw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Sun, 6 Dec 2026 22:46:46 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, socketcan@hartkopp.net, wg@grandegger.com, 
	davem@davemloft.net, kernel@pengutronix.de, linux-can@vger.kernel.org, 
	25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, byu@xidian.edu.cn, 
	wencheng@xidian.edu.cn, kuba@kernel.org
Subject: Re: [PATCH can-next v4 2/6] can: bittiming: can_calc_bittiming():
 catch brp * tsegall overflow
Message-ID: <20261206-transparent-ethereal-pig-8c4db1-mkl@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-2-fae7aaaf3191@pengutronix.de>
 <179635630301.3142.7923136246459818126@kernel.org>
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
	protocol="application/pgp-signature"; boundary="6tvuhk6pj5vnv5zr"
Content-Disposition: inline
In-Reply-To: <179635630301.3142.7923136246459818126@kernel.org>


--6tvuhk6pj5vnv5zr
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v4 2/6] can: bittiming: can_calc_bittiming():
 catch brp * tsegall overflow
MIME-Version: 1.0

On 04.12.2026 03:51:43, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] In can_calc_bittiming()
>   (drivers/net/can/dev/calc_bittiming.c), the new=E2=80=A6
> - [Medium] can_fixup_bittiming() (drivers/net/can/dev/bittiming.c:106 at
>   this commit) computes 'priv->clock.freq / (bt->brp *=E2=80=A6

Will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--6tvuhk6pj5vnv5zr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxXXxAAKCRDMOmT6rpmt
0p9gAQDQZbR23xcSQNCiiMuC9pZpiJno9uobZJ2gKSCXJEB3cQD9ENUJo25HCL7j
QnsTaGfa1G1F1QrpiC/35w1qF2rWDws=
=T53F
-----END PGP SIGNATURE-----

--6tvuhk6pj5vnv5zr--
