Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797505742;
	b=joKfeZmlzfRFfN3BMbM3gjI2213t0IoP/kdyIPMIT0mAWg8D+LQ+feI3+C5qjqda7j+a
	 AvRn+Va3EvZs7It+zbI+q8zA7tH8Meezv0IgR4RGV1vlO+PXEoWt4N2hENQY81tzk/+sD
	 OkCpOfw/VkQSLAe6Cskoou9G5dqNdQIsEOcnwkgVklM5CsvCPkfUJKVwC1NOpHodYqOHR
	 lWm2/9+mpXuwwAItlf/UyWZo6v4t1GjxtePxe1Njpp/XhuvdDdZtNwIdo2uks8JnSI9hI
	 jriBUM9k0G4rR/gnqPG9AhCAD8L0v7mYQS7WxlO2LrdD302p9pXTm2nqG+4BRRAgZ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
	b=h2m8cGj6u+mHWNU5hzYO1FakprPMih+0NLsfxrlpKQsUPZtWWGfoisTtbO5QKz8m4yCi
	 03VRS9LTbabSKxlATdT+blXAtrBcGrg4ypDtoIXE/25IigKxfrgqHakbmFM06VWwwMn93
	 4Ou2FnKNi2q3dEj/hTr6MhlZK4CViMf3XeK/ipIul5XCsP+5XqmRAQKphn881D+BG51cE
	 WOvGA56+GATxTCwpP2jrdNngWBUFSMKFp+dGlpRco1GiPPwaadSOinI8bQbyMY8IGA8s2
	 TXP2ntq+N8qrVBA53UmSPRyNMYCJToLj5ubURn+0ra3jXxtSvh6LZpf5AgdZq4iB+qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=I385RlBq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8A1606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=I385RlBq
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-7255d0d41ccso352150eaf.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505741; cv=none;
        d=google.com; s=arc-20260327;
        b=O/6Tvm8Ngfh0DE85P+pFd7ww5NUBLxLOS7Vr7k0OuqoPDIYfd3qqwMMb783ieUs81j
         HIfeMgmOeiwIuvhkSh6Td7Xf/liVjtaOSOrI2CtTz/ALgrrCSpn2UuM5qBWMxupWzBlp
         g0ygfoDoIrWmImH6XEBj5aJT7I09FMMXdtI2+rqcICcpvX1FN9+qXRWcchecggf5YnmY
         o+nHC7JRsvlrGSJxSF9Ax0woRongEUg63ClNhPaQWst18DfPurxodloHzFSiMqirdrsK
         1ec+RJtZzq5Kf6en4KdneKWQoS0qIS8sf69AwWtssUdTi1pX3z/kSmhO2JEfYthi5oEY
         eO3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        fh=lBy9Yv1fTt0adQHHTmZGTUbMHKfuw94qR2nuAW88Vmg=;
        b=ck7vxNgxr1iwTaqA9MDqcvRZbY3hDXAofgVikgfmhsZqanHSVKoqYYptfyZV5oT9Iv
         sKqRRFC4Mci7ALX86VvlgPlLfw4s/BmFsx8D/3z13ob0TTOn0S8RMfXq8+bwnfH+8J4F
         CMXeN9EzbRtofwqXUpQZU5rUiqvF3UjdyJAr+PpnFBBWW+D7H9G7nREQBpsQrMax5Wx6
         75W/xedCrqL0IFxvuqnT0F+HIuqd5dTi8yqVdwmCb7hPUqP4nQGnueDmnjkEkzarWEDR
         hBecPzQoPbLEeoSj+Gpsh6sVsnGTVXjTY41ojt6cQcI+SkDrnZ8sthJ6CDwxKyJqNVUe
         GOYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797505741; x=1798110541; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        b=I385RlBqR/Trgp7twqYgzLBM1z9dXrdrv64GMhX/FFniHJ2wIApTVaREY9yyT5e3e3
         vsUsLcnzcEvCjlWZsNdfA2hTqjJTQfRVoXSmEUzhS/Ov58bbzfTmHGA5fAVAtUM3rRKE
         Z+gznUEVHEKPWJLqMBIDlPZmi0+awiR4BXafcYE1AIBR5yPHBVutOc6B87cFwVhTZE2M
         bDQUjV8nWOxALQtFPDlbYnTr3AIlfFz6oUoebJdjweCndE8MkOTicWMkRpSX7Jd6cAk4
         XxVLoifA4Skh54lA0MlpcTEJCTAHUYeK418b/4y1awQ6Zhu6s89VNSxItVpDXlJsg4TK
         PrNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505741; x=1798110541;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        b=Z5y6xdOMt11WjTE5IuajWJ9KX9dO3qzqcE6bkl42+rjnxgN+wZyIf/IqVV5QIIo6y5
         68wsir3ShYK8/3PY8gz+esEfxOsZ4KnM0G1HmDxdPgSkb4+RIMN3zQ4EF0qsET5cbCQg
         9xwT/s+y+pffXL/VA0NCK2LKPmW2HJbFpJBARzRW3rwjdUBZt9XRdE27s5H4DcjUpLNS
         nkNBE45BDWRQmFI4zgaWmY/YdqXYJlsxCEPzQVjkAEe9jfhmukZv+UR4m5PePiqUuVAg
         4H7NlTSLxntIUP2UTuzdM7L2w4F+5lTNtOf8jgWcpeXuHDMC/icCX9JNt9AqPUj0jQ2X
         NdWA==
X-Forwarded-Encrypted: i=1; AL+hErGn3Oi8gmkUD4AhDmjGmWwSxyfS1lYPeo/eOW+kgsQHinWlximDS9VYA1DMXQI5oz7HZWyPq1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFChwCl6yQAA40KxFsOQNI7xyKZ2pMAr3lhP7pt8PJJlfzqYSh8
	2zuwDaDv9wFKPic+AwHtlMVI0axfRmL12aXQvDyF0QRrUltkqGKaO53/vJ/+0C0RtlVcK7u42fd
	z2MJ4KYDT3kDTzyIRPrNi9A4kltEiNOT13cxWCnd02oHDCFA5uBnY
X-Gm-Gg: AZFdTZdD1hpHYQWNtnunh8XkbCUx4cNDOiyBBn1EbjtAe7oJr3gkDoQB/2YrFy/Y49D
	IXpmHfrvDcqWjJKBeeBlOdLbKHlDoUQEiU40KCsHqFBb3fazRMTGqUkr+HtHJHEPcjoUToiswND
	RL7ZT+EjBrNQFx/4/YdtkOZgSy6ADmHdwH9wQrsTmO/M/41Edwd1OVfB/UX3nNB8WgvMeK440EL
	TMc5RNLygpWhWUzM24ZgXWbm/UtXand82N6t9F3O2qIbiEPBaGuOCiKFS6ZrKsaYtqH5/e3h4Om
	+z3PZPdh5rqBwYgjgu1QF4pU+qQL9qxNsJPmWNPZmHQvzjBs/Cqr+0nqB5r/L/lj5vOjEqAIOKR
	mAGbQfoXvpZC5Nw2V8eQUUOihdpwb4F9K5q3wCS3LEZKUm6KiQhKBiFhUQCEBvjasl1tCoLVSrQ
	9XtRHJLr1BHjTFEnexQujVZW6QcZBhof+5W0Jmt+Gy8kmry1ZFaLozIQIe3xUp5N4xzh3DhqWSe
	Q==
X-Received: by 2002:a05:6820:c5d4:20b0:71d:fd5d:2a6b with SMTP id
 006d021491bc7-725e1d8ff95mr601990eaf.72.1797505740610; Thu, 17 Dec 2026
 03:09:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
In-Reply-To: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 11:08:44 +0000
X-Gm-Features: Aa3M54okxQZQm6wSdkO9Rwo_9dCWA1ms0UNu4w0TvUdCcTgQ9pZZYiSRFOM3rnU
Message-ID: <CAPY8ntBRbxbGEZiyF53tF2dQ329yw6P=Bp_ri_Pbq5Z+M7ET_g@mail.gmail.com>
Subject: Re: [PATCH] media: raspberrypi: cfe: Fix the compression control
 register value
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Naushir Patuck <naush@raspberrypi.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Alen Karnil <alen.karnil@ideasonboard.com>, 
	linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 10:06, Tomi Valkeinen
<tomi.valkeinen@ideasonboard.com> wrote:
>
> Capturing compressed frames from the CSI nodes (i.e. not via FE) does
> not work, and the frames are received uncompressed.
>
> The issue is in csi2_set_compression(), where the driver writes to the
> register with the aid of set_field(), but has the value and mask
> parameters swapped.
>
> Pass the arguments in the right order.
>
> Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

Reviewed-by: Dave Stevenson <dave.stevenson@raspberrypi.com>

> ---
>  drivers/media/platform/raspberrypi/rp1-cfe/csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> index 66d0dde6d840..9138a5769fb9 100644
> --- a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> +++ b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> @@ -304,9 +304,9 @@ void csi2_set_compression(struct csi2_device *csi2, unsigned int channel,
>  {
>         u32 compression = 0;
>
> -       set_field(&compression, CSI2_CH_COMP_CTRL_OFFSET_MASK, offset);
> -       set_field(&compression, CSI2_CH_COMP_CTRL_SHIFT_MASK, shift);
> -       set_field(&compression, CSI2_CH_COMP_CTRL_MODE_MASK, mode);
> +       set_field(&compression, offset, CSI2_CH_COMP_CTRL_OFFSET_MASK);
> +       set_field(&compression, shift, CSI2_CH_COMP_CTRL_SHIFT_MASK);
> +       set_field(&compression, mode, CSI2_CH_COMP_CTRL_MODE_MASK);
>         csi2_reg_write(csi2, CSI2_CH_COMP_CTRL(channel), compression);
>  }
>
>
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261210-rpi-cfe-fix-comp-5ea40ad362c3
>
> Best regards,
> --
> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
>
