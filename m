Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995373;
	b=aogPJ5uhoKpQA64VXPdMhi506R9JW6J1Dx6dgQ6pnwK+jEH/Ne2gPARfN8l2DqCcw0Bt
	 LMKJWKCmoTXGxklQZfxMrnMYXJMPOyJnHW8U+E4YtwrZveU8GfD4F5dssn9IJ3pNdCaV3
	 m6DnGx0ZY+e1JGacHLqv2MLgqo44Ng2gAKzAQiaP/sJWebxsvxhUSR6G7yRJoC3BWoEuI
	 BDqEcvIH1Gs7QKNiMorQHIMxxf7fhna8Orl2ct9OfZe93bNTm3BCCgU/JI7D54ZfBU49q
	 2fO3OaYRRtOQDiIfBcM1GRbO6tH49/KT77VQucjHZlycEIf17kvLjqAZSscit8bxhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=d9Xf/II9OlGF+OteyRlIua64SpjsdnIs04FOR8JJcpA=;
	b=UYwiSbLDmwau0CEM/zCqed6UTF4tDi1B7qRnNi4EELX97axLSMHReC+pPC9ZB+e5xhkX
	 GXPX2K37UvujxPED509KfbzBqsp+H+DW71XC9tRAFDZNVG8HQUsBE6QKWaP+DAlaV2Knk
	 ZjFTXSwLtp9K4IvmUdzu+PzpkyGyMQ5fntPkjgxP1a6HL8tJlkXUCXdiTEzrkXuPGcgkn
	 lAPh6RuKeiPd8mEH2IbDT/X880n+fiIBwYsSIee3cmKt+/gpt8vIvlCxQ2gReAl6tM/4o
	 avKzX7xHWlkIfd5Hm5xg3L97Pz7XMqfGmFG9CBDgAfZ7zGGeP8QxsfOiJOJaI/GE2gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcxhL+mq;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAB1606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAB1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcxhL+mq
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1051595c88.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797995372; x=1798600172; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9Xf/II9OlGF+OteyRlIua64SpjsdnIs04FOR8JJcpA=;
        b=gcxhL+mqGBh46vhSgVVYqNXoTNFfsV2lAXTyHjhZpUo2JLCnCfXMwmcdHdgBwdryUz
         IZyfqmj83pRjJBUffSW900JU7DhG4jGUjDzFmxBVjaaRKESrqapEB13p9MXZ9hr7ojPG
         RtGtejsXCbtmpH7Xnn0zkwBYlfdykbxbas3USiho1/7NfjVgBfXIM6sSnT8uz65xe/gU
         HZzDSq0NPTnStYG+H6fAliReRCCYz8OjkDRtY4pJC3GDQUxwDY8xbHQjeSOE8GD63eyG
         4y3xBgKUmHtoVROKhgrYh5xFdxPUUPgLy9CzVLa86WyJUGQDNDnr4kvjAO01out8UBT4
         VjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995372; x=1798600172;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d9Xf/II9OlGF+OteyRlIua64SpjsdnIs04FOR8JJcpA=;
        b=2jND8GVbFTccXyGjsBg4BsPYxNXvv1GwB6vJpwi1b78V16CYR2PCMJtgqc9AGu6YLu
         RYr++bxRWEHorUmLMIO2UzqwlGnMlCmW1TNFHoTrZcqKWKs7iYx7cR2+A0FX2n4RAUyZ
         u7lnZSy8XuavutkVLZ/B6ebIsWn+1DDn7qNYAIgmootOcNVOGNl336fbi57znNU4Y32f
         z4tLSDnxRKo2WpfbSftFz7Ud7LTirvpAdu1ifVn55z1+SgrNsRRjpJ3P2d7CGEo5TFvk
         J2XpMNdJj79U16U+N4F1BlKNkaR0Ai6roqInjPXUM0LMqDFlt3tzzyqJyuSPgQD2MoPu
         7vpw==
X-Forwarded-Encrypted: i=1; AL+hErGwKeTRbQQajhfmITgfNV9rYBuOX5IpjYxP+EyavQ1cLBY6Du/auIiTsQr4cB33sCxbbmt6RbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkUnDtKu5KdJf50tkThM0LOZFL2gdDnHN/VGXrPUPfeOQC8lFC
	Z7A2mDWP+yMProeR4/j4OzvO8ThF32PvBeRqZXdzlJ6pEbwyHmZtPWGc
X-Gm-Gg: AZFdTZfTsszBo8IqOpos5wYO32qsVJ95QlypipOY3u7Q41iWo/CfwgHQZZHc9MKCPt0
	9sCTzXzaqTJ5EJdboN+KBR12qDvR/qW/HzwpOnlBzmnaAyUVoq+rf/DTxzbTv+GtfuTTJZmS1Z8
	ZOfRXYRqUhmxSeWSV7wvF5IOcJhQ0rSZ70zjvlOObQh6Cgqo5p3sZNNEOpxZYAWdUZo/ypchUuO
	9m01zMTIYPKGN4ebk2p5g3Pp44OAy8QQe40oBTevoFjnr1b1he4NCVuNnWehjMGZCosEasjfLFz
	bBYyrLGukin+PjLKBqaa3yKBBTPyBVzyv2vrEhiGlnlGpaY39LA53+Y/9xVGstInOy6kBk6NeCf
	wHVdnhDKTk+0PRh/+4quqEQby9gCF9+Rcox2/VJImJfqNCqeH4b1kvBAvtMyfSv8Nh4mE96vgwq
	orvNbotgDX676zO2g8QFVEosNWmNdspQeSQFvmlp2Dg+boM2YCu07d+dL4M1h/9J5Kz8MZABqOv
	6Ma7LnP0alN9DZbvojcVrqcqS86evQ8HOXAonoCPPWmB5N6pcev6b/wTKSFQodGdrd2CQ20/8Er
	+lLly5VZOMR6ywfeSkkxm1TXtrRGK5r1F/XAd4h5Mh1dSm8onQUG7WcvPnr5jR7IpL3Ap68h/BC
	L75Yfq/HgxJorANs=
X-Received: by 2002:a05:701a:cc5d:20b0:1c4:aa60:2f49 with SMTP id a92af1059eb24-1c9b7db3f34mr3881158c88.14.1797995372017;
        Tue, 22 Dec 2026 19:09:32 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36449813c88.15.2026.12.22.19.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:09:31 -0800 (PST)
Date: Tue, 22 Dec 2026 19:09:31 -0800
Message-ID: <8125d7eeff38272c0cb96fa17613a443@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Nick Dyer <nick@shmanahar.org>,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: atmel_mxt_ts - validate T37 debugfs matrix size
In-Reply-To: <20261222120148.2874076-1-liuwb@xiaopeng.com>
References: <20261222120148.2874076-1-liuwb@xiaopeng.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Weibin,

On Tue, Dec 22, 2026 at 08:01:48PM +0800, Liu Weibin wrote:
> mxt_get_debug_value() uses the device-reported matrix geometry. The
> buffer is sized with data->xsize and info->matrix_ysize, while lookups
> use data->xsize and data->ysize.
>
> A ysize larger than matrix_ysize, or an mXT1386 matrix_ysize not
> divisible by MXT1386_COLUMNS, causes an out-of-bounds read or division
> by zero.
>
> Validate the geometry in mxt_debug_init() before allocating the buffer.
>
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.
>
> Fixes: 2786489f324e ("[media] Input: atmel_mxt_ts - read touchscreen size")
> Cc: stable@vger.kernel.org

Please drop Cc: stable for a synthetic hardening change like this.

> Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/input/touchscreen/atmel_mxt_ts.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
> index 35b7eaf12ae8..47b9c5c11f25 100644
> --- a/drivers/input/touchscreen/atmel_mxt_ts.c
> +++ b/drivers/input/touchscreen/atmel_mxt_ts.c
> @@ -2706,6 +2706,13 @@ static void mxt_debug_init(struct mxt_data *data)
>  
>  	dbg->t37_address = object->start_address;
>  
> +	if (!info->matrix_ysize || data->ysize > info->matrix_ysize ||
> +	    (info->family_id == MXT_FAMILY_1386 &&
> +	     info->matrix_ysize % MXT1386_COLUMNS)) {
> +		dev_err(&data->client->dev, "Invalid matrix size\n");
> +		goto error;
> +	}

In addition to Sashiko's comments on the MXT_FAMILY_1386 buffer bound
and the subject, please also check !data->xsize || !data->ysize so we do
not allocate a zero-sized t37_buf or register a 0x0 V4L2 device.

Thanks.

-- 
Dmitry
