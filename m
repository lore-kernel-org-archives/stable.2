Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404635;
	b=jGvXF0LYS+BCCttkYyC6zQoTj1llO3QpgGF/MruU+LQC3AQq8Jv3C1fJTGn4mErjsXHj
	 YdF3N1BLkOsZSvkl/uMnZMSSXYa2Gad9wBP62hycJPjAlYxZqD+stzwUP1g7sbnJZNt3q
	 4qAuCqhCLoF2WqRv7t78ZFjG9LtqnoB3A1RYl09vk2K+u1UG9m3XuCh3MKd1b5oONf3KB
	 xNy0upPeebpxhcKHlyimlexK6CEA6paW1IYzTEAbiQmT3KcC1Amwz/+LKWVW9mlZ26Iaw
	 Q25lBLkFkpoPCXCcVXCfyoGJmmvkfCkNj+7cyEoD2x8+9zswuke3yUzZhlS91B1D+eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
	b=G/8Xr4UcbtIHE9enkXdvx9vZ4y8hsRRWrnYvA1MhWirh0uAfUbZpqUs9CHhl52YQX0XY
	 S6M6wea+CEuCfMqtr7CAK/mXj3wA9ssvGDQa3VgepI5H+8HIrxnYxiO37zP0jr5IYOHli
	 Y+wd86xpQ0537qQFMhKGfT2mlFCcUthSj1g2/P1lFjOBe65GTlJ93xOgRSXIpcIHcr81N
	 QqU9mkJoctj0ogZTou0qMIkZSl9i+OwbD/M12FKyMOfyBMJ3gkWv4xP8tqurySIdw5RWp
	 2xdLp9Vtxnidruo3+nv2rS9mz06t44cRhZ0cTqnJvr6f5KfBNSnM1lYP/s3CLwz8xAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6sSO4KY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D235606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D235606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6sSO4KY
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1285986c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:03:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404634; cv=none;
        d=google.com; s=arc-20260327;
        b=EVx5iZt0CfIOApASBA1HDcLPOGsvVZJN8pwW0h8HX0rYiR7tGNcu+r9/Qed6feYDIH
         ZhzLhVp1iV0Q2qc6CxteSDWtdiVB8ntKraIoZOEMtFcE11xQVlaAmStQtOKaTpvyCcRs
         WZCI0iB1E7imBXmDRpRdLS9Nrn7852UZ1GZ3LyXigXCxOcocDKiwj4VYSM+HU/IUr3JG
         mkkZqVGVYJgNJrrFqgPAEmuaidy8E7NqgrRE0y2HRuvRdzEXIi4J1q+hYj5s5IyaL/7S
         xcOOYZyaHB72OUoG6XiTD7Oj+s8JvuQglycV8ZYq+H6sgYewmkSzQzUCtiwVdRCxGMMV
         mPlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
        fh=kBSWHFUr3ViDQnyYHTVrIiVmM6RhuikNNxjK4oLja1s=;
        b=kG/d89mVqfF659h4G+K6O4XNzVPMdXCb+a0soZxG8IBmFn5tbsE7Y2EJbcO0uqnNv+
         LhRJneh2OW6MxpWq/JudvPomB4MX+XPNZUoZTzbnJmYO0HN+C60JgKnhYbeaVsb+/P+b
         zq5T16ePzgGxzqLnRsDOJkpCN9oAG3/R5A+J7N2sp7DfFfWt7K9fY+ZKc5+vBhkZUGn5
         4xeSevmz83uqW3Nnk3kAzi7n2KZ3TcPANUavhc1r7cozDD+UlVIaSrMg04DPKgqynxME
         sDVmznIJCb3i8aCSvb9FlSBuTIp9Vl9WjDD+Dj3A0QE7vLUaaawq/3NWDRmFYorH+Y9O
         U6Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404634; x=1798009434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
        b=u6sSO4KYnfdU6ukvImZNvcZQoAKG0JfpM/HE02nxnc6CI/cZBfwNJU1vD9CmbwL23A
         vQqir0KriofXMH6Wfz41o/24Z5HTLToYLmeFuoA5BNJstGyHbD3DGpWF0MxWVnESA0Hq
         MH7yHJ45sMjCvGQc28gg5nt3gLm7nzp8reNXKL9k2OyKRxfW2WIjP989PVosdrBSBZFs
         BkDgDsVy/QDxezVDz+pPi5jxpnndF7exUGbaEPO1nSKwI8aNwOf9MNf7H6ur81oWQnkp
         nAlzwGLrj8b5DgX2ceXUPb2qWIOGO8IahyBfzgYt7Lcdhl8to1o7wJF3HTMt1WSvuck7
         YOrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404634; x=1798009434;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkLxIJFCAA4zflnOD0vrCStLoQdB0weN9rjmNP6/Iq4=;
        b=VgQEMI2LBWfR7cUzBRiRrQBAjfb+5PqGt/o51ktNSL7MCw+jaO+5PTc3nrgRJrlRca
         jIVPI4ab/I6IAVkpsK71JSvjQG3+fsTQq+Djvluyd7Ad/ezB6JuXBxvCUi/r5lHOg+Mj
         38s8+7dI3JIAxRIFDvAMbJxah83IPvqphxNKCHOzxbCDcFhbOB0tFOiYI1b53wYH5+IK
         1PZD5eOmFRCTV5UWwmferBpTpzLiHiV8rfKGO+Xu29RWMz7WXi+Domd/fg+FXo33nuZN
         7X/vXrAXsUgZbozM0LTH2mpN8IPSIUMuVwxz9iuHjE+v25V6PoReEd0Y51peeTbfOGdA
         qDJg==
X-Forwarded-Encrypted: i=1; AL+hErHtDSv2cRRoyFbmu0kzUs3oRNSasWYQPfbKQzKfNI3dEAhYePgXfBUG6RlR3ks4d6B5flMTOXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLz9MuUVQXEvZkApm9x3GC1AFD7B2VOm19jDOsAaXa6gs/ahCf
	Sj+7i0BQ+4yZjO8ORXLiAQ/gcHkctdytQy4oGPKg4Z+95QoLXZizthGPinqp1+CLdIeDNvkYCGh
	9xlz89g/ynWjVBokivMISAdBje18hAiKEJsbf
X-Gm-Gg: AZFdTZeR2bh1Bs0nvewYFvoVea4+/ZvlcbAQuEsKtxTDWxRVT5ekTnkjzA81VD0hXV8
	2MBl6995OfkF7IEdB7odHuU6jKOWmtCihl/OMH4EfP0UFTffR+J6bhOUFNz2lJ8qw/ZdkYz/Zyn
	R8wUAmEgr4D48mBzcrGpCQvL6+YGg1cVNWRbev/exkDstI/LcdYWLT14ulJFp9T6jsHepcASnli
	r3zZ8Y8+9QSMP58b41vRFTmPpn/Wl5XisYRto0K9vCvaP1eg0pT1tJBtxY5ah9gRKJmWZ1OlGIj
	keLkZbPoHYgIv7irWImSKw/ss5VCTh26q8UPFIYJ6w8pTYG+RyUJC8NK/xy1hc+T7LXjHSo6UWN
	9gCZncyGM3XvK45DP76vNrM58Vr+cybkPV843lZOrdrnPr9THjXcs0BxJZm5lJ9QciXBTNtTLug
	nqJJIVghfSmMElMNk6
X-Received: by 2002:a05:7023:ce2:20b0:1b2:6d4d:9d8a with SMTP id
 a92af1059eb24-1b8e6aa3643mr1315560c88.2.1797404633439; Tue, 15 Dec 2026
 23:03:53 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261216062550.2959-1-23159100078@stu.xidian.edu.cn>
From: Elad Nachman <eladv6@gmail.com>
Date: Wed, 16 Dec 2026 09:03:41 +0200
X-Gm-Features: Aa3M54rmTIDJK4EfWYfQAGWFjfs7yo8fFLbSOdi7ast14jj9cb-PaczYaT0WVYs
Message-ID: <CACXF7qnK-Rgj5OSTJFruJiRgbWk0FH3sxvzuw3dTNaCH338VLw@mail.gmail.com>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the software FIB cache
 only once
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bin Yu <byu@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:27=E2=80=AFAM Shuo Qin <23159100078@stu.xidian.ed=
u.cn> wrote:
>
> KASAN reported a use-after-free in prestera_router_fini() during
> QEMU fuzzing. The free trace points to prestera_k_arb_abort(), which
> already frees the entries and destroys kern_fib_cache_ht.
>
> Remove the second call to destroy the table from prestera_router_fini().
> Keep the cleanup in prestera_router_init() since its error path does
> not call prestera_k_arb_abort().
> AI assisted with review and drafting. Compile-tested on x86_64 only.
>
> Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@k=
ernel.org
> Fixes: 333fe4d033fa ("net: marvell: prestera: Add strict cleanup of fib a=
rbiter")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
>  drivers/net/ethernet/marvell/prestera/prestera_router.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router.c b/dr=
ivers/net/ethernet/marvell/prestera/prestera_router.c
> index 0c4f462baa6ef44deea97236b8c8066a0becc4f0..5d958e0737c7390a99c6d84e9=
7cc1eaeac4cd3e8 100644
> --- a/drivers/net/ethernet/marvell/prestera/prestera_router.c
> +++ b/drivers/net/ethernet/marvell/prestera/prestera_router.c
> @@ -1636,7 +1636,6 @@ void prestera_router_fini(struct prestera_switch *s=
w)
>         prestera_k_arb_abort(sw);
>
>         kfree(sw->router->nhgrp_hw_state_cache);
> -       rhashtable_destroy(&sw->router->kern_fib_cache_ht);
>         prestera_router_hw_fini(sw);
>         kfree(sw->router);
>         sw->router =3D NULL;
> --
> 2.34.1
>

Reviewed-by: Elad Nachman <eladv6@gmail.com>
