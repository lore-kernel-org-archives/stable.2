Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126866;
	b=ro5/SnWwBwKiE2lJgddwpVQZ+6zW1sH0nElhBjnIUQJbybMMnFzqzoHhsifLUsb6VFc2
	 ZVhARm68Z58Irza7oPV35C4Py7GjczPQG5msglLQ/za2DOvvfv+v0juwGoZ0zk5Mi3HQV
	 Cu8xrcg+mQQMUbhw2JTuzCrabEi4k8c6fUYmosibilitz6gxikwmEfd60BcW3ii6zf0Bo
	 IVgO5wdPLPOCsiMTE73o95vVKyY6v/FgF0r7tuC46xRfRo2u88m2Bouqgyph0MX8zUJUg
	 baboOjX+ULVT7FYgUo3zZQM9rR4aLk6L9/atl4dE5RavJYj+3/meMr1PM9WYGE9m4NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126866;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9N1CWasZGkiRrl4HGEKinMg+JxiGWYXRXUv/xDdFCI4=;
	b=0/jM9bC0smtcvDzqTt3U8wxVgnHpFPRYNsNO9WYIWjQAo98Y2KupOBQIoLIGI6658HlJ
	 Ho/U2KVCpN5gWcj8ih1D7crq0jYMVEr7rl2yVJKhrQyyZrIh9UzMVBh4IQhibZOoarp3Q
	 R0LH3xsJc0i8iR1nGrXBrs2x/ZMVrwU53GkbPyVGwl4GY5Wtvp+JMcomdAPgYFgvIkA1f
	 mbxN/AuUvSbULBpUhfOub6lPhH151/7odrPMO4J3ZoHUKzO0aq/Vfzxp2AyybzlfR/ym8
	 bi5CuyeE7vkX3lqt9ANkSnNLn5uZ25CpUxf+NDiYJIA6/i41e6g+l9w/Eo1DfygBwjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ci3wtW58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A80606A31A;
	Tue,  1 Dec 2026 12:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ci3wtW58
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AAC56200EA6;
	Tue, 01 Dec 2026 13:07:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126859;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9N1CWasZGkiRrl4HGEKinMg+JxiGWYXRXUv/xDdFCI4=;
	b=ci3wtW58+/K1czlSHQSddjk2hzP6lkXQ5UkvAsMZ2XJxoLHliJHi0bdLmM9lTnwwHt5Jdg
	f6zLwsIT7Co0GVyVFEWpdTErN3NC1at9gezxJf9mvt/zvpUl+KcNqeoEZSyiOaKfm+Nodr
	9XE+Q/HvJOaj9W6/QajxTkEZRLbgReZXcNiXBNv6xB4cXRZvRsPKQsk0+mcnR+exq9paNC
	hMA6wVK0ilDH/TVgQ2CaxUSuG3geAUUkG1UFrtF4gBMF7nKTMSLKbtI5RcvdB2aZS6753Z
	HOVMojQ1jQW1ZEMZebFJTaQ5tH6/xDmy8WoTcHIHBOZ01xBcjGieeDxEXrKgDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796126859;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9N1CWasZGkiRrl4HGEKinMg+JxiGWYXRXUv/xDdFCI4=;
	b=TQh2HYs/K7KNADajGcbxvKLJzN65kZjx+9iH/S6K4tRMDedRWxyyQ6Vw0+CmvabEaFRQwa
	zK2JEnNkHRTqqWaYW5gOh57R8qVtxukyAfvA2GxwrvA1jNkjTSd4uiaoWR817GGbctDV+B
	jbhFcoqTUWSPIvOu9aS5+1+XULHDZGJtJHqCeOrU7ZD0NN+UGKhMjjOYVb1spukbEmnXl+
	QdD2OCJxy5/Dze9RjNDq4UG0pvxN1nrJ9WP2aCf9wI9yXhzPojrJRA0RbhHgo7YqOLKgkW
	KTqQwpQUyLPzT0EuTnXZWDaibFRBXhs+rlQqc91SJySqCL2bH3K7d4TNcNQkLg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796126859; a=rsa-sha256;
	cv=none;
	b=C68/B9JUWx1PkSWYNKUpFurDAm7MzRKE4dsf3iiZmhxjZ1fi8yj4Yc8WgRkaLi3OPerkSW
	ZQwQ5PORFHVD1ujcRhV+eGUhXWjo+0OwwVkVDMeKETPULjUbCSdX9YdbFk4SBR6tBpDNxI
	GDySl64eAkcaJuKJnkpiNKp5yOkZBe3QXCU24V/Okt0s9FmcqDcn53sMX/80q3XVVTRI1W
	B2Aw1oZtQeUr4axSR8CNsxuOQT81i9114qNK4jqzf2EHScCyFZNohBET/7551lzso9EehV
	sMeEDoZL7BxzJxdyCHB1IsMKN/oX0prdZAze6amamYHJplYDPQLMYwRaN5vUbw==
Date: Tue, 1 Dec 2026 13:07:39 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
	Eric Evenchick <eric@evenchick.com>, Maximilian Schneider <max@schneidersoft.net>, 
	Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH can-next v12 1/9] can: gs_usb: gs_usb_probe(): init
 netdev completely before register_candev()
Message-ID: <20261201-bronze-cobra-of-politeness-7c00bf-mkl@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
 <20261130-gs_usb-fixes-v12-1-9ba1f84c179a@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="2duurlzgp7tlg3qp"
Content-Disposition: inline
In-Reply-To: <20261130-gs_usb-fixes-v12-1-9ba1f84c179a@pengutronix.de>


--2duurlzgp7tlg3qp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v12 1/9] can: gs_usb: gs_usb_probe(): init
 netdev completely before register_candev()
MIME-Version: 1.0

On 30.11.2026 09:03:30, Marc Kleine-Budde wrote:
> In gs_usb_probe(), gs_make_candev() is called to allocate and set up the
> CAN channel, as well as to call register_candev(). However, gs_usb_probe()
> defers the assignment of dev->parent and parent->hf_size_rx until after
> gs_make_candev() returns. This opens a race window for the user space to
> bring up the CAN interface, while it's not completely setup.
>
> To close the race window, initialize all CAN interfaces in a first loop a=
nd
> then register them in a second loop: Don't call register_candev() from
> gs_make_candev() but explicitly from gs_usb_probe(). Adjust
> gs_destroy_candev() likewise, move unregister_candev() to
> gs_usb_disconnect() and the error paths in gs_usb_probe(), to keep it
> inverse to symmetric to gs_make_candev().
>
> While moving the error message, use "%u" instead of "%d" to print the
> channel number, which is an unsigned int.
>
> Closes: https://sashiko.dev/#/bug/linux-be54de7d-0b75-408c-b3ee-dd90c9756=
857
> Closes: https://sashiko.dev/#/bug/linux-71076d59-0843-4749-a5ab-fdd98a085=
82f
> Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devic=
es")
> Cc: stable@vger.kernel.org
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

During the net-next PR, clashiko found some issues.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--2duurlzgp7tlg3qp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw64iQAKCRDMOmT6rpmt
0s8UAQDvUsKCK8hpbJCDIaiiqGYix00hqVEXDGOpnJ+dW5zpPwEAyDzXEYVyeYt6
lUhVxBON9goF+M9OH0k1fSwg5TyqlAo=
=/arc
-----END PGP SIGNATURE-----

--2duurlzgp7tlg3qp--
