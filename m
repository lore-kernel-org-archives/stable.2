Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236858;
	b=ZNyVN1p+0tkMp88JWY5ziNS54RnjaLgrafMwHGoFS07tDTX7usQgsXfMCL6KJEUX5NJQ
	 YnJvTV/xPONl6m6S6K84JXrrZ064PQVrTR08lVrqX8nA9YQdqzTLKbe3Svd2pDPKTDwhv
	 JFi7oDCjj4vusX8MOx07vXnSPvqgUw2lTd6nsD9qXoV2CEYi6KJlGmrZc0OmlF0/yn5fC
	 L2Olp3kFBrGFkrWoGicIk8o6GB3tnlZkICKVKUqpy9xnUMbqeiqtO4/xeTKmd90731uo+
	 YFQAFVFoyUxtO9hGxAE1+t5DhlRuKTIzGQNEN7KynJagO/zrP1PPA3DzZJEhIQiHIhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236858;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=HlcwogTjbMtcyePB6tN+p3efPDBe4KmrpL6dnbQnX4g=;
	b=5U8SI6C2IyHMoIMl/QJCv3XejZe4ZUGDVTwGBM400ti1tbW6LU4VZQqiNGxEB4Y6NK8w
	 SNeKSf8MZRFKCSHxT0PSh/6Q/EE0HELq4vGavG0N3WgARJDHSl7efrfAvb40TG8iygWzS
	 8rXxmiJ5jk2zU/Mng6Hr5p1MBOAnT7jJdKY+vSJLw9FzknZ1V2MXvhx4qT3WNoTvrjxLL
	 hPonmnb3xJb6YVcYnamrVgwsicUilPLx0V8yZbSawYWrFrXUNKkChe3SOIc4fEHwomIXg
	 2FJUc5FMFbVD20V5UOzcHVByeo7C6lTtfkg57urpkOkG31HgdpJsYNCTQ78KNx+WCPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YhNQHaaZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D52606A6AF;
	Wed,  2 Dec 2026 18:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D52606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YhNQHaaZ
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 667B820285B;
	Wed, 02 Dec 2026 19:40:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796236849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HlcwogTjbMtcyePB6tN+p3efPDBe4KmrpL6dnbQnX4g=;
	b=YhNQHaaZN9VF9xNh1+bykDZRDPMWquhP5oHZjUSqTFaT368+T6kwZYKbRc46LM9R4lqqKh
	VoZt0MwUyvF9P71ei91hIGVyLO+jT7+twucsvMJ4yn+7lML6RlkjL6EGWNJ1+mJ6v8najQ
	IKM0XIXnboqsQxl/bvLFiuOKoOyCP8ll/CZopA3ayAxS5tbbXLFV+mK2J9vNgfPeUN/P8S
	j1gaCv7CPuFYFEaj8XBBB5ulubm3MvmbbU1J3bVZMNV1nvRBY92pVq4opXqH61kAjxi5up
	ypK1maPtSWTW1ikmDtg1z4L0e+Qh10sm4ov4lX0f8Ex+4lxrhAlEUo1lra/cJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796236849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HlcwogTjbMtcyePB6tN+p3efPDBe4KmrpL6dnbQnX4g=;
	b=eVHw04o3K6MakzF8H3A+2OC1lESypUJhUmnIjjWf2yoqwM1dIf6y1glRjBD1iwsszOhvnt
	s31SEJTip3nOtobIvJ0+1lq16HV2vSPgIkM6VAM7gUqJBxtkOc+rg+fysrNccP53TcKYMg
	RCoxenAdLS/Qe592wbufbDvIOz14ktD5QscUfcloTIWRbvydNvc80yg5RUDAmFtzVuBS52
	JMEG1MQ07/u9ih5ELtqXeMQIybUcBB3mbNPDXAzz0E4hlKDNSTJugI2lchKCcXkhmYpvW/
	ZxJQ/mbbBQPhKKCyOtcrjK1nvgxL1uROIXfiouLT796tZcCkur1fXGh4g6/i7g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796236849; a=rsa-sha256;
	cv=none;
	b=GXv8ivkIQ6J+euKIxMvP31Y0AUgpHc6HoWG8DGfC8LxhrZdA4w1r6CLVqb8H/ibtQ4ltRQ
	+GCwpIYce3vWOayhPGuDDQPokEFZ9MKPiNQR4650Zf9mCkGlbOPQkXgagR+RKxGyvNdXOn
	nFcO2biqKbVZlj264i8uPSmwf/XLNn4tIucwquNZDjxJ5OxblpgJ9wMcQNgEi04j18vH3+
	dXkbupTxij8Lp1MH+Haj8Z0/8MXo21vUfd0v8EWg+/rTWiXejGKPtQPxOIURxDfevetQWq
	6uwnfsCCah1AHUO12pAVwXG8vwb1npXV8hq8kSca8eJP10kVPeeDw0D6c6AJKw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Wed, 2 Dec 2026 19:40:47 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: mailhol@kernel.org, socketcan@hartkopp.net, wg@grandegger.com, 
	davem@davemloft.net, kernel@pengutronix.de, linux-can@vger.kernel.org, 
	25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, byu@xidian.edu.cn, 
	wencheng@xidian.edu.cn, kuba@kernel.org
Subject: Re: [PATCH can-next v3 2/6] can: bittiming: can_calc_bittiming():
 fix bitrate error calculation on unsigned operands
Message-ID: <20261202-macho-heretic-cuckoo-0e8d6d-mkl@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-2-e61f92dc76d0@pengutronix.de>
 <179617727420.3142.17006311535952509360@kernel.org>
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
	protocol="application/pgp-signature"; boundary="zwukucwmmhtfrtry"
Content-Disposition: inline
In-Reply-To: <179617727420.3142.17006311535952509360@kernel.org>


--zwukucwmmhtfrtry
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v3 2/6] can: bittiming: can_calc_bittiming():
 fix bitrate error calculation on unsigned operands
MIME-Version: 1.0

On 02.12.2026 02:07:54, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] The commit message of "can: bittiming: can_calc_bittiming():
>   fix bitrate error calculation on unsigned operands" describes a user-=
=E2=80=A6

Will fix.

pw-bot: cr

Marc
--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--zwukucwmmhtfrtry
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxBmLQAKCRDMOmT6rpmt
0qHYAQCmkou28cRf5vTO8obIWjzzSEplbbfVL5ZSNibv8JZE0wEAzm2Ow6fTErpC
5Cso3MEQYIgvcH3COy+gIB3JUjHquwg=
=6F3B
-----END PGP SIGNATURE-----

--zwukucwmmhtfrtry--
