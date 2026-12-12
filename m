Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097166;
	b=ZFJHKb4Zbt7qHR/fyPs6eKh+6W87DYSmWYgKpubVZVzwU/wLkzxq/2rFdyZ2+EV3021v
	 kQEZQx1bPyFBl+RK3iGyc2AfxXWH7PkOj12XQd5D3+dKMLtw8SmO08dA4HyrOXI9swafC
	 wkf+bxExgApsrQ5MIIPdz6FlxmAVYfO5L+5k8PJBrOqeIh4mORld4ihCTEMBjhYlhedkW
	 3CsjLUahnyRu5GqWkhzBESS+8JEMvhyBoCAk8CVwp5NvLUMbRTdZ5kDVajPO3RC/oIfpI
	 D9kdffpqKveQh7ZUQJxDhmzZnEMiYc3+5g1REubPMZcA1IHvX5D/tvICNDkGCWIurFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097166;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=WzAQfZQeM/wGRYrexqwePRNyQY/3W0kstM2qpP26h1E=;
	b=36636w/cG8zxQAK8s8rnCnfhNbwqzZvzB3fQKKnkGnz4mNs0dr0EGjeGc8M4j5jTnyfg
	 ypFEsX9WScPYZ55h2mEr9a8g7sSsCIjR7nT4JxU3zIYytue7i0U7thHPn2TiOWMBqIRUK
	 9Ba6lvfVAn9/yySCRCe0fK/HZkuhWBV+ZB+Y+Rh1XHM4aFEofYffgbmtSsG5lM3P7tE3B
	 acV6evAmdPXoxjvBMrbPhXNQonx5Sho04QlKBcwpHcF+YiQJmXBJwg6ePL/eziHAT+PJV
	 dUCR2nrxgEhVH5/EFikSfukAVztTRksGd6fxy6NkxT0+m5kiq4RgfzCXguaSQNP6O6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=Z61EwFbH;
	arc=none smtp.remote-ip=95.215.58.113
Received: from mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A346606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 17:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A346606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=Z61EwFbH
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ebDlV1WMLQ3IXJpqSz34w2+HknPGlI6cM+Ccy79TgPM=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797097163; v=1; x=1797701963;
 b=Z61EwFbHQGQzhMsWtl4DDotjhjf2+YB7KnFPJ4qVD62ZOn+fO41dbLqfz3kxYci/do5SBC2C
 PYv3obvaWKxA0l54vgsFcsdjhRIWimqKrr0uGggpJJnwNHNAzp4PKw3sEqae9W2Ij1AYRZnj53U
 +zKRg5bIw7qnXfafmJtzkEjKV8Y7r+xS4SEHOJaTjKmOtk1OBcB24llh4hw++Mb5r5RK669KxWA
 lL+R2Aeq9pXzil7jYkGXREhCxhQLJ4t/vF+Uq+2QuZTW86b8ydrAOeULtehRQAEhYdo6toi+bkx
 R8pcOTfXim4hDTfXNhl9XlgNv9iYK1O5G7KCE/fv8yjuw==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8cd0ee8095d7d528;
	Sat, 12 Dec 2026 17:39:23 +0000
X-Mizu-Trace-ID: 8cd0ee8095d7d528
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 18:39:10 +0100
Message-Id: <DNIXRTR4BDSR.344V9OALZJE4H@cknow-tech.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <kernel@collabora.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Sebastian Reichel" <sebastian.reichel@collabora.com>, "Heiko Stuebner"
 <heiko@sntech.de>, "Andi Shyti" <andi.shyti@kernel.org>, "Wolfram Sang"
 <wsa@kernel.org>, "Jensen Huang" <jensenhuang@friendlyarm.com>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>

On Fri Nov 27, 2026 at 1:33 PM CET, Sebastian Reichel wrote:
> On the RK3576 Sige5 during shutdown the following trace appears on
> kernels with multi-core support and lockdep enabled:
>
> [  167.961946] WARNING: kernel/irq_work.c:296 at irq_work_sync
> ...
> [  167.963902] Hardware name: ArmSoM Sige5 (DT)
> ...
> [  167.972228] Call trace:
> [  167.972445]  irq_work_sync+0xe8/0xf8 (P)
> [  167.972796]  disable_irq+0x44/0x60
> [  167.973101]  rk3x_i2c_xfer_common.isra.0+0x254/0x708
> [  167.973544]  rk3x_i2c_xfer_polling+0x20/0xa0
> [  167.973925]  __i2c_transfer+0x180/0x9d8
> [  167.974269]  i2c_transfer+0xc4/0x180
> [  167.974589]  regmap_i2c_read+0x64/0xc0
> [  167.974924]  _regmap_raw_read+0x120/0x468
> [  167.975283]  _regmap_bus_read+0x4c/0xa8
> [  167.975626]  _regmap_read+0x6c/0x260
> [  167.975945]  _regmap_update_bits+0x104/0x160
> [  167.976325]  regmap_update_bits_base+0x5c/0x90
> [  167.976720]  rk808_power_off+0x70/0x110
> ...
>
> Avoid waiting for a handler from another CPU to finish to fix the
> problem. At shutdown time this won't happen as the other CPUs are
> already stopped. Apart from that disable_irq_nosync() still prevents new
> invocations of the handler, which is what avoids the spinlock recursion.
> A handler already running on another CPU is serialized against the poll
> loop via i2c->lock.
>
> Cc: stable@vger.kernel.org
> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll=
")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

In an entirely different context (I think) I tested this patch:
https://lore.kernel.org/linux-rockchip/DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-tec=
h.com/

So this patch seems to fix a poweroff issue I had on 7.4 on my NanoPi-R5S,
so feel free to include:

Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPi-R5S

Cheers,
  Diederik

> ---
>  drivers/i2c/busses/i2c-rk3x.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.=
c
> index 9ec3beced9f9..a07c60ab07b4 100644
> --- a/drivers/i2c/busses/i2c-rk3x.c
> +++ b/drivers/i2c/busses/i2c-rk3x.c
> @@ -1096,7 +1096,7 @@ static int rk3x_i2c_xfer_common(struct i2c_adapter =
*adap,
>  			time_left =3D wait_event_timeout(i2c->wait, !i2c->busy,
>  						       msecs_to_jiffies(WAIT_TIMEOUT));
>  		} else {
> -			disable_irq(i2c->irq);
> +			disable_irq_nosync(i2c->irq);
>  			rk3x_i2c_start(i2c);
> =20
>  			time_left =3D rk3x_i2c_wait_xfer_poll(i2c);
>
> ---
> base-commit: eeb63983deb23d68ddc47e5d1944a7d64acdaf22
> change-id: 20261127-rk3x-atomic-transfer-fix-23f2d43c38b6
>
> Best regards,
> -- =20
> Sebastian Reichel <sebastian.reichel@collabora.com>
