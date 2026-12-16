Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430466;
	b=UWB3e9nXCNUKbXk3RR4FmFJ+NBIJy6sIVIuxdR8009erx8pHQTHIPaFRdJu9UH3GwGqU
	 tzYzqNPymKLNsiyvoBOKkmiuRxvD9eTReQ4eN1wKxCOrccqMJkTiF0txTvU42s804zjST
	 fy/PTkGyLRC+JHXCtInojdxmCF8T6yW9z5NiLoY2NkVLb/OUppDVwPzMgUu+l0aqIa4Zg
	 QX5cMhez2idGv7w9nMsTL7PnHJwGdqWpKIv9NjcQr7ARNM4g6rd27w8+Agly8H/Ri7w2f
	 EoRcsPIMVnq50QGT/uz6SVZ9cLkZTKrKqBvihE+32kjLLkqYB4jw67Fr2KF5BPguRKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
	b=wsvXqCnSxIPWhyJ9rGVZYzokmNORwBuIs//QbclzMPU+eEWbm68q4/pU5MFgVGWh9VqW
	 AcHZNqdVFEYnO3d0G78fWjtDzDfRrsBjQnykaAVUYj2akOiiATJOC1tiLNfqMkpwsK6Bt
	 m1EZ0uI99M3jH04ZOl6HaF/KGXSHycKpSQAip41jcDYrUruEseJ0zJQ8UiR3OuIYVjdsG
	 c/VYBsKTt90nH8JHLQKT9LKF0gaYNgiBywF81eeHb6X7MoO8kWwkeYOIX7Np3LL+A0PM0
	 0qAgpVAnYLBmviPRiRoim9hX7xuR/AqLUhP20NbOYWEiH0qZrvikmMMorKZ3Opk2Syw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=on0gzoI3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED947606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED947606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=on0gzoI3
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so13956666b.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430464; cv=none;
        d=google.com; s=arc-20260327;
        b=SSP25pEZIhlXLpb/KyzIM3KoU/4+v43jYA2+6e82Er8WakqDQhPp9ZKRv8NKEFQzL6
         eOs+DUg3XM0BVfw1HaVklkJrU+lgtb15Gr1Af0HpuuFL/Xp0OPw44CBsw4jmHLB42kSg
         qnFovSK8tgUU/MmHl79m2bOg+0RaBjRCS3AOoXxPA9qtjzKJfL8GcRF9uQjkRmZL4CxQ
         KidHz9amz0vJtUzLHAiVuM5ejgdznkQpgCcCGAkmvS6fLO2vQMCPZSoyMjw+fKCoXeE1
         hJDY/VKBsXBO0jnVJPkEBUN7HeTM/S1kSGO0ux5CesWJx7/DjF3ZHxzi493gk7791yct
         nQmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        fh=em4W2q7xK3X9n5YH6PDMkUWaQto1mZMDkicKU2tdrdk=;
        b=h5X5Wzdt8RfUVp66EtT6A4v2vnMQ7y0qf9K8Yy94il+Ce3LSxeOzzmQvixJhFnUIUl
         oge5IjxTaV9CjdEQXFTcgil9d+g143ySAAXY8pcAPwSyyyvRFT8kOuib8LJaI5V3u+et
         0I7wezTcg3enRSoDdCXdFTCkxn6tqQ0PK3RUJMjJb5yAZWciUsFLjGL54f3cnb08JVZr
         wH3NKfyCmfJe81LHPq8FyTpd3WWBDCC5JrRNcQTk3Gpt4Hzs+8QNal3tONPbE8UAoFm5
         0eylzjpCNOIdmz0WJ27nXIy9disSwUtRKV2Hd4WRhJXwrxxMRXBfI2DFY9NtXlW5e8fH
         m18A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430464; x=1798035264; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        b=on0gzoI3BHclqtWXTfIOrjPgcZxZUAgEYg+G9msDKfWZSp0dzKyWvc01ycu/w9JVtV
         yERN0OwUixhk/p0jPOfEbhktcICykhMXkV6USSfGxIE88ETV43kX6SysvTF/cpHSr516
         VfrGkAhQ0KPc4dwzKgGuAJPITSmOT1ui9GbCRIdjm0WfqGhajqakuXyPnrfLXbKNJRJs
         VP5Q4tgEQWLZc9DfakQdRkBMrraqPq+o9pJPyx15OhaATQAvRrs+9KLh5ioEfFZiDMqY
         jiqs3m/Bv/U0oo5A9AdgElyvmnY+VDg1zdN7AABYxgjl/aCF1gjvO/sPkaucX1txBDVB
         MgXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430464; x=1798035264;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GUzjXcKTaBpicQlBf76YquaXq4GzjmQbPNlQYLMHY0I=;
        b=1ZVXNfWLDfPN35f+wLZbZNv0gVPo5C1ywuif3Gs1MlTEGpES9sHgAoIsmhV68+B6ip
         AqrZwG6m6JLgtVuOoyTPnXWcfUQQYwEge0BjXlc95Dyj1354Spr/rZwUHHB6O4Pmtaqu
         /WIDsPN8t8i5yY0E9yZHBvlie1rxWYwU2apxObou1p4+e2GPbAKJ/EEMwzMgo4r4NrtY
         o6yYTY8YDUvz+KxXTbLGGIWfDohmTEVBhd2UgJphbMLqm883ZylzDBp+NbDTVjApBFAM
         WCHEq0a4UzD7nhsHD5q+d27e48HjOOel3v6i/LAdEaZlISY8iEUOgVyeAmpxp/EUOQDi
         D3TA==
X-Forwarded-Encrypted: i=1; AL+hErFW9Nq+mWNhZTx//GLEhr+20TP0QDzv24nlmTQX8eWqW3l2gOf+V9E8dvywJf8duARbuOXjsA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2MDbIXMK86R5d1X6wId3ypdBeXEJbNSX+sQR7VZzQ4MWOQwNi
	mELCBTLGNh2QfbU09yFojUj4/DKnLrBOz9IC0ZWpN6B8+tSmF1ww1wFr9IfSJJg1A43FOEh1HEu
	3tfAWWtfFxuW8o+Vb284e58f19Ksk8bA=
X-Gm-Gg: AZFdTZe/4RikpXrauC7jznbuRJSeLaKCxGG+sypW8s+65i8Yt54rxWtYzLqTIi3sIWU
	sgGn/Y45QGrOuYFc3TdFmgT3M9auJr7rYGB0n1+ALCro8eSs2Kf3SMetqgxcIbpgJm//7/kYNLI
	BftEU8o8xKguyEueYwtDa2nyg3Xhq4nXrrPsnCMRnSSBlM/YTj+lmhfcOX1lxx0zLLbXZssfjpA
	SRa7AGpqehadKoem+EL5ZBemc0q9KTGRGDZJknu16CF0Gm+5Igk/dJ/J9GJesNWOOXHlG7B/X69
	n7kDKY8KL1K7TpwCI/YlG0Am6kp8PWbgxMb3WN0QjuTsAORJ8xBdLh0YWG2tNbwhJqm0XcP79W2
	PRPSFnfmWjsDHCHD9yC6SjOfk3fXF4HtrMguZO2KXTgKsmI66HpI2mzu/Yk0=
X-Received: by 2002:a17:907:1c81:b0:c2e:7fe7:2898 with SMTP id
 a640c23a62f3a-c569105c16cmr9693666b.12.1797430464046; Wed, 16 Dec 2026
 06:14:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797287344.git.bvanassche@acm.org> <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
In-Reply-To: <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Wed, 16 Dec 2026 16:14:12 +0200
X-Gm-Features: Aa3M54o424VmYzSu47P757VBBxW61AidN_UEmkYZyS50saJ_w91qYsVDgtyccJc
Message-ID: <CAP6Zq1g44enfmWf4H68j10ir3DnUepyBNM0OJFoUzH44w8STKg@mail.gmail.com>
Subject: Re: [PATCH v2 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
To: Bart Van Assche <bvanassche@acm.org>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 00:34, Bart Van Assche <bvanassche@acm.org> wrote:
>
> npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> module loop, and passes that pointer to devm_request_irq(). Because
> request_irq() stores the `devname` pointer directly in `irqaction->name`
> without copying the string, every loop iteration overwrites the buffer
> and returning from npcm7xx_pwm_fan_probe() leaves all eight
> `irqaction->name` pointers dangling on reused stack memory.
>
> Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> dereferences those dangling stack pointers and exposes corrupted stack
> bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
>
> Remove the stack buffer and allocate a persistent per-IRQ string with
> devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> failure. Because devres releases resources in reverse registration
> order, devm_request_irq() frees each IRQ before devres frees the
> corresponding devm_kasprintf() string on probe failure or device detach.
>
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

> ---
>  drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
> index f41fe7587f81..c8686bbd10f2 100644
> --- a/drivers/hwmon/npcm750-pwm-fan.c
> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> @@ -937,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
>         struct npcm7xx_pwm_fan_data *data;
>         struct resource *res;
>         struct device *hwmon;
> -       char name[20];
>         u32 output_freq;
>         int ret;
>         u32 i;
> @@ -998,13 +997,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
>         }
>
>         for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
> +               const char *name;
> +
>                 spin_lock_init(&data->fan_lock[i]);
>
>                 data->fan_irq[i] = platform_get_irq(pdev, i);
>                 if (data->fan_irq[i] < 0)
>                         return data->fan_irq[i];
>
> -               sprintf(name, "NPCM7XX-FAN-MD%d", i);
> +               name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
> +               if (!name)
> +                       return -ENOMEM;
> +
>                 ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
>                                        0, name, (void *)data);
>                 if (ret)

Thanks,

Tomer
