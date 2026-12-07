Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631512;
	b=wvNNrNpu89DhxM69l3lhbFclVLnuk4VFDxORq3rnBt6j6rbowrYDu1xh/UyAhrCxehDp
	 pDnsmHjMHwSErUYakRVYFg+4/0IHvzvHZjpth2sZnVeG/aV6Pa+K9Uneb4PMpNnXsvBm1
	 FQCBYqZ1Vh4O2CoyCk5WClB2Z9wq/yGU7jdMjsVC+2whDkz1+UncBZC/3i/b8nWJZ0YQL
	 fr4CgNini3sbM13IYVRjCzz9XiWyKRsi2qlDW7EnkRyUPMVAXnedvgrSQys8U9q4kQX8V
	 o97ebkAArZDqtC5B9OpkAarNxdZ/3lmBFlSVaQpFUP5IN5RCDbeygTeeLA2Z+yGmxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631512;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=YvdCqsFrGskuQyMkzjVS2RtngdFKE0TyKb5PfMmntDE=;
	b=5ZjJkpIAxMgsZAgSebmvXT9A1/mNeZYeDCfgtFC9keiyNduzl5YpRRB/HbtkckqMmOxH
	 x+8aglN+zpCfiunpbTRWhOcY9CaQHlBiavqQtxZvoBk31gXjWLEUpMlC9ld3ZGbP9J6ld
	 MBYU5TNkFbT/KPK6OXizB9A7hea2nQ4k+s3B9WcokzVm68SFfYMbQ4y0qVaw1iDR/MQfJ
	 fG15ImaO2KfzIRA7/OmZSFzSOdEnEXY9usv9etM9vScZBWl7stO4LP70pStSNd0ZaVF6N
	 NpzsXBlvSQq86DC3E5O1at6P1lR3tFUp52z4/+B6WEFhEjDaE2jF+dmIBuusHgisuHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Si8Ev/ln";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93364606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93364606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Si8Ev/ln
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 726324E403A0;
	Mon,  7 Dec 2026 08:18:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3FFBF602E2;
	Mon,  7 Dec 2026 08:18:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0003111EA041C;
	Mon, 07 Dec 2026 09:18:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796631503; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YvdCqsFrGskuQyMkzjVS2RtngdFKE0TyKb5PfMmntDE=;
	b=Si8Ev/ln+MLomJ0JCrlX4t4JsZ+3cf7zq6WdzK97nwmIjJTb/WPyZZnh2+NpNELsQvujwL
	Bn74TYsfwwvpmg9weJwBO+TLiqhTPVtSK5+DdDdOnHIRSLidVegLrMcqxXwfAX+25/BTlA
	lZHAwfcNpCe2oLrA/WA6cgf21LVo/OMoHhvUkrypbZMh8vg915UOALdsl+5IQ+NnLJyOts
	S4K8ShlaxCUUo+Al/2lbe/SRL/uFqAX0XXMk3w0JseqOpgFyuFZKlvfRN4c1UK1krjO1Qo
	gqwZrIH4NHyeMeleHv5WJKsFMFK45iUVmQJwMv/0kIcXakRbLTfdsYu2IsigQw==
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
Date: Mon, 07 Dec 2026 09:18:18 +0100
Message-Id: <DNECPODF06JB.265KUUNX998V@bootlin.com>
Subject: Re: [PATCH] input: misc: max7360-rotary: reject zero steps to avoid
 divide by zero
Cc: <linux-input@vger.kernel.org>, <stable@vger.kernel.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Shirong Zhao" <shxzhaosr@163.com>, "Dmitry Torokhov"
 <dmitry.torokhov@gmail.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261205112916.18-1-shxzhaosr@163.com>
In-Reply-To: <20261205112916.18-1-shxzhaosr@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat Dec 5, 2026 at 12:29 PM CET, Shirong Zhao wrote:
> max7360_rotary->steps is only defaulted when reading the device-tree
> property "rotary-encoder,steps" fails.  An explicit DT value of 0 makes
> the read succeed while leaving steps 0, and the event handler then does
>
> 	pos +=3D steps % maxval;            // maxval =3D=3D steps =3D=3D 0
> 	pos =3D (pos + maxval) % maxval;
>
> i.e. a modulo by zero.  Treat a zero result like a failed read and fall
> back to the default.
>
> Fixes: 229c15e9a69c ("input: misc: Add support for MAX7360 rotary")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>  drivers/input/misc/max7360-rotary.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/input/misc/max7360-rotary.c b/drivers/input/misc/max=
7360-rotary.c
> index d262931..ad7416c 100644
> --- a/drivers/input/misc/max7360-rotary.c
> +++ b/drivers/input/misc/max7360-rotary.c
> @@ -127,7 +127,7 @@ static int max7360_rotary_probe(struct platform_devic=
e *pdev)
> =20
>  	error =3D device_property_read_u32(dev->parent, "rotary-encoder,steps",
>  					 &max7360_rotary->steps);
> -	if (error)
> +	if (error || !max7360_rotary->steps)
>  		max7360_rotary->steps =3D MAX7360_ROTARY_DEFAULT_STEPS;
> =20
>  	device_property_read_u32(dev->parent, "rotary-debounce-delay-ms",

Hi Shirong,

Thanks for your patch, but honestly I'm a bit torn on how useful this
is. Yes, setting the steps value to 0 in the device tree leads to a
division by 0, but why would anybody do that?

Also, I'm not sure using the default value if somebody specifies a value
of 0 is the correct fix: this device tree node is broken and we might as
well stop the probe and return an error.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

