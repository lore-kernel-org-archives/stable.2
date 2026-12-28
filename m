Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798475716;
	b=atM/nQs9ErcOSNuiWX9G0UyCYbwUZBeOuDXUc+TUzBdjyTRTUN743aujWrnReN8TtiMx
	 bbdXxv9D2Qg4385GZZzC8DN8S0c6nyUoQoO6mcBlvD0LnVZsygB7b2JIhq9GAJbfWDoik
	 eoU4lqLGfhZLpIR+XvV3giSUqYW/+2g5EHcqyDLGDvwvYi5I8tMKCVFQNqm8MwbYBXWBR
	 AnZjh/gSU5oPkx0JIE+K2XL5ixVBqe3M1FEitdkxbZgEie2f4UT/ELyjKjhMxAcemW0Mv
	 3Y9pdmO3e85a2VZNmmepp185O+0TBXKBgvW/GB39AoqBfx83aB/Kym1eiO0oNX/0w9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
	b=egYGI9GvdDRhAvbtjm9IiTaFkDrfGRrmZuH3C/GgEeNPg14Iplzb+uNRdsuBYa1lqcYp
	 wk5htvvnlAWApIMlnYcvkN3wGsbjC7snnixjaGBU+b8QlOjVmOSqT4HXJOXldeCxMDCnr
	 J6q0rmRSRRAqLe2JbBAGFx55fzG+XLrRS7PjbL59D2Y7a/UZYp4tTSpQ7Sa1tMO9bdbt3
	 og1FHp+RKAVTMDT4qOeB4Agb+7UwQ6BwOxPlkMjaVk7IQdDIW2KK4AGFelJTkh6nCYqhe
	 DQqTgoPIddaE6IeoCtMKrVFz8/EDZ/XxpeMymGwOiSlI1LyUin/gsG1Ax8ZEBqm9rMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYw60MA+;
	arc=fail smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5511606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5511606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYw60MA+
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86851905879so700606a34.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798475715; cv=none;
        d=google.com; s=arc-20260327;
        b=RwiF4JurfeKk8JB6fL0PAJb87e+qvITkqiKYcuEF4dmtrmRk3QWp26odY1VKqnuv4i
         ov2KlWbkIh3xrCb9zfA3XUrIh/Qtumb8tuoxnvlRBl2GlbATrIAFgV2Sz+wBkFycP+0N
         XNs0/xVgAxt/5VLb+D7cqJIhEFuUH/68E9SINcmI7jzqMRWKCU354DRSarOdeMT0gVLb
         jrhu9KheonnyXPNXVvjFtnFZNz+Jys1qYuVFkbBa/rhkihJxdi/N31QtKSYYT7QG7TQL
         COAuaqrn/EYqzFTVGSRhMMuwX98D1G6pQIxUd+XnPqL7im/LlzaRpMuRsUth27138C32
         9nxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        fh=RzyiIYDPh45H+qK9xxBDs7d8WPJjElMVOq5EuKkU8Bc=;
        b=EZcMQQnTe4F/vPsXSqlIF5GQGkdLUEnk+61NkavM19Zq0Y88rk9vCsmINNvjBblLs+
         x/xSgB4EsaR8i9rWZ5CY3EXYqfc1B75w6z72UhgJuQkddxEVM7nGbJN/32QTAGPnfbRg
         XmIUyTrxal0nIsHLQltNJuZzlGfmwQLA5lcYMDOfLuUvVTKeRGF2YFMhXTlRSCmrvh1S
         J9knQCzK7gkYyiUVRpSYI4y+EJMyukWXklHLKaBX8btMkjJlU8CKDQKxSj+DUIP/NCIu
         ft8qFlla2rRZ7JetRnIc4QPz99wLwQroSZPe+iQK51xOqge+T+GHQkRMFj8uBtXFih6c
         dwPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798475715; x=1799080515; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=wYw60MA+giacNl/A2PILORRKSSWSo1LBAjvaeHQzD+9U9ewpueckd43ekZddxOFelc
         H02xRRAYSLeRvvAD1cg+ijET1ASc7+4yUhUbcPoYyXOFOs3Uci8Itm/u/uNvgUzZJZ6A
         SNHIPYjUoCP9oOjlkGh/Aewze41buj+lmurZ2A2ffgTYPSOA2UGd9dSKq0B3m00zg6qE
         3/9v1zoueNogAImHlZTtmY0vsv2s5zM1RCOaS38cOTviae41F8lJ/TB+QpDEj4pTgblT
         sbZ6isCK/xZ6dYth0Puqs8wz2OVJHp6BIMqptJbjn0APl3MyjNlVvy+DUCCRAxaxUqCc
         rtvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798475715; x=1799080515;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=Zi25ddMXcm7gHrGEtXqC9+wWdSkv8bpvqsUuapdY+AoD+ucj/ATsh/jFQ7SEL+RdrG
         nK4jzGI5gYpebRwF9pKMKGzYrm7I4IYXSDna872T8I8UDC+/OuDfvE6jYI7ulhvRAAfQ
         2RzQKasT63URFDQQjpt1N+pcGbhigKTR2hXbrd8mYY2m8ma1LBWApVpU7/6Qh3A1Hqla
         gJlTlsErP2hGzGTEmCWf71dcY0jD0JDPaPQael35H8lpnqtwZCrk5tKHPi7L2kQI2sk6
         ailQ8Xx6XXI+sAdDtejzRUli7LR9Wx8kWgZ9u1tLEVa1G7frruJbz7noKF/2vrcsUfMN
         AFjg==
X-Forwarded-Encrypted: i=1; AL+hErFT4i5qoVkKbVqADkNuMEEBsma4Rora2oQ/w9CK+NC7ej6OvWyDZvZpr1youqR2Mp77aEBNOIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyFvLx0YrdAw0foVxdSB2fOHzSHXyHtfDMDfCSXDfTqprD2AYe
	CxS0WYwUBx1LxfHyunZrGzXhXzBJTrzX0nAI+ZoENLnu7QNwor++tLNDB/IDBKybaOLDWWevH2y
	lkV5jVaSHTCevusyh16ADntKKEdCSQKI=
X-Gm-Gg: AZFdTZccc5hql8CN7KVme7y7kN1nZI5/MbOH6bGn2gUL6tsN/yLOtseeJ2o5MLz0432
	xpsBRwuE38vgn6LFsLgk7IW0Aun0hks5lUrZZkL4QhUzlCQlTL9sfL3Q674FKiNfr4lUzJ9hCTB
	DPjpHf9GW1mUOH0lPZ/lLv+z/cdTKvZFsbVJarP9iUcUhPeGtdb36sFzBMH57ppBfk5xefdqxGP
	KCSzIOconrjSnHDh7cTyuGrVogHzoBt5Doyr7rFCcX4GushKMBdgocPfQTATSDmHkX2zBgxTJa/
	BicNk2BqdLW0QDLh6kbbylIDv9smm4T/o2FKgXAc08WWoalOl/ERE5q1xwx8cG8nY6IhILkCuKz
	imcEPHq8o2Mo80SAvXdFu/A7EMBX6kwYKZMBcuRVBixYQc8t43zDuKo8R
X-Received: by 2002:a05:6830:7199:b0:866:61fa:ec0e with SMTP id
 46e09a7af769-86683ee2b4amr17234015a34.2.1798475714668; Mon, 28 Dec 2026
 08:35:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
In-Reply-To: <20261226014629.440806-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Mon, 28 Dec 2026 09:34:38 -0700
X-Gm-Features: Aa3M54rdht3U8Yg5nWGD6bNbr7rYbs_VCC-XbUn0wfRqzqoIL5NWNc1gyV2Wxv8
Message-ID: <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

thanks leonard, appreciate you picking this up. i've got the rg35xx
plus (h700) here and can test on the actual hardware, just say the
word. happy to add a tested-by once i've run it.


On Sat, 26 Dec 2026 02:46:29 +0100, Leonard Widler
<leow149@lucidmail.xyz> wrote:
> Since pwrseq_simple asks the reset core for a reset control when there is
> a single reset GPIO, the probe fails on boards whose GPIO controller does
> not use two-cell specifiers: the reset-gpio helper only handles
> two-cell GPIO specifiers and returns -ENOENT for anything else. All
> Allwinner pin controllers use three cells, and arm64 defconfig has
> CONFIG_RESET_GPIO=m, so an mmc-pwrseq-simple with one reset GPIO, the
> usual SDIO Wi-Fi setup, no longer probes on them.
>
> Treat -ENOENT as "no reset controller" and drive the GPIO directly, as the
> driver does without CONFIG_RESET_GPIO. With a single reset GPIO and
> CONFIG_RESET_GPIO enabled, -ENOENT only comes from
> __reset_add_reset_gpio_device() refusing a specifier that is not two
> cells; a missing property or CONFIG_RESET_GPIO=n already give NULL.
>
> The same failure was reported on the Anbernic RG35XX Plus (H700) [1], in a
> thread about teaching the reset core three-cell specifiers. That is the
> larger change; this one restores the previous behaviour and is small enough
> for the stable kernels.
>
> [1] https://lore.kernel.org/r/CAKNLDZPXzah6h_rj3YmZtf+WvAbFRNVxr2XGnRnuUpfMH-PB0A@mail.gmail.com
>
> The code and this description were written with Claude Opus 5.5, an AI
> coding assistant.
>
> Fixes: 73bf4b7381f7 ("mmc: pwrseq_simple: add support for one reset control")
> Cc: stable@vger.kernel.org
> Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
> ---
>  drivers/mmc/core/pwrseq_simple.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_simple.c
> index c95cf1662..acc49906c 100644
> --- a/drivers/mmc/core/pwrseq_simple.c
> +++ b/drivers/mmc/core/pwrseq_simple.c
> @@ -137,7 +137,13 @@ static int mmc_pwrseq_simple_probe(struct platform_device *pdev)
>       ngpio = of_count_phandle_with_args(dev->of_node, "reset-gpios", "#gpio-cells");
>       if (ngpio == 1) {
>               pwrseq->reset_ctrl = devm_reset_control_get_optional_shared(dev, NULL);
> -             if (IS_ERR(pwrseq->reset_ctrl))
> +             /*
> +              * -ENOENT: the GPIO cannot be wrapped as a reset controller
> +              * (e.g. #gpio-cells = <3>), drive it directly below.
> +              */
> +             if (PTR_ERR(pwrseq->reset_ctrl) == -ENOENT)
> +                     pwrseq->reset_ctrl = NULL;
> +             else if (IS_ERR(pwrseq->reset_ctrl))
>                       return dev_err_probe(dev, PTR_ERR(pwrseq->reset_ctrl),
>                                            "reset control not ready\n");
>       }
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> --
> 2.98.0
>
