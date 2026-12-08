Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700611;
	b=eF4AA/+hd1r+w8S08gt+VAKWRXdskyKuMxVlhys2HVDwTGCjJ/9zKouKM1T/zSxqd4WB
	 6qdQvz6puAJQmHbvbhdGAg1+PTDRiqI6DIKUX8xBO1bHLcP7K4z+ZDjpL1/lb8UxLU0ZR
	 hLNZ4YWKL8jF4nnvPTd2L2vjxE7Prqgtisl8N9sqE9q/xr0ACZSq/H2QH9/dX3aIiw8Ki
	 rTn812QH9DWKS+R7iipAkJ/MoDowrz2/YGNbjDIIXX0UtjB9Du+zhuHayoq9I/4KwiYPT
	 NJrmqOKSyack7ZaI5a2FXZTvkAnwzfYL3iqj+6e4l6MYCwnIazcGnSK33BLBzYhsRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700611;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:References:
	 Content-Type:To:Message-Id:Cc:Subject:Mime-Version:In-Reply-To:
	 X-Lms-Return-Path:Content-Transfer-Encoding:Date;
	bh=FBl3//pzWyXdCKgWDfO0UENvI8rnXs61txzyns1RxJs=;
	b=XMVXvbE0CTaRZb7/3soz7s2u4os4Q20vVwqeDiCvwVOBrbn+EeoO0oV1JhTI3awm/PQ6
	 xjToBLryQoQ1M8lBHoKinDizt1zJbxkcMun5AgBVeFrOOEpnb1xUlWzSK9YYcXZKOqaWw
	 SItCsGaw42IyPLPeV/GUZKJ7Shd0EBMgcXRSmuLykAYKaLqVLHPejiR51XGkUSDtdhEnI
	 wIS3szIiKt0GYCg/h3Q/xa+J+KmpWbqhN5zbKfvPmE8kqDX35lK0E97hh8khI/n/f/h8S
	 FVeMJXmOukraSmiuZT+FbYNJnWZaGW7BWZoSLMqVBxVUEzQINk4rN2kc4Y8jRou2IaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B4B606A32D;
	Tue,  8 Dec 2026 03:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07628839|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0224452-0.000431395-0.977123;FP=12554799593666110581|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kIv56l2_1796700598;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kIv56l2_1796700598 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 11:29:59 +0800
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com> <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
	<axacgvjxg6M6vZZk@apocalypse>
Content-Type: text/plain; charset=UTF-8
To: "Andrea della Porta" <andrea.porta@suse.com>
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.2b100a3c.5808.40e5.92bc.07c7fd743b31@feishu.cn>
Cc: <linusw@kernel.org>, <florian.fainelli@broadcom.com>, 
	<bcm-kernel-feedback-list@broadcom.com>, <daniel@dragonzap.com>, 
	<iivanov@suse.de>, <andrea.porta@suse.com>, <phil@raspberrypi.com>, 
	<linux-gpio@vger.kernel.org>, <linux-rpi-kernel@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Subject: Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <axacgvjxg6M6vZZk@apocalypse>
X-Lms-Return-Path: <lba+16b1779b4+b7d56b+suse.com+wangxiaolei01@kaihong.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 11:29:55 +0800

Hi Andrea,
Thanks for the review,
> From: "Andrea della Porta"<andrea.porta@suse.com>
> Date:=C2=A0 Mon, Dec 7, 2026, 19:42
> Subject:=C2=A0 Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio=
 regmap
> To: "Xiaolei Wang"<wangxiaolei01@kaihong.com>
> Cc: <linusw@kernel.org>, <florian.fainelli@broadcom.com>, <bcm-kernel-fee=
dback-list@broadcom.com>, <daniel@dragonzap.com>, <iivanov@suse.de>, <andre=
a.porta@suse.com>, <phil@raspberrypi.com>, <linux-gpio@vger.kernel.org>, <l=
inux-rpi-kernel@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org=
>, <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
> Hi Xiaolei,
>=C2=A0
> On 09:07 Tue 01 Dec =C2=A0 =C2=A0 , Xiaolei Wang wrote:
> > The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
> > is called with the irq descriptor's raw spinlock held, and the driver
> > itself also disables preemption/interrupts while accessing the GPIO
> > registers. =C2=A0On PREEMPT_RT, however, the gpio regmap is created wit=
h the
> > default spinlock_t, which becomes a sleepable rt_spin_lock. =C2=A0Writi=
ng a
> > register field from that atomic context therefore attempts to sleep and
> > triggers a "sleeping function called from invalid context" BUG.
> >=C2=A0
> > This is reachable from ordinary userspace: requesting a GPIO line with
> > an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
> > so any application using edge-detected GPIO lines hits it on an RT
> > kernel.
> >=C2=A0
> > =C2=A0 Call trace:
> > =C2=A0 =C2=A0__might_resched
> > =C2=A0 =C2=A0rt_spin_lock
> > =C2=A0 =C2=A0regmap_lock_spinlock
> > =C2=A0 =C2=A0regmap_field_update_bits_base
> > =C2=A0 =C2=A0rp1_gpio_irq_set_type
> > =C2=A0 =C2=A0__irq_set_trigger
> > =C2=A0 =C2=A0__setup_irq
> > =C2=A0 =C2=A0request_threaded_irq
> > =C2=A0 =C2=A0edge_detector_setup
> > =C2=A0 =C2=A0linereq_create
> > =C2=A0 =C2=A0gpio_ioctl
> >=C2=A0
> > Make the gpio regmap use a raw spinlock so its lock matches the atomic
> > contexts the registers are accessed from.
> >=C2=A0
> > Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio supp=
ort")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> > ---
> > =C2=A0drivers/pinctrl/pinctrl-rp1.c | 1 +
> > =C2=A01 file changed, 1 insertion(+)
> >=C2=A0
> > diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp=
1.c
> > index dd0e85c2ca33..99566a25ecb4 100644
> > --- a/drivers/pinctrl/pinctrl-rp1.c
> > +++ b/drivers/pinctrl/pinctrl-rp1.c
> > @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpi=
o_regmap_cfg =3D {
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.rd_table =3D &rp1_gpio_reg_table,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.name =3D "rp1-gpio",
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0.max_register =3D 0xb11c,
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0.use_raw_spinlock =3D true,
>=C2=A0
> Shouldn't we use .use_raw_spinlock =3D true on rp1_pinctrl_rio_regmap_cfg=
 as well?
The rp1 gpio_chip declares .can_sleep =3D false, which promises gpiolib tha=
t
the .get()/.set() callbacks may be called from atomic context (hardirq).

I'll add .use_raw_spinlock =3D true to rp1_pinctrl_rio_regmap_cfg in v3.
Thanks
Xiaolei

>=C2=A0
> Regards,
> Andrea
>=C2=A0
> > =C2=A0};
> > =C2=A0
> > =C2=A0static const struct regmap_config rp1_pinctrl_rio_regmap_cfg =3D =
{
> > --=C2=A0
> > 2.34.1
> >
>=C2=A0
