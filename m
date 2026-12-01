Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123154;
	b=EUAUTzh1ziNsd61JEiU71NX9+mYLsEm6Gwl/Vm9iR4RYTHXR6oyBuuw7UlDpvViSdoLs
	 V9n5OvFRjb2HgSzoxk/BLHzmB6895ninOMlZzzJUkadP+GVCmbCnwb9NUNHrrQaTrdTrR
	 caJwidoOTBEcFKi06VMfogYWxCjpeuq8BDbT+H2UzXmK7inMOBOnyLNnSFy3FSAx4fUtN
	 yYXKS61LdrS27RK9TNYO7J2J0tvKmqoeg4VPGi5eB4lKTxHelv+DbxiBilSdtRI2PpI6C
	 vhLYZkuAktjJiCpm2YHTW7l87WK7GjR/Ntkikk/0FKpPSPkGGjaR9p753Gn0eE7MPUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123154;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=WUlx9r3GmKKMMHq9TfjqJfqdtkQUW/aiWvPYlXUV+ow=;
	b=UAIhSl1LJ1R9xuuAQKlu7Rm9re/AFidrkiNZgr8M7Q4jYCasurBIPW3mu3bEb1v5N218
	 E2O7Z7hTR6Iio9NGNPPRWUTJR1uJBTahdcTkZzEN06niTgGE7DBPam7SaZbg5oLwH0s9s
	 kbP3kV5H/uiaRJPQ0PXKP/YGy4nID8c/VkfwYVKrjiu6uXIYkpEhlIKxnkYU1PCDQu3H7
	 Nc7XhBtvCsQuSQPpzcc53CKu+PpxK36OOW3Z9esHc+elSBZELwGOToIlhzDcrhrkOdLbF
	 maHzHptUvMKuC8yX2Y63IXMmr8kjadKyXG++dht//c/C0gtd2UjxV1vNvXT0nqa8XHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UXW6M+aY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23EC606A31A;
	Tue,  1 Dec 2026 11:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F23EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UXW6M+aY
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 79B18200EA6;
	Tue, 01 Dec 2026 12:05:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123150;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WUlx9r3GmKKMMHq9TfjqJfqdtkQUW/aiWvPYlXUV+ow=;
	b=UXW6M+aYaWVcP4GuK4cz4DVMkByydDElb6M/4KT2thWkFqA6lVm0IpxDgJir1hfe3eMI6w
	4cP4UUIgw2TdCc4mWTPnW4fvimIGH+dIl9orkO09DDNd+nZcPgwIDR9Hbof5B22Wh+jeFy
	wyNt0+IpOcbcIuRnoHingtcOEEgLL7uCsF4MBb4XHquOQojWQ/nzlMcQBGwS3UxJstCCzt
	/rbLQruo5OdljOp4sDRr73MLaTWvBfcbuKoE0nVqEKTDjQiie83TQ2+MlNGvG7IBnGPSld
	9QikP9f1f3Q6na61THxQMtig8bb4TF4Owf0ZV3lG1HAkiyiJcwB3jVB+wEpwpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123150;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WUlx9r3GmKKMMHq9TfjqJfqdtkQUW/aiWvPYlXUV+ow=;
	b=DAMPwD31e9J4zAPlt64S15plUfw6xuFwQVNdXHBT3qEpbN3HDJBza6VwhFuGuHMtWek4j/
	2AOzueb9NzZu9LDqPcI17I9HpF8TbhEkr+us5+fEQNr2fVf9cw8ruyUFayCHTzvo/LM1Bv
	gLaKxbHG9ksCg4oUWoAu6Efa/D6QYA11ZHM12TLlTsWyqvG7sxwV31j7m1F9JA4Frvvj9J
	C52REu06SnxCQliMMa1fUff/owXvLV0V8uBOu+m9pszUnp2q55Xuv6ZqkWQCYW/5fAp83I
	Dm04i2CMmukdkyPNnFJmB9rVRZI6m9rDYrhnixuQJu0CT+FuNAiz6QEbmgDmkg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123150; a=rsa-sha256;
	cv=none;
	b=GBGzv6kpqstfGf3cNSBeCn6890RJSnP9y4xpY6ti/JrJhXNzet+hPKceiho2MbvYISSzY5
	b2heOFqN2+B79EgpTxRjQ1oKirvdTr1DpwOxRXBpSif1b0/x6/IkGFtbzcIOca6vmke8LJ
	YGEirNggOHtS98gbG2mcQ7mp1oMwHUsk/q/nD2vB/GHBed2uO5mVc2HbyGJrCpkFQ93wP7
	y7urWatu44Xh73tf9Y77fMmGl1yzc3g6AzJly+HfOzIzG5JKT5QrUPvzt8zHSLn5ARFlXx
	WM2gBbKRsCPkYn50Qk+sZTkEhGrx7vFDxw2UNWokT7eMOHkBONdL0r5fNF/UFw==
Date: Tue, 1 Dec 2026 12:05:50 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, kernel@pengutronix.de, shuangpeng.kernel@gmail.com, 
	stable@vger.kernel.org, vadim.fedorenko@linux.dev
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
Message-ID: <20261201-elite-uakari-of-promise-38a90c-mkl@pengutronix.de>
References: <20261130092003.1946901-2-mkl@pengutronix.de>
 <179611808903.3146.10926780520247936704@kernel.org>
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
	protocol="application/pgp-signature"; boundary="xrzjsoxmovxuurru"
Content-Disposition: inline
In-Reply-To: <179611808903.3146.10926780520247936704@kernel.org>


--xrzjsoxmovxuurru
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
MIME-Version: 1.0

On 01.12.2026 09:41:29, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] This patch moves register_candev() out of gs_make_candev()
>   into a second loop in gs_usb_probe().

Will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--xrzjsoxmovxuurru
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw6qCwAKCRDMOmT6rpmt
0nB7AP4+gZfdIQa36IE0Nkc8N0jvMvMvYoog/F9Ua5tm0z5pzQD/XPABTrf5X/cn
k8cAO913+8E0d8e9UX/FxUpt9BVBGQM=
=4PjV
-----END PGP SIGNATURE-----

--xrzjsoxmovxuurru--
