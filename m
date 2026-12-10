Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934424;
	b=3TheNT3xkf7c5qHrrIAgEO5lWCo0owfeqgk1M80Vxca0+VfD+GgPugERCVWs7a5jqVQZ
	 tGCjB4KyIJc9rpZ5znlwL7jw0lXz7tPxmNjldzRdsvGjyUujaddI2HfUoJhF/HRZqKv5j
	 KHXcFc1p8QiPsmNQj3nrlUSE3Rs1BtL8Nm6nD6GV+0zTqmu+BLSd1bUOc/bVED90Q48Y3
	 FudLzaIkiuKOjmxSR9+TEPXecXY3ad18XFTmSOqvvTLy9pXSHpGcmg1ch6A2RXKflVNaK
	 ryf7nFV6AdMwOjyJvZunr5HONSrayW+lOcm3OH05IFkb1cP0qjsygYyJoJiu4Lglqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934424;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cfWm/noBKkZZyAPFhVrret3gqe3JrH46EG1N0bhj0a0=;
	b=ds+4Gv0suqEJ8xC/3KOz1rKKR9fCzC7vhtFTHY2kvA5ZdCRuUNJ4cHO7RL+lcBikbC9o
	 MMLEi163mXZECKS2+Dfum0P8HR2m0dAHtOY2g9yr+gIGXgJ4rmyam1IwxW+WDCvO3V6UV
	 tTUy5gOFXfBSXfGZ68r5fXDf0ST17MPY2x0d0ybv5W7M3W+AxRBhTzf0kNvrY63+ci5DN
	 gjB/Wu5avEz0+3FzsJ9hZCCsIcVSCIcETpXN/CzJo1PY6aWY0Z+S3sS+XJpW5ELb4Zmvs
	 yyXq+3tQZyzHJyTzajRVI/zdbiha8TQ9fM79w4YASzuInwCGq7GDyQNuOZOh1Mv5yrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910E4606A31A;
	Thu, 10 Dec 2026 20:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id 7EFAB3700F74;
	Thu, 10 Dec 2026 20:26:57 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id C6DABB8ADD6; Thu, 10 Dec 2026 20:26:55 +0000 (UTC)
X-Spam-Level: 
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id 83484B8ADD6;
	Thu, 10 Dec 2026 20:26:54 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:26:52 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 7/9] mailbox: sun6i-msgbox: Synchronise IRQ during
 channel shutdown
Message-ID: <axsLDCcI4i5oijLs@shepard>
References: <20261210142101.2525555-1-lee@kernel.org>
 <20261210142101.2525555-8-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="oX4dUAHHlpVTGZpQ"
Content-Disposition: inline
In-Reply-To: <20261210142101.2525555-8-lee@kernel.org>

--oX4dUAHHlpVTGZpQ
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Thu 10 Dec 26, 14:20, Lee Jones wrote:
> sun6i_msgbox_shutdown() disables the channel receive interrupt and
> immediately flushes the receive FIFO and returns to mbox_free_channel()
> without waiting for an already-executing sun6i_msgbox_irq() on another
> CPU.  Both contexts can concurrently read MSG_DATA_REG(n) and underflow
> the FIFO, and the ISR can invoke mbox_chan_received_data() after the
> client is torn down.
>=20
> Read back LOCAL_IRQ_EN_REG to flush the posted write and call
> synchronize_irq(mbox->irq) after disabling the channel receive
> interrupt and before flushing the FIFO.
>=20
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-bdac10dc-aab3-41b2-a13a-eb012e1fd=
2f9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>=20
> v1 =3D> v2:
>  - Read back LOCAL_IRQ_EN_REG after masking interrupts to flush the posted
>    MMIO write before calling synchronize_irq()

Maybe this would deserve a quick comment in the code, the corner case of
synchronize_irq being called before the write is flushed due to
reordering seems legit but not particularly obvious.

All the best,

Paul

>  - Drop Chen-Yu Tsai's v1 Reviewed-by tag following the code change
>  drivers/mailbox/sun6i-msgbox.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbo=
x.c
> index 4c5669035420..3d88b779d59f 100644
> --- a/drivers/mailbox/sun6i-msgbox.c
> +++ b/drivers/mailbox/sun6i-msgbox.c
> @@ -146,8 +146,12 @@ static void sun6i_msgbox_shutdown(struct mbox_chan *=
chan)
>  		spin_lock(&mbox->lock);
>  		writel(readl(mbox->regs + LOCAL_IRQ_EN_REG) & ~RX_IRQ(n),
>  		       mbox->regs + LOCAL_IRQ_EN_REG);
> +		readl(mbox->regs + LOCAL_IRQ_EN_REG);
>  		spin_unlock(&mbox->lock);
> =20
> +		/* Wait for any in-flight ISR to finish before flushing. */
> +		synchronize_irq(mbox->irq);
> +
>  		/* Attempt to flush the FIFO until the IRQ is cleared. */
>  		do {
>  			while (sun6i_msgbox_peek_data(chan))
> --=20
> 2.56.1.987.g2ec0ab4260-goog
>=20
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--oX4dUAHHlpVTGZpQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbCwwACgkQhP3B6o/u
lQxq+A/+IvhwWx1EXBEkfmWMewx3vvqqkethAich4Qk+7rzlmzveUEFvNZtX8s0B
waCzQ6z6TzgOCXiaGO4VOEki3+EnKqiM0XKTLf4iyLH5AyseZfcZ9SCxvtgNWCMu
PP7GLJbWxUuBetNLAa/v+PSWsloMKLnGNbXafiuVByXctPQoTVidSZVoaFWhgUOo
X/6OxqKvjl5AvrT5vVz/Oymxxv4upi9E3dG6ZeqWtVtDQBA88chHSeiX6xHVw+WG
8C6o09a8nCM55GuRpip9kfl5PxglnOHuVe+5XLJP9NXUy8jE1VAp0QSnSFjHH+tF
LtlT1pH9gjp7jU+tTRSUJEzM3rOtRLGd3lvyS92HqusRi4QRLPDZpBS+B/Gtbmn9
aymdgTnZ4tlltwg7Wgla32au+gqwWZhfz+n3GXYPLyNO2PTwn3gzW/upXNsie6eU
2T3mPImmDHyaOQa/RgwuX6KCbMDIb8JWs+mvtCIYNzm5KTbZjoKnXcCTFzH1YjcC
l8azrWvTy5XiLv6edozARAScocifnDO/oaeo+hJpe4aKiq9K5IZ3vGEpv+m4udKg
H7tLMp5wDjukrpOKPp7kAWS5gvU6XuP4IsFeqmwujsQXPYqO6GcjWZG+x3SLEOSW
WgzLP09MvMnD2JtIQKNellQEttfTT8OORslbX4OVBWt4FVEh3WI=
=68It
-----END PGP SIGNATURE-----

--oX4dUAHHlpVTGZpQ--
