Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.136.29.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847692;
	b=S1CxWO6vogqttGzqZdQYuQYYwPUEOPqkl4dcWVyM5QUgiHI3fkv1aDmAXsS3Q0/bG9qf
	 gUsKFIAUNcn3zEtNSs1zWjDxfG25JtCE5ffzPcBTRDzjALpaMQuWtOp7CzUYHfpA+u4zQ
	 m7FtXFjJTlXjf8ZV1Mt2GYdjzguf/WlPLwdshMUddiK1d7vdYJW3DjXsmPFOI8qToCcnl
	 T+QJqlgRV/cvei7+um7XJvsdOJgHBqBkgycpdxlAQiul0c3GEfZtLqEfT6WKp5gDDVr8I
	 v2wARiJrHT/OLY8xadLY1z5m06Jw1sfuDt77XBe8p8qHpigypaFOQ0lKHEncLzWV1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847692;
	h=DMARC-Filter:Received:Date:From:Subject:To:Cc:References:In-Reply-To:
	 MIME-Version:User-Agent:Message-Id:Content-Type:
	 Content-Transfer-Encoding:X-Bm-Milter-Handled:
	 X-Bm-Transport-Timestamp;
	bh=mR/MSYfBF5UA2N6y2miDWIog9bAawfIvBoFM3sfG94k=;
	b=KL4xIYeLUjpAI7zO4lnqitVJ/7IuYbc3NOYugTJrvv1i/VkPGsNx+p3vL3WUj/T7rYZC
	 fCIfpHCXrQQvRxQelYy1puRwx9t1l51tZXBI2VBHO4Bwim0/0bO5+wwAFpNRC20iPfyTq
	 Zbic6Ru3+9OmD46K0Nyf4yuEs3oD+VvR7gNI+C9Q9DjkFU8yXYnGQhF3XyhVWzzyveKG1
	 Y+gigWDAWP38TejHk2mrBPaz6/jE/512Rs/JJ210QKNMMukoW//eod683xF7IcSEd57YH
	 YRa8Qd+wkLyTnLOVbLCZCMwZqiJWYj70U5342AjT+IZbgHOrtntS6Xd28OSmKQrH4tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=proxmox.com;
	spf=pass smtp.mailfrom=proxmox.com;
	arc=none smtp.remote-ip=94.136.29.106
Received: from proxmox-new.maurer-it.com (proxmox-new.maurer-it.com [94.136.29.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC45606A69B;
	Mon, 21 Dec 2026 10:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC45606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=proxmox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proxmox.com
Received: from proxmox-new.maurer-it.com (localhost.localdomain [127.0.0.1])
	by proxmox-new.maurer-it.com (Proxmox) with ESMTP id E1934451B1;
	Mon, 21 Dec 2026 11:08:01 +0100 (CET)
Date: Mon, 21 Dec 2026 11:07:57 +0100
From: Fabian =?iso-8859-1?q?Gr=FCnbichler?= <f.gruenbichler@proxmox.com>
Subject: Re: [PATCH] media: em28xx: fix null pointer dereference
To: Diego Fernando Mancera Gomez <diegomancera.dev@gmail.com>, Hans Verkuil
	<hverkuil+cisco@kernel.org>, "Jiangong.Han" <jiangong.han@windriver.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org
References: <20261217-em28xx-null-fix-v1-1-6de2534f26bc@proxmox.com>
In-Reply-To: <20261217-em28xx-null-fix-v1-1-6de2534f26bc@proxmox.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: astroid/0.17.0 (https://github.com/astroidmail/astroid)
Message-Id: <1797847590.hr4qdq0ypj.astroid@yuna.none>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Bm-Milter-Handled: 55990f41-d878-4baa-be0a-ee34c49e34d2
X-Bm-Transport-Timestamp: 1797847680941

On December 17, 2026 10:23 am, Fabian Gr=C3=BCnbichler wrote:
> Since audio-only extension registration has been deferred, this list
> only contains primary devices, so the original UAF fix is now causing
> a null pointer dereference when removing/unbinding the device.
>=20
> Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of dev_next->devl=
ist on disconnect")
> Fixes: 95f76f51937f ("media: em28xx: defer audio-only extension registrat=
ion")
>=20
> Cc: stable@vger.kernel.org
>=20
> Signed-off-by: Fabian Gr=C3=BCnbichler <f.gruenbichler@proxmox.com>

seems like an alternative fix is queued for 7.5:

https://lore.kernel.org/linux-media/20261105070110.122371-1-sikorski.grzego=
rz@gmail.com/
https://lore.kernel.org/linux-media/771d0a88-fc41-45b1-9792-2086f36c7618@le=
emhuis.info/
https://lore.kernel.org/all/20261219165855.4e4afaee@foz.lan/

sorry for the noise!

> ---
> Multiple reports with various downstream stable-based kernel versions:
>=20
> https://forum.proxmox.com/threads/crash-with-kernel-7-0-14-20-pve-and-pas=
sed-through-em28xx-tuner-on-vm-start.186799/
>=20
>  drivers/media/usb/em28xx/em28xx-core.c | 2 --
>  1 file changed, 2 deletions(-)
>=20
> diff --git a/drivers/media/usb/em28xx/em28xx-core.c b/drivers/media/usb/e=
m28xx/em28xx-core.c
> index 62a1c25a2de13e25fe25b8e8001244378d57190d..ecbadf50a1b883d31215e5ec5=
50c145b1f4b9c5b 100644
> --- a/drivers/media/usb/em28xx/em28xx-core.c
> +++ b/drivers/media/usb/em28xx/em28xx-core.c
> @@ -1262,8 +1262,6 @@ void em28xx_close_extension(struct em28xx *dev)
>  			ops->fini(dev);
>  		}
>  	}
> -	if (dev->dev_next)
> -		list_del(&dev->dev_next->devlist);
>  	list_del(&dev->devlist);
>  	mutex_unlock(&em28xx_devlist_mutex);
>  }
>=20
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261217-em28xx-null-fix-dbc33c8efc42
>=20
> Best regards,
> --=20
> Fabian Gr=C3=BCnbichler <f.gruenbichler@proxmox.com>
>=20
>=20
>=20
>=20
>=20

