Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084260;
	b=CEroYd3vzRbEv3ksJ0tfEW8VdJv28ncAC7DzGqvyLQa9DcUBl+2R70Dl0cWEj+W5BEjA
	 3I/9mqAFWsAtzUNtBsKalEZmjg1e2HwbUMG3DxufPdvm21qacXVdikl6hi47YncOCXlAR
	 o0pXzyGFQ3DcFVTJ55LwLmmS9TOBAJTuNYInhgpHpVFQLg03iAiIgiprHASk4jjcnG6q5
	 8Pg652GAIuhTcBbBS+OUZXFlU5/E69tz5m3YXIdKn/Ba03EipnpNpB3p5RT9jTe2EZ/dt
	 BfZAAz1V1g5/aUZpivqsLQh9/YGzUCvAXf2xFobAFjp3JLB8VdC50iRIjJ975rBLfBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084260;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=yMcZOz4dDSWevj5pX32VbFuqaKl4jEMA5p65C5Izqnk=;
	b=l3sSEWbLp9aEZPdoWs/aBaWm4HnUMJbJKpDYflQpTqAa+R1p9LCAkJXmySV2yYF2rda2
	 Gx0MAQ+biBQN5sON9EeqA+EBhhxx7CDI99Zjrzq1Ozmb3a7nqpCaqEeJ7J4vGsOrCq1Cw
	 S2uSlDhMu3Mf3Xx22FjQVlW1jbUrTePwp8JkE39m4Qz9oO+y2CW6fy4bnRTCZm2qExwqk
	 gDbCHNoJuPbai/xWNt6drqJiNlOCsibo6Y1AztMg8mTdgwEgk+++KA2dsukQaKEzkEv9N
	 wbOrawGSvx4vUjKplhb9LkZD2y9PXV0+mG0aNUG8CYXSGYzhTnrSBy4IEVrUJUkJxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyMJ+Ycv;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FE9606A31A;
	Sat, 12 Dec 2026 14:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=ZyMJ+Ycv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=yMcZOz4dDSWevj5pX32VbFuqaKl4jEMA5p65C5Izqnk=; b=ZyMJ+YcvyDi5ugvdJ/NxvQDl44
	VD5VSpkcttCDoy7rP68Jzj2zurs7jW9d/bKt2APIJmbLpF8lVG5v9Js7EB/91rqUYeEmUutYF21+s
	mFtHZ742M9XiyIVWhihFFwndPgdgIon0CQjOIlwlcc3vdMmXRilGObh56B8Y6Q+GyeXU6wpVQyIQ0
	mFyfPCOnPmWVJYcrqHk1JROYqPPHsSRAAxihTewLprPwLVzxyFBWX07LKKD+OTOVzAuCrWa/AxEhq
	+W1hEUFpU6gp6eJYHNNhrFELFOwRFnkMm5v4/9Xs6d/2v25Y52As2UVn+oKkOeh/zY73f8jnYDrAq
	v88MmLMA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>,
 Jensen Huang <jensenhuang@friendlyarm.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-i2c@vger.kernel.org, kernel@collabora.com, stable@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
Date: Sat, 12 Dec 2026 15:04:03 +0100
Message-ID: <aZYiAefEQvKtD_JOlM14bQ@sntech.de>
In-Reply-To:
 <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
References:
 <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi i2c maintainers,

Am Freitag, 27. November 2026, 13:33:05 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Sebastian Reichel:
> On the RK3576 Sige5 during shutdown the following trace appears on
> kernels with multi-core support and lockdep enabled:
>=20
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
>=20
> Avoid waiting for a handler from another CPU to finish to fix the
> problem. At shutdown time this won't happen as the other CPUs are
> already stopped. Apart from that disable_irq_nosync() still prevents new
> invocations of the handler, which is what avoids the spinlock recursion.
> A handler already running on another CPU is serialized against the poll
> loop via i2c->lock.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll=
")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

could we get this merged, please as it fixes a somewhat serious issue?
Especially as such a sleep might actually affect shuting down a device?


Thanks a lot
Heiko


