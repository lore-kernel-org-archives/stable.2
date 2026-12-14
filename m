Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277059;
	b=CqHR76uVI3JFujczKLRwDW0ONsK9vc4EbLsjKroLVEBmPVSVffZLQ6NrjkcOZVo2HFjZ
	 sclhCUJpY/oaNNORrZCJFdF1SOzb+r+nsL2DLLYgWbbGlkzfRvxhSkk7DXv2mPgxsIoAN
	 7zklrV1wAaSIQsfVXknaxGQbg4XmUp7S4pat+UhnG4idVs+H23NE22JtRwVgDJUthKV7j
	 +ERNsTbk7yFKy0dYbkPZde0/s6WW3JnPqtwW2D/8VpYAgHCNt2fXWOMdvylm5GaZHpG2z
	 yxvCd7V0Lz2y5c/ZI9L3ri3VVi57ThYbLpgIa7PeN5McGF0/OfKi8skat+TIm3+yb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277059;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=ecfEd10IhXL7j6j5pKjBLNPqp0WsvG6g3qsKDgNOcW8=;
	b=m264kRpOiIP0KEPOPvnlUsVV2bufmQXw0exDnlHa0do+8P6n6gwYDULJrEH+WR1NZUFJ
	 eL2LIrS2QrBbsTYBfPJa7yaA9BMFH74RICqV6pGh8+Q7vT55HL9DgvqfTirZ+5TqQm2Nz
	 0I3Qzu8GYzbM9+wbgY8eEs2UO9JbrK36bdcDSXMUJs/tJdDkSnEXFJDChylDVv25lwMmg
	 dzgKcEJoIFyamEf6sbUiyIAFpUFOW0AzBgl7RQ1M9oLZeljqR7yfTIXXxc/YK8H4/WCLA
	 5M4wPi7oTiJc8JRHefxGe9dIyhZDTaNVJqLK7+iUTsQZxass9lCOh31ghn43LUaTFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=FyyeYV1N;
	arc=none smtp.remote-ip=91.218.175.84
Received: from mta0.migadu.com (out-84.mta0.migadu.com [91.218.175.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C0606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=FyyeYV1N
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MGRH2hItojPFfBogn14gjyWc70pSUhaeMo8pBuLi4ZE=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797277055; v=1; x=1797881855;
 b=FyyeYV1N2saz8ynSlduKYU+gZ0cqkA97SPJBjJjK5Q9czivxxxaq2jo/FfpXNVQgD+O2XPAG
 W8Sx7XBYeGs4T9QeaR4gLFMUvPU2e94snUZDgDlj7BYwxnC6hb8ftpXQSOCciPW82yqeREmd7kk
 JgcJaxZ/s/DbTUzuBywAE5VtqDRD441Ve/8nEVVwDWxbvUhmwkpPxheltnQLLRLYY5KFf4Pxlhs
 G7RL6FTMzqXgcRhMPsQRRaX4ATG59zZmKbd+pE/h+QlhHAT4ZBcVi7DznWVQZzlVIWRTQQG5QZh
 v0he2Dk0+968o7owz6Uf4O2Ouni6W1cLAzDuWrjA0U3zA==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ec08098184bcd29a;
	Mon, 14 Dec 2026 19:37:35 +0000
X-Mizu-Trace-ID: ec08098184bcd29a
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
Date: Mon, 14 Dec 2026 20:37:30 +0100
Message-Id: <DNKPJIU2W7IB.188WHHJWDJE88@cknow-tech.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <kernel@collabora.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Andi Shyti" <andi.shyti@kernel.org>, "Wolfram Sang" <wsa@kernel.org>,
 "Jensen Huang" <jensenhuang@friendlyarm.com>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com> <DNIXRTR4BDSR.344V9OALZJE4H@cknow-tech.com> <DNJ0G775RIOA.PP5RT6YN33XB@cknow-tech.com>
In-Reply-To: <DNJ0G775RIOA.PP5RT6YN33XB@cknow-tech.com>

On Sat Dec 12, 2026 at 8:45 PM CET, Diederik de Haas wrote:
> On Sat Dec 12, 2026 at 6:39 PM CET, Diederik de Haas wrote:
>> On Fri Nov 27, 2026 at 1:33 PM CET, Sebastian Reichel wrote:
>>> On the RK3576 Sige5 during shutdown the following trace appears on
>>> kernels with multi-core support and lockdep enabled:
>>>
>>> ...
>>>
>>> Cc: stable@vger.kernel.org
>>> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on po=
ll")
>>> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>>
>> In an entirely different context (I think) I tested this patch:
>> https://lore.kernel.org/linux-rockchip/DNIX5J7TLMLW.26H2DY7MLVKW7@cknow-=
tech.com/
>>
>> So this patch seems to fix a poweroff issue I had on 7.4 on my NanoPi-R5=
S,
>> so feel free to include:
>>
>> Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPi-R5S
>
> I just replied to my above linked mail: I did similar tests on NanoPC-T6 =
Plus
> and either reverting 128115b520c6 or applying this patch also resolved th=
e
> poweroff issue I had with my NanoPC-T6 Plus.
> So AFAIC, you can add that to the Tested-by device list.

I'm retracting my Tested-by tag for both devices.

I build a 7.4-rc7 kernel *with* this patch and poweroff does NOT power off
either my NanoPC-T6 Plus nor my NanoPi-R5S.
In the REGRESSION thread, I explicitly mentioned that I did NOT have UEFI
enabled on my NanoPi-R5S. On IRC I posted the following:

  On my NanoPi-R5S I see in dmesg ``efi: UEFI not found.`` and ``EFI servic=
es
  will not be available.``. But on my NanoPC-T6 Plus dmesg has these: ``efi=
:
  EFI v2.11 by Das U-Boot``, ``efi: RTPROP=3D0xecb99040 SMBIOS 3.0=3D0xedf6=
9000
  INITRD=3D0xecb6c040 RNG=3D0xecb6b040 MEMRESERVE=3D0xecb6a040``, ``Remappi=
ng and
  enabling EFI services.`` and ``efivars: Registered efivars operations``

But when I just tested that 7.4-rc7 kernel on my NanoPi-R5S, poweroff did
NOT work ... and now I do have EFI services enabled ?!?
I did NOT change my bootloader, so it's a mystery to me how this can happen=
.

In any case, this makes my testing unreliable and this patch alone is NOT
sufficient to fix the poweroff problem since commit 128115b520c6.=20

Sorry for the noise.

>>> ---
>>>  drivers/i2c/busses/i2c-rk3x.c | 2 +-
>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3=
x.c
>>> index 9ec3beced9f9..a07c60ab07b4 100644
>>> --- a/drivers/i2c/busses/i2c-rk3x.c
>>> +++ b/drivers/i2c/busses/i2c-rk3x.c
>>> @@ -1096,7 +1096,7 @@ static int rk3x_i2c_xfer_common(struct i2c_adapte=
r *adap,
>>>  			time_left =3D wait_event_timeout(i2c->wait, !i2c->busy,
>>>  						       msecs_to_jiffies(WAIT_TIMEOUT));
>>>  		} else {
>>> -			disable_irq(i2c->irq);
>>> +			disable_irq_nosync(i2c->irq);
>>>  			rk3x_i2c_start(i2c);
>>> =20
>>>  			time_left =3D rk3x_i2c_wait_xfer_poll(i2c);
>>>
>>> ---
>>> base-commit: eeb63983deb23d68ddc47e5d1944a7d64acdaf22
>>> change-id: 20261127-rk3x-atomic-transfer-fix-23f2d43c38b6
>>>
>>> Best regards,
>>> -- =20
>>> Sebastian Reichel <sebastian.reichel@collabora.com>


