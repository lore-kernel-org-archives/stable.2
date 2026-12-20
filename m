Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751601;
	b=Ti2RdT5vHZOlYjixyGwvZzq35+KdqsKL33iMMmfdJq4cKjpF536MCXIxKrr7s5VdPbwM
	 2SDqUFCHMqWLoVB8c0TcRgMfE2QN1TSwge22mM+c8LX27hwRrPak7tTedESvHBWV/B8js
	 szDISxFjSXWwoKIcz1PhlDvzqbINg0JOukC5vdbgI0Tx2ba/zQV6m4bSqBd3XBBT1PokR
	 dHX1XuuRZvifJ+M8VVdI7XkRgGwEz2l5J4d3lVO3inm+DWTuDepWhUkDO+F8qk+jEJ6Io
	 XEE4zOh2FZ+8udVURk7h3pq0p5aWgqMa6fO/HI2/fvJZF/jqQ0MJD4YbS8R86AN0Kdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
	b=aOZ7tt3PzOt+94+rJQEmyqimvj/1LcXst0PK7BZp/vA3DrNA9CoNcBtYzfgol0KykrpT
	 uFiPR/2L1hUQxxlYLgD0TEHB2UYEyFvjq38J9coU4tToeZ/GJJKlHtI3Bo6Q+Edbbhlhw
	 dQvjZC22iDtm0VYsC83WCfD8Yo2zZgIc7oqEK2mrZzv1hFfibLNBIl8tDY3MA+/Aml/vs
	 YaxEoEXcvp7t8kvm1LRcp21vy8dK7Md0aFIdiWIVWM830YgKLll5lQhf/9JhLbo600He8
	 A664cpIWToFZfCufnuiYR22myqs4sD0opJcZxmnuIvIsvUK4l4SpyV3pCKIwcCO2JTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJWr4QGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6CC606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJWr4QGU
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7c62a4bcdso7995947b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:26:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751601; cv=none;
        d=google.com; s=arc-20260327;
        b=WedILGL87PgWQWX+BpHclOkKK9vy4DjkmLM+otxRZUtAzXveFQrfshRUqVKw9iqtkr
         d5ESezHZuQJ41le3tTL6gf9+QGnBfYTR8PAQtAZu0sQQLxPYmZEZr1JDsUOMwzUnh5iN
         KO9e1ALcPPw55N0aIk+XzfBs1+fT1iLuzBTrVIRmtl+OLWAWX10yEsGel2yHJxksyMMf
         AriM+N41qZYegnWECOQQqpmkHJNBqqUgbm9ohH4R3JMv5hfw+PrnQ1ZReIPVX1SvlUgz
         RklKxXhpwv+5VH17PgTrBjbt+wGUnAxIdm9qBDP/xgF33jPEzwk8P3ihmrT3plOteAcd
         1zsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        fh=bAQRB52I0syUjVCbpn2EyF8psLwIJs0+d3+GVL5Q/XI=;
        b=dgHVaq/hu03ZaqgJpCU5mfpgaOQXzllGb8AelufAtStI97tQUNxpcM2oqHUkwdrP2U
         CLYNsCjvjs+uN8UxHnJqe3mJ9N6lOlhdhYKtmzgcewF+89yrvHkxC2FDAant58Iqux/n
         ZIjwjaejW1sbNfuMEWwWSzWSoVPgCdsGUH0fncNHe3sXOGQGTbdHjMQneeIGqajSVP3/
         63tHU8vWFIIu4caoNKO6E7jKjAA2pVF49zrLVRsJIRHFJKQXI/kIAAHBD/rUw89GliVu
         f7x3Vspj+10aNYFVMccdxYKZDyMW8ExSwRAUFili8bfN2k1Z7vfJ6yDJkCYTVYeSs6yb
         SsVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751601; x=1798356401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=oJWr4QGUdRb/rH9YWKQRubahfhgt9FfEcwhR5joONfm0zm7tVMcxpo0koerzhdXQ+H
         uEYQD+XxdY1AZrBrKDa9NZkzNMkQrzFBzYfMR01/tbeCSKEmXrWPTOz3jP8EIV2S4f9I
         b1qHG6JGlmErh+WP9eS0DChvy1hgNYm/bJR5bjbJzpXkHfxkTVVpC/4cp4PCsAOjf0AR
         DX9FFniPPdu+rCWWTIJb9qUqGGMWnJs/qjRraYpH4Wf+ACcqOAsDHISkMF7EcUU3EXx/
         /W3GhFE6sfnO26Uu8/i3ecwyCZZ+SoRl/m3Bh326pfCgBtUiNf0oQs1mMzTeQkeBob8o
         jp5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751601; x=1798356401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oftdlMz1NHv7i0OnKOInYMJCU0gnBNSQwhEQqp4k51g=;
        b=xWR4lCv9dZI243MmtOfwo9ux0Y0BAcmDyOpa0BZjynW/lVqpdoKd5O7i/pHNK1iDTT
         zfulsdkguDHCDHQWv3gcru66cMnqb8qwhtCYQN7i5y18BcjZbRMY7xdH6qweTMtwMQJA
         y+/RYxXo600/BGh/UFiYd+EdFWzLtwyDg7G7x6mvFOgTLrr+xIMUAUZYT7Mtm3SSHQBX
         mGWUo6s/Gf6lYIkcocxJvZNPKHm2A33UJ8SyIMyt9We2AppRllIJSTchJlbzHdv/zLXG
         jzqw9F9l+qjYvfYkjbSTrDm5iCxQDrjX5SzB49RmLt3B4IyYSuLgClBXeTlAE1IXXlTY
         Uh8A==
X-Forwarded-Encrypted: i=1; AL+hErG34lfwqQjwDfR2SSC5cxdyOrioC86LvtqfCSNCTybr+9l2J5IdQtalyzq00WN16CbaBbuqiK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKNM0gRFYIRYf/hvfZhC16sfpnzRtwHZeoEwq4GAeCtqcqAeki
	xYiI83kVLO4+5JA43+N52yZ85L2incX1AysyWIZHU6nR2XQgyj6FX0kJ3c/ax+hL7mirPuovAn7
	9zyLIHVKtS2WZLabPbRPZHcyaOFoud4jsX4MFRy6xZaYBehKdCvOi
X-Gm-Gg: AZFdTZeWkSHT/zAW6OPrHwd0x6sKTUKNRmrxxMlKYJgy9AXDoxfBVRK2eXDM+1SH6zb
	kVWfh2CjCZdnMO12/XbQjPSI5i9+c+yNn9n5+fOFWYJN/fx+eOzwhVVGvhPrpm74qFANOpCZ/zP
	RfSM5giJmdz7bLyAWBVvOzdMyTvpRAz7PAmSmwvlHXn36aiOhiw8hOytKYewkoSuKdCm5v6SWrG
	jn3xEDUidVxk3LrN69zXj+PYFKt5J8rg5LE0JLq6rqsqcOzvZ+xl61T7GITT9Mc2LaT69J+GqH6
	kAf9bSwwL8CPN6tURprGQ7jtGODkV2UP8sJIy0zqS2bAafMJYu5TvqMUrkQrWlj9e7TLkDr55tv
	gfHQUn4YT0XrdzDRbqbH8WV11dv4fQQ0k64JtRzj97vH7Fc1X7iUm2T+UzSVvl6H6l/PJuxU+yj
	VOKmvb
X-Received: by 2002:a05:690c:c95:b0:8b3:17fc:1066 with SMTP id
 00721157ae682-8b8e3397bf9mr13246667b3.44.1797751600728; Sat, 19 Dec 2026
 23:26:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219131959.2165831-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219131959.2165831-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:26:28 +0800
X-Gm-Features: Aa3M54oADdE6wKOb4ATTFjmmcLlJT26H4sVhBByA1gXW46ZA68kg0QWJ0iYUixE
Message-ID: <CAAwbnpf9kyVgF7OAZGQ1e=ikq_15_RQjaDtvgLiyKJXRBs2nKg@mail.gmail.com>
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com, broonie@kernel.org, 
	linux-riscv@lists.infradead.org, linux-spi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:20=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The SPI core passes a line level to set_cs(). Inverting it leaves the
> built-in chip select inactive during transfers and asserted at idle.
> Use the requested level and adjust the spi-mem callers accordingly.
>
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
>
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manua=
lly")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>
> diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-micr=
ochip-core-qspi.c
> --- a/drivers/spi/spi-microchip-core-qspi.c
> +++ b/drivers/spi/spi-microchip-core-qspi.c
> @@ -164,7 +164,7 @@
>         return 0;
>  }
>
> -static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
> +static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
>  {
>         struct mchp_coreqspi *qspi =3D spi_controller_get_devdata(spi->co=
ntroller);
>         u32 val;
> @@ -172,7 +172,7 @@
>         val =3D readl(qspi->regs + REG_DIRECT_ACCESS);
>
>         val &=3D ~DIRECT_ACCESS_OP_SSEL;
> -       val |=3D !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
> +       val |=3D level << DIRECT_ACCESS_OP_SSEL_SHIFT;
>
>         writel(val, qspi->regs + REG_DIRECT_ACCESS);
>  }
> @@ -508,7 +508,7 @@
>
>         reinit_completion(&qspi->data_completion);
>         mchp_coreqspi_config_op(qspi, op);
> -       mchp_coreqspi_set_cs(mem->spi, true);
> +       mchp_coreqspi_set_cs(mem->spi, false);
>         if (op->cmd.opcode) {
>                 qspi->txbuf =3D &opcode;
>                 qspi->rxbuf =3D NULL;
> @@ -549,7 +549,7 @@
>                 err =3D -ETIMEDOUT;
>
>  error:
> -       mchp_coreqspi_set_cs(mem->spi, false);
> +       mchp_coreqspi_set_cs(mem->spi, true);
>         mutex_unlock(&qspi->op_lock);
>         mchp_coreqspi_disable_ints(qspi);
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
