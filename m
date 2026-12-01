Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141278;
	b=IjOIS/+0dn8HUMhXl6LMiS2yrlnMmZyDMWN349XMaV5r/mQWYaujw9aMFV4yS+D/s3+J
	 OgVF2pi/6+53ZpFBH87teL2Oic6u6B1YcelImNB6cQXjYeIt5kBe7X4RkbrifUf17vwqK
	 CU/J5PuVTBQ7kY4g64j/+tUzcttRCLjvq69bUE7U9z1ChOO/lCkxzIZsbK4FcJiPyo/uz
	 v5GKxTnAcWxDWMo0At3cosZYdw3y3kr2vaLu1aYQQ7eidHXuenAbJuP4tYMTroF+YFIvf
	 CfJJEmg7MV4hQNn+SVwmI8ZuoxAaF2VXm1glrptOxF/kXHihFbB5nBuZj3/L52++v0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
	b=G8ipIKKTtOLauDbv5fJqCGJSfvIYgSeeHUfUF+oUsVPlryIV5XcB+14NkDeCf4BeIKfq
	 tI9/537RErMtzSremsVc8x0nkyk12qb0DDqRsm98TFB1FSuJngYToR2wJcNafqhrIz8Rr
	 fpRr3W0nT2fXk8U5uniMFNovdjAMmYNrZT/A8v1gOkI2XXQ4HO39ZMJwemMxCmVoqD9qs
	 WdkFu3cXTDaECjXaL40ybjTCd93xGNIRhLdyZeWrczx7avrHdny8AC2UJBbUcc8tTxttY
	 wXnbvtGsEByzkGedrAsLw0v+1SDbTdrwsCoObu2xgnSyNQSpH5NUiQ7J7rjb9szjW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nROegbHa;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA786606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA786606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nROegbHa
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso106624695e9.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141276; x=1796746076; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=nROegbHaPVrDi3XikG8EAqtFbku/hbs2eEV2nM4ggKcutZV251yJXtfhWZoAmJ3o2G
         ieBP3hdwS9rgozgRrqJe6ABfhkZtEJlsD6R81bpJlN1sVibVJ9flK4N6LwQcNWajx/+O
         aWc2oTJ7NLqeQRQnpXP/1Lvpvbnj+tGRCVzViV/Ucoo/svQ1ihCSkqiAjJGMn35AQBig
         bkD1DBkhPjOo713EJU2Ith6hf070JUcmR38BINErlOQIpQ3UluYGrJYySrb1ei52jYIr
         HkJu1I3OWZN+IhgDa9IhOSyaxQ4aZIWwJr2qO+X5zc45TojjSODZyHVsC58OXrRrJwZG
         +SiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141276; x=1796746076;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=o4OkjmHCLFztG0uJazcF0MltGWUxSBJnZAa2gQLVP8/L9+LgmSSJ4iOkATr+u8OXQf
         JsGjeIx+K86KSN8BWkTqpap6NqduxV2jyVOlIgQMPJZAi/19dwADd/CWoFBpozced4RJ
         hE85huCNuTS0i1vdIEsZD/uxwrnbVpEGfKtxDLX+GYf60czZmlrD+zepfZawHz470Alz
         9SbNIxb9zulUvxtZ5MQSDEXww7KBJEAg5CW1JU3L0nvdzwkDIpiqmLrGzQ7QU//jgH/6
         +HuU5yH/93X6iyt78DHP2ekFwzYcJ8Rh7QJsnR44nls2MhXuE0QW3srXsefYYx3Vm8AS
         Eaeg==
X-Forwarded-Encrypted: i=1; AL+hErFLpkP3GYpvWGHgpt2sZb3FNv8bMSkbgjc8KFAKV6gcDNAaTfMZgFJ0vL2jTzs1INYQoqIN90E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OYRl+45nBuHFSjwSih5XMJ7fISPG1IEVQZnmjq9olnPJbZEYn
	BAjd6NijdjvqcBRJy2Ytkk5jiS4hB9KJkPA6Plzrs43vPMkREFtwF34x
X-Gm-Gg: AZFdTZf3JX4URBz4btvCeJ4MEBv0IeHV7HJ38xnSRRJGkTGiNsgLVGpVJj7FvOU7ZRj
	9VamFIdi8bR2zjdAjuyJP7yeUWDpCJP7NjNZYRWWDf9d6AewmptiEhsBBf4ZIXYR5zvx6P2719T
	hSKX1hsUo9eM+Hl3AGqLFFJLLsOnb51SYYjsGCs9bowEB9TFULmee+eX7Z0drvBBYf+XNNsTAaS
	C5FSEA8DY2w8Gy7uK/06pvvau0O1IpCkltUat3lCEAZljNf1ZMP4CtyTg1vtivjutJ7Vn22iY5G
	SoReLmPnyvVK6/HDDWNh3oCGT+mUkuDMA5j/FBI49PVfgDsesduCeOxJqofuPX+ovT0tJD90tvI
	Pczc14OdV8mu3KV0X7Xfge3kqNAn3Lf5MSiHvi1AmCU+0XrWFYqLwLb+34WZ47Uv6/Y7ArsZHG8
	r3KntDPbQjXe7xwc/LMT7cvWWhl6f6XbKsS4Ho4tUVJIiemREuUWPjlKSr8DPe+l1fhUnLlYmLK
	LAmbpucXB94rYz2sOQtnoAQnFNjxaQFdEqF+yudyEetdZGDfWwdEECJf1wJwxcV5MUTNuioOKo2
	IwRLx/8zjG5Q0qSZHGAER1loUHn48rUKpTPTBol9EPNQ5a+Zf3pJyuyq/8OOO2zmBWIP1l9MKYi
	YdIX1xL7e4b5HsBBA+mDQkO3vfTEUnPR6QgTlQo++yp7Q4r4usALYskFxiAsgyc4e+Wwga/xq9W
	ZmZUbbk3CsJJVQyuKqoEZL8oOH4PIAN9HA1yp+ycpo40VIZzsnqY/VzTUotWXbu8VJqSuFBAXap
	wP31sCyWP1Sf8VlbQz4xuq4/bXhbQCgzuYmgWzbIZdyenVbbzj2A1sB5+R8TeHG
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bba3e35821mr317243445e9.8.1796141275814;
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1038567735e9.8.2026.12.01.08.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Tue, 01 Dec 2026 17:07:54 +0100
Message-ID: <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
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

Dne torek, 1. december 2026 ob 16:26:56 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar via B4 Relay napisal(a):
> Cedrus sets up each slice with its bit reader in device_run(), with
> req_queue_mutex held when called from the request queue ioctl:
>=20
> - patch 1: the H.264 bit skip can wait forever, hanging every close();
> - patches 2-3: userspace bit offsets past the slice can lock up the SoC;
> - patches 4-5: H.265 and VP8 ignore bit reader timeouts. Patch 4 is
>   Dmitry Osipenko's 2022 v1 [1], rebased.
>=20
> Tested on an Orange Pi Zero 2 (H616), 7.3 based kernel, with the bit
> reader stalled by holding the VE's IOMMU masters in reset. Before: the
> H.264 skip spun until a VE reset, H.265 offsets past the slice locked
> up the board in 2 of 3 tries, VP8 decoded until the watchdog. After:
> -EINVAL or one -ETIMEDOUT within 30 ms, no lockup in 9 tries, and 42
> conformance decodes run afterwards match the control. On this base:
> build only.
>=20
> Developed with Claude (Anthropic) as a coding assistant; I reviewed and
> tested it.

Which part of stop sending patch series you didn't understand?

Nothing of this will land in v7.4.

Jernej

>=20
> [1] https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@c=
ollabora.com/
>=20
> ---
> Arun Iyengar (5):
>       media: staging: cedrus: h264: bound the wait for the bit skip
>       media: staging: cedrus: h264: reject a slice header larger than the=
 slice
>       media: staging: cedrus: h265: reject a slice data offset past the s=
lice
>       media: staging: cedrus: h265: fail the job when the bit reader time=
s out
>       media: staging: cedrus: vp8: fail the job on a bit reader timeout
>=20
>  drivers/staging/media/sunxi/cedrus/cedrus_h264.c |  31 +++--
>  drivers/staging/media/sunxi/cedrus/cedrus_h265.c |  40 ++++--
>  drivers/staging/media/sunxi/cedrus/cedrus_vp8.c  | 159 +++++++++++++----=
=2D-----
>  3 files changed, 143 insertions(+), 87 deletions(-)
> ---
> base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
> change-id: 20261128-b4-cedrus-bitreader-49a8ddfb794e
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




