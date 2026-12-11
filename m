Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006495;
	b=rVM6+2orNMQLD08EGhkiuKhrfrU4jUIku5XSawTHQXa7+BhLUu+bCdK3Ye2ei+HSiF1B
	 XKI10ktxQu2B+QlRUgGxoSCjPCZqTS6N811/9uEZzEhsPSQ4A4xECTsXFe3cz175rjzFF
	 sQrhdh9xJWPpFzIfnYhv3+3OGP4+ptVVhPU9nn7xFl1nC63xI6DM+dAmYpj5h6jaPASFd
	 yjaCmLF7Q7VNKk8YzPtfE9D/32inHbbgrj4nn0zDs7tBx5+5FXkCvSeWSGXY37xzCztcf
	 YZe77FNNcY0lT2yxTTJbBXSdMbheVJ181ltyQ24W0OPiYDCDRJDGnXLrCOL4D3zlczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
	b=EI24N7NS1HKcUq7LywqpNlqWYydfVgV1MngvgdzdBoP3p18ER/M2GyE6GwKlXM5E9nkX
	 n1d3a82SGoSGhqUULCgnQ298ynys3F+2bJ39gCdplgVU9gWNayIAk6Zq6PIlNoKJCNk+k
	 kxmm6TV97SmeZoVbrnjSes+MOvVHeP0qfWHC0/04UpuKki3e+wrzIqj+FszABa1nqpppS
	 AciyFTT7z4tMqSbAAz5OG+jLvwj4/L+N1BmzCx2MpzCFU6iOM0USFoTw6CxofMcUvD9Vl
	 LCzG07hY4L/+M0DyGJLrepVjs+t6ljY7O9k0G3pnNryTOlBKWdZiKo5doFi8DSbAV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+T3P395;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9471606A6AE
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9471606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+T3P395
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso801846f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006493; x=1797611293; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=a+T3P395lGm4XaxVwUOCIlWMGwaBqo8/rEVfKcJKrMzLL9WgbjLZRpFxir+i8qBEbm
         +SmexYdd9VmEEkFVHzcGRvFWhUihxNQgJ9Gje9l/NCy+hjokyOiyeXwspy1kCrRjqct1
         URt/zPnstZoGhrDi8qvabGieTLjny/Do/ubC+6rANijXNHiAHcibBVccTrFVQHN6n+OO
         3LBUqIxfUTyu9vqmySDnSowGYRwegK8gYTho8HG5BnyNGfgrOAN7RA57wI/TlsReCA2R
         QjpWfpEzL8NAjkzm2Kl1xM9m5ASjq0Ng761rao/2z9HDZz7ctj1pJ8K5URBEVi5BwbVh
         gc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006493; x=1797611293;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEv9FdQSlPWFPC7Y0LJClVZtaZvryfJ7nnUiOKpQqnk=;
        b=i+OgR47ZVecKJf32R11/ZnbqfKGYx+h6CUsuwjGiJv/IR73CERCriDCo0eccJB9WFG
         GzvYqSh4A2noxjy21hhLQ1oaQ/TVs02XOP9E3zHnnKvSW0zGLHCzEpcdQY36LlOmq0Vi
         SB1vZwrDDMI9nfODawcMf133+lETDzdugrzobZ/+pqHl0YQosbVDrPPKwaKbhPQVsTug
         TH4lnd/jV4mpRUoqqVcsKfUbuM7w53kfXNrGrN9HKjStMEXRIw54Ga8e8NAWke1XGpQ7
         +gRwkgctw4tV9s9E1sWaXXvEM/1MMRJQxKdUBLymeomJHYfB+1m8SHjlhiXcIaYJpcXQ
         O4oA==
X-Forwarded-Encrypted: i=1; AL+hErESvYEBl5VU6OCuJ8aWFGuE3BSAeoPjoXQukcb3TvAMcsCrbfQvWLedkoQxVex+RlvLtPRUPd8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CsYcNLnTqnWfh6bRYPYKEwNEkZpES6j/q0DS2iqmDT53z3mrR
	hVINa9WIugIzxKdmhiYwsk3/ESq/7OHAil9y1rTEDSvAv+ebDdw0T54n
X-Gm-Gg: AZFdTZfu1QeOfsGlCExSuoOdWYMqH+AUmoo8DYsmU3LbRve3EwWvmy9apzH1kYaqRWH
	GzAXa4wIRP37W4JArJKRs+0nOZTseo7A4F1nfdNF238COmsfLGq1feEGCweHPtO0SRDPsYa8UeK
	ifq8tGMRkTYcdSWyNDLQthldpQW1LpYKlrflxSEKtGv8Uzdw0l/6+O3a9H2E1YmlYcZPs/csAAE
	yDNBE1JPrBbf3a0Njbzw3ueU7PxJR53bIpPYfE9Wu3CPPeCn3rvWuyRVbiZyuAwED2nMjdEKn0k
	D7Gg28cT23u+AQ5ilibd4RqwG6l/nR6jCjimlV0DB7Gov0XumqLFB8K+s4HS8lll/uyTdIvKgui
	ExgXuDYoZDNvKp9D1K8IbjfSeTQi6Rk+g+ccobx6L41Uw6A21HNTFLn5ueKutm6RTnTFy9MUb+j
	7AzXbK1oiCVAfgTsK7llE1JMejMgK+8QbKxDCKyBVuYX55MRNPK4s75RACqcQQ9xY6TfpNdfi/+
	oZq8M2srwSuvRrAyZ5a3GdT0OG/Rar5X0gd2EGwnnjI/5FJ0hprHuDfNeay4ncpr7cUbd45Ceow
	KYQnKgenXFqg87VI08MOaaQ6XYigSHeaDWOsHx76N991K4jQJgtWKRVgA5xaPhqMvHiIz4CUgLB
	m+AbZiwS8HRfAA5jYPmB/ygTbnw9u8yF8S8zmrHF4KQ6yo0poFhm1aP/EFiLQQ6L2FAHFiuDi/c
	b2Szv1dnRxLw2cDj5jv9QQVhTsFro60+dBLh7aydzWVG6t5gtybUJ7STAC6Fm8PU12oPYa8VPo6
	ci9aHsn5pCKUhXzoOiFc7ZG8692zn4K97ZlERBY2FsPf8+623tabMoZZ+KzCSECMTc=
X-Received: by 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr52678315e9.31.1797006492902;
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm59064245e9.0.2026.12.11.08.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:12 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: linux-media@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 Re: [PATCH] media: sun8i-di: init m2m device before video_register_device
Date: Fri, 11 Dec 2026 17:28:11 +0100
Message-ID: <ZzWL7WF8R2iWpJ2Wo_r_Aw@gmail.com>
In-Reply-To: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093503.607056-1-yuanfuxie@stu.pku.edu.cn>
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

Dne petek, 11. december 2026 ob 10:34:58 Srednjeevropski standardni =C4=8Da=
s je Yuanfu Xie napisal(a):
> deinterlace_probe() registers the video device with
> video_register_device() before calling v4l2_m2m_init().  The character
> device is created inside video_register_device(), so /dev/videoN is
> openable while dev->m2m_dev is still NULL.
>=20
> deinterlace_open() stores that NULL pointer in the m2m context, and the
> matching close() goes through v4l2_m2m_ctx_release() into
> v4l2_m2m_cancel_job(), which takes m2m_dev->job_spinlock without a NULL
> check.  A plain open() and close() issued while the probe is between
> the two calls therefore dereferences the NULL m2m device.
>=20
> Move v4l2_m2m_init() ahead of video_register_device() and release the
> m2m device if the video device registration fails.
>=20
> The crash seen when the device is opened and closed during the window:
>=20
>  Oops: general protection fault, probably for non-canonical address
>  0xdffffc0000000046: 0000 [#1] SMP KASAN NOPTI
>  KASAN: null-ptr-deref in range [0x0000000000000230-0x0000000000000237]
>  RIP: 0010:kasan_byte_accessible+0x15/0x30
>  Call Trace:
>   <TASK>
>   v4l2_m2m_cancel_job+0x9c/0x320 [v4l2_mem2mem]
>   v4l2_m2m_ctx_release+0x12/0x30 [v4l2_mem2mem]
>   deinterlace_release+0x78/0xa0 [sun8i_di]
>   v4l2_release+0x130/0x1b0
>   __fput+0x1f6/0x4b0
>   __x64_sys_close+0x55/0x90
>   </TASK>
>=20
> Fixes: a4260ea49547 ("media: sun4i: Add H3 deinterlace driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../media/platform/sunxi/sun8i-di/sun8i-di.c  | 21 +++++++++----------
>  1 file changed, 10 insertions(+), 11 deletions(-)
>=20
> Tested on the 7.4.0-rc6 kernel 292ac9b693fa (KASAN, lockdep) with QEMU and
> the unmodified driver built from the same tree.  A kprobe widened the
> return of __video_register_device() by one second, and a plain open()
> and close() of the appearing /dev/video0 was issued from the other CPU.
> Before the patch, 3/3 runs hit a general protection fault / KASAN
> null-ptr-deref in v4l2_m2m_cancel_job, reached from
> deinterlace_release(); with the patch, the same open() and close()
> succeeded and no splat was reported (1/1).  The patch applies to
> v7.4-rc6 (292ac9b693fa) and checkpatch --strict is clean; W=3D1 and
> default builds add no new warnings.
>=20
> diff --git a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c b/drivers/m=
edia/platform/sunxi/sun8i-di/sun8i-di.c
> index e00be61ba324..b4e09f1d71a8 100644
> --- a/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> +++ b/drivers/media/platform/sunxi/sun8i-di/sun8i-di.c
> @@ -868,9 +868,19 @@ static int deinterlace_probe(struct platform_device =
*pdev)
>  		 deinterlace_video_device.name);
>  	video_set_drvdata(vfd, dev);
> =20
> +	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> +	if (IS_ERR(dev->m2m_dev)) {
> +		v4l2_err(&dev->v4l2_dev,
> +			 "Failed to initialize V4L2 M2M device\n");
> +		ret =3D PTR_ERR(dev->m2m_dev);
> +
> +		goto err_v4l2;
> +	}
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
> +		v4l2_m2m_release(dev->m2m_dev);
> =20
>  		goto err_v4l2;
>  	}
> @@ -878,23 +888,12 @@ static int deinterlace_probe(struct platform_device=
 *pdev)
>  	v4l2_info(&dev->v4l2_dev,
>  		  "Device registered as /dev/video%d\n", vfd->num);
> =20
> -	dev->m2m_dev =3D v4l2_m2m_init(&deinterlace_m2m_ops);
> -	if (IS_ERR(dev->m2m_dev)) {
> -		v4l2_err(&dev->v4l2_dev,
> -			 "Failed to initialize V4L2 M2M device\n");
> -		ret =3D PTR_ERR(dev->m2m_dev);
> -
> -		goto err_video;
> -	}
> -
>  	platform_set_drvdata(pdev, dev);
> =20
>  	pm_runtime_enable(dev->dev);
> =20
>  	return 0;
> =20
> -err_video:
> -	video_unregister_device(&dev->vfd);
>  err_v4l2:
>  	v4l2_device_unregister(&dev->v4l2_dev);
> =20
>=20




